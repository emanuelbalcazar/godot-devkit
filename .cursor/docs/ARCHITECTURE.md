# Arquitectura de un juego en Godot 4

Guía para empezar y sostener cualquier juego. Los ejemplos son de GDScript en Godot 4.x.

## 1. La idea que lo ordena todo

Tres cosas cambian por razones distintas, y cada una vive en su lugar:

| Qué es | Dónde vive | Quién la edita |
|---|---|---|
| **Contenido** (un enemigo, un ítem, una habilidad, una misión) | Un `Resource` (`.tres`) | Diseño, desde el inspector |
| **Reglas** (cómo se calcula el daño, cómo se gana experiencia) | Scripts de módulos | Programación |
| **Forma** (una pantalla, un enemigo en el mundo, un mapa) | Una escena `.tscn` | Quien arma la escena, en el editor |

Si una cosa nueva obliga a editar una regla que ya anda, el diseño está mal. Un contenido nuevo es un archivo nuevo. Una regla nueva es un módulo nuevo o una entrada en un registro.

La prueba de que la base es buena: **agregar un enemigo, un ítem o una habilidad no toca ningún script existente.**

## 2. Estructura de carpetas

```
assets/
  audio/                música y efectos
resources/
  enemies/  items/      un .tres por contenido
scenes/
  enemies/  player/  ui/
scripts/
  autoload/             Game (la partida) y Catalog (las fichas)
  config/               constantes, un archivo por temática
  data/                 las clases Resource
  game/                 módulos de la partida
  enemies/  player/
  shared/               ayudas sin estado
  ui/
  audio/                reproductores; escuchan señales
tests/                  pruebas headless y su runner
docs/
  design/               decisiones y bitácora de este juego
```

Esta es la base. Todo juego tiene enemigos, ítems y sonido. `/start` la crea si falta y no borra lo que el juego agregó. Un título suma sus carpetas al lado, con el mismo corte: el contenido en `resources/`, la forma en `scenes/`, la regla en `scripts/`. Misiones, niveles o un mundo son del título, no de la base.

Las escenas siguen las mismas carpetas que los scripts. Una carpeta que crece en dos temáticas se parte antes de seguir.

## 3. Capas y dirección de las dependencias

```
config  ←  data  ←  game (módulos)  ←  entidades y UI
                        │
                        └──── señales ────►  UI, sonido, efectos
```

- `config` no depende de nada. Son números y vocabulario.
- `data` conoce `config`. Una ficha hace sus propias cuentas (daño por rango, precio por nivel), nunca sabe de interfaz.
- `game` conoce `data` y `config`. No conoce ninguna pantalla ni ningún sonido.
- Entidades y UI leen `game` y escuchan sus señales.
- **La dependencia va hacia señales y datos, no hacia quien las usa.** `Game` emite `damaged`, `leveled`, `loot_opened`; la interfaz y el sonido escuchan. La partida no llama a un reproductor ni abre una ventana.

## 4. Contenido: fichas `Resource`

Toda ficha es un `Resource` con campos exportados. Los scripts levantan la ficha y aplican lo que dice.

```gdscript
## La ficha de un enemigo. Todo lo que lo distingue está acá.
class_name EnemyData
extends Resource

@export var id: String = ""
@export var display_name: String = ""
@export var level: int = 1
@export var hp: int = 10
@export var attack: int = 1
@export var speed: float = 36.0
@export var attack_cooldown: float = 1.0
@export var hit_frame: int = 2
@export var projectile: Texture2D
@export var loot_from: int = 1
```

Reglas de una buena ficha:

1. **Todo lo que describe el contenido está en la ficha**: números, texto, estadística que modifica, armas que admite, comportamiento que lo distingue. Si para entender un ítem hay que leer un script, falta un campo.
2. **El script no conoce ningún id.** No existe `if item.id == "espada"`. Si el juego necesita un id puntual (la espada inicial, la poción de botín), la referencia va en otro recurso de datos (`StartKit`), no en el código.
3. **El comportamiento que cambia entre contenidos es un campo.** `launch = "proyectil"`, `effect = "veneno"`, `stat = "vida_max"`, `loot_role = "vida"`. El valor elige una estrategia del registro (sección 7) o una estadística (sección 8).
4. **El texto va en la ficha, con marcadores.** `"Quita {amount} de vida por segundo, por {time} s."`. La interfaz rellena los marcadores. Los scripts de juego devuelven números, nunca frases.
5. **El vocabulario compartido se nombra una vez** en `config/` como constante (`RANGED_ATTACK := "distancia"`), y las fichas usan ese valor.
6. **Vacío significa "cualquiera"**, no un valor mágico. `weapon_kind = ""` o `attack_type = ""` en una habilidad es "no mira ese campo"; no `"ninguna"`.

### El catálogo

Un autoload `Catalog` carga las carpetas de `resources/` una vez y responde `Catalog.enemy(id)`, `Catalog.item(id)`, `Catalog.text(clave, defecto)`. Es el único que sabe dónde están las fichas. Nada más recorre carpetas.

### Revisión de fichas

Un script `ContentCheck` corre al arrancar y avisa (`push_warning`) de cualquier ficha mal armada: un `launch` que no existe, un efecto que no existe, una escena de enemigo que falta, un paso de misión desconocido. Un error de contenido se ve el primer día, no cuando alguien llega a esa sala.

## 5. Config: constantes sueltas, una por temática

`scripts/config/<tema>_config.gd`:

```gdscript
## Constantes de regeneración.
class_name RegenConfig
extends RefCounted

const BASE_MANA := 1
```

- Solo constantes. Sin lógica, sin estado.
- Un número que afina el juego va acá, no suelto en otro script. Quien balancea abre un archivo y cambia un valor.
- Una cifra de un tipo concreto (la vida de un goblin) no es config: es dato, va en su `.tres`.

## 6. La partida: módulos con un hub

`Game` (autoload) arma los módulos y reenvía señales. Cada módulo es un `RefCounted` que es dueño de su estado:

```gdscript
## Experiencia y nivel.
class_name Progression
extends RefCounted

var _hub: GameHub

func _init(hub: GameHub) -> void:
	_hub = hub
```

```gdscript
# game.gd
func _init() -> void:
	progression = Progression.new(self)
	vitals = Vitals.new(self)
	bag = Bag.new(self)
	combat = CombatRules.new(self)
```

- Un módulo, un tema: `Progression`, `Vitals`, `Regeneration`, `Equipment`, `Bag`, `Economy`, `CombatRules`, `AbilityBook`, `QuestLog`, `LootDrops`.
- Los módulos se hablan por `_hub`, no se conocen entre sí por referencia directa.
- `game.gd` no tiene reglas: solo los arma y reenvía señales.
- Interfaces chicas. Un módulo expone pocas funciones; las demás pantallas piden solo lo que usan.
- Las ayudas sin estado son `static` en `shared/` (`Facing`, `SpriteBuilder`, `HitFeedback`).

## 7. Registros de estrategias

Donde el comportamiento cambia por tipo, no hay un `match` en la regla. Hay una clase base, una clase por forma y un registro que las elige según un campo de la ficha.

```gdscript
## Base: lo que toda forma de lanzar promete.
class_name LaunchKind
extends RefCounted

func blocked(_hub: GameHub, _data: AbilityData) -> bool:
	return false

func cast(_caster: Node, _data: AbilityData, _rank: int) -> void:
	pass

func damage_at(_data: AbilityData, _rank: int) -> int:
	return 0
```

```gdscript
## Registro: elige la clase por el nombre de la ficha.
class_name LaunchKinds
extends RefCounted

static var _by_name: Dictionary = {
	"": LaunchKind.new(),
	"proyectil": ProjectileLaunch.new(),
	"paso": DashLaunch.new(),
	"invocar": SummonLaunch.new(),
	"cura": HealLaunch.new(),
}

static func known(name: String) -> bool:
	return _by_name.has(name)

static func of(name: String) -> LaunchKind:
	return _by_name.get(name, _by_name[""])
```

- La clave vacía es el caso nulo: una ficha sin `launch` no rompe nada.
- Agregar una forma nueva es un archivo (`class ... extends LaunchKind`) y una línea en el registro. La regla que lo usa (`LaunchKinds.of(data.launch).cast(...)`) no cambia.
- Es el mismo patrón para: pasos de misión (`QuestStepKinds`), efectos (`EffectKinds`), estilos de ataque de enemigos (`EnemyAttack`, `ShotAttack`).
- Las estrategias devuelven números. La frase la arma la interfaz.
- `ContentCheck` usa `known()` para avisar de nombres inexistentes.

## 8. Estadísticas por dato

Una habilidad, un ítem o una pasiva declaran **qué estadística suman**, y los módulos piden la estadística, no la fuente.

```gdscript
# en la ficha: stat = "vida_max", amount_per_rank = 5
# en el módulo:
hp_max += _hub.abilities.bonus_of("vida_max")
```

- Nadie escribe `if rank_of("vigor") > 0`. El módulo no sabe que existe `vigor`.
- Una estadística nueva es un valor nuevo en `stat` y un módulo que la pide. Las fuentes que la suman ya funcionan.
- Los flags de comportamiento (`strike_bonus`) siguen la misma idea: un campo, no un id.

## 9. Condiciones: cuándo un `if` es correcto

Un `if` comprueba **una situación**: vida en cero, sin rango, bolsa llena, enemigo al alcance, maná insuficiente.

Un `if` no nombra un enemigo, un ítem, una habilidad ni un efecto puntual. Prohibido:

```gdscript
if kind == "goblin": ...
if item.slot == "escudo": ...
match data.id: ...
if effect == "veneno": ...
for id in ["a", "b", "c"]: ...      # lista de tipos dentro de la lógica
```

Antes de escribir un `if`, preguntate: **¿esto cambia cuando aparece un tipo nuevo?** Si la respuesta es sí, es dato:

- un campo en la ficha,
- una tabla en `config/`,
- o una entrada en un registro de estrategias.

Una lista de tipos dentro de la lógica se cambia por una tabla o un campo. Si es configuración de la temática, va a `config/`.

## 10. Enemigos

Un enemigo se arma con piezas, cada una con una sola razón para cambiar:

| Pieza | Para qué |
|---|---|
| `Enemy` (base, `CharacterBody2D`) | El cuerpo: vida, daño recibido, muerte |
| `EnemyData` (`resources/enemies/<id>.tres`) | Los números y el dibujo |
| `EnemyStats` | Copia la ficha al cuerpo al arrancar |
| `EnemyBrain` | Decide cómo se mueve y cuándo pega |
| `EnemyAttack` / `ShotAttack` | Cómo pega: de cerca o disparando. El tipo elige su estilo en `_make_attack()` |
| `EnemyStatus` + `effects/` | Estados (lento, aturdido, veneno), cada uno una clase |
| `EnemyPaint` | El color del estado |
| `SwingClock` | La cadencia del golpe, compartida con otras entidades |
| `EnemyRewards` | Experiencia, misión y botín al morir |

**Un enemigo nuevo:**

1. `resources/enemies/<id>.tres` con su ficha.
2. `scripts/enemies/<id>/<id>.gd` que extiende `Enemy`. Solo lo que es propio de ese tipo (su estilo de ataque).
3. `scenes/enemies/<id>/<id>.tscn` que instancia `scenes/enemies/enemy.tscn` y cambia el script.
4. Nada más. No se toca la base ni se agrega un `if kind == ...`.

Quien puede recibir un golpe expone `is_alive()` y `receive(ataque, crítico)`. Los proyectiles y los ataques solo llaman a eso, y llevan los grupos a los que apuntan.

## 11. Ítems

Un ítem es una ficha. Lo que lo distingue es un campo:

- `slot` (el hueco donde se equipa), `weapon_kind` (tipo: espada, hacha, lanza, arco...), `attack_type` (melee o distancia), `rarity`, `category` (consumible, basura, misión).
- Bonos propios (`strength_bonus`, …) y su escala por nivel dentro de la ficha (`scaled_attribute`).
- `loot_role` y `loot_from`: el rol de botín (`vida`, `mana`, `arma`) y desde qué nivel de enemigo puede caer. **Las chances del botín son del juego** (`LootConfig.ROLE_WEIGHTS`); el ítem solo declara lo suyo. El sorteo elige el rol por peso y el ítem de ese rol con el tramo más alto que alcanza el enemigo.
- Las categorías con reglas propias (sin rareza, precio fijo) están en una tabla de `config/`, no en un `if`.

**Un ítem nuevo:** un `.tres` en `resources/items/`. Si es una categoría nueva, una fila en la tabla de categorías.

Partida inicial, equipo, bolsa y hallazgo del primer día están en un recurso (`resources/start/partida.tres`, `StartKit`), no en constantes.

## 12. Habilidades y poderes

- `AbilityData`: `stat`, `launch`, `effect`, `max_rank`, `weapon_kind`, `attack_type`, `cooldown`, costo y texto con marcadores.
- `AbilityBook` guarda los rangos y la espera. La barra de poderes es `AbilityBar` (casillas y elegido). Una cosa por clase.
- Una pasiva suma una estadística (sección 8). Un poder se lanza con una forma (sección 7).
- Una habilidad nueva es un `.tres`. Si necesita una forma de lanzar nueva, una clase `LaunchKind`.

## 13. Escenas e interfaz

**La forma se edita en el editor.** Una pantalla, un cuadro, la barra y un mapa son escenas `.tscn`. Ahí van los nodos, la textura, la fuente, el color, la posición y el tamaño.

**El script de una escena solo da función:** lee datos, escribe el texto, muestra u oculta, conecta la entrada y las señales.

- No crea la interfaz en `_ready`.
- No cambia la posición, el ancho ni el alto de un nodo que ya está en la escena.
- Con el texto de ejemplo, el editor y el juego muestran lo mismo.

**La excepción** es el alto, y solo si el texto o los beneficios no entran en lo que la escena ya muestra (fichas de ítem y de habilidad, cuadro de misión, cartelito). El script mide el alto de más y estira el marco hacia abajo, sin tocar los costados.

**Una pantalla con varias funciones se reparte en nodos hijos**, cada uno con su script. El HUD tiene `Orbs`, `SkillBar` y `Menus`, y cada uno es una escena o un nodo con su script.

**Los mapas se pintan en el `TileMap` de la escena.** No se rellenan celda por celda al arrancar.

**Los textos que dos pantallas comparten** van a `ui/shared/` (`ItemLabels`, `QuestText`, `ItemStyle`). Lo que se repite entre dos pantallas se saca a `shared`, no se copia.

Todas las misiones usan la misma escena de diálogo. Una misión nueva es un recurso, no otra escena.

### Sonido

- Constantes (buses, volúmenes, rutas) en `config/audio_config.gd`.
- Scripts en `scripts/audio/`, uno por temática (`SfxPlayer`, `MusicPlayer`, un mapa de evento a sonido).
- Escuchan las señales de `Game` y de las entidades. Ningún módulo de `game/` ni ningún enemigo llama a un reproductor.
- El sonido de un golpe llega después del número y del destello.

## 14. Tamaño, cohesión y estilo de código

- **Un script, una temática.** Si un archivo junta dos temas, se parte.
- **Unas 150 líneas es una alarma, no un tope.** Un archivo más largo está bien si sigue teniendo una sola responsabilidad (SOLID es el criterio, no el número). Si junta dos temas, se parte aunque sea corto.
- Cada script abre con un comentario `##` que dice para qué está, antes de `extends` o `class_name`.
- Tipar todo. `var hp: int`, `func hit(n: int) -> void`.
- Comentar lo que no se lee solo: la función cuyo nombre no alcanza y el tramo que no se sigue de una leída. No comentar lo obvio.
- Responsabilidad única: lo que solo pinta no calcula; lo que calcula no pinta.

## 15. Cómo encarar el desarrollo

### Orden de trabajo en un juego nuevo

1. **Crear el proyecto en Godot.** Eso escribe `project.godot`. El plugin no lo crea. `install.cmd "C:\ruta"` recorre esa ruta y copia el plugin donde encuentra ese archivo.
2. **`/start` arma el esqueleto** de la sección 2. Si `project.godot` no está, para.
3. **Config y datos primero.** Las clases `Resource` de lo que el juego va a tener (`ItemData`, `EnemyData`, …) y el `Catalog`. Un par de fichas de ejemplo.
4. **El hub y los dos o tres módulos mínimos** (`Vitals`, `CombatRules`, `Bag`).
5. **Una rebanada vertical**: un enemigo, un ítem, un mapa chico, una pantalla. Todo con la arquitectura final, aunque sea poco contenido.
6. **Pruebas headless** del contenido y de las reglas, y el runner (sección 16).
7. **Recién entonces, volumen de contenido.** Con la base buena, agregar contenido es repetir un archivo.

### Hábitos

- **Refactorizar al ritmo del contenido.** Cuando una regla necesita un `if` por tipo, es la señal de pasar eso a dato. No se acumula.
- **Cada cambio entra en su carpeta por tema y con su id**, sin tocar código que ya anda.
- **Commits separados por tema**, con mensaje que diga el qué y el dónde. Un commit no mezcla un movimiento de escenas con un cambio de reglas.
- **Mirar antes de cerrar** si el cambio se ve en pantalla. Nada cortado, nada pegado. Las pruebas cubren lo importante y se corren cuando se piden.
- **Registrar en la bitácora** (`docs/design/LOG.md`) una característica del juego ya terminada. Un avance chico o intermedio queda en el commit. Lo que se decide queda en `docs/design/DECISIONS.md`.

## 16. Pruebas

Un juego de contenido se rompe en silencio: una ficha mal escrita no da error hasta que se usa. Las pruebas lo cubren.

- Scripts `tests/test_*.gd` que extienden `SceneTree` y corren con `godot --headless --path . --script res://tests/<archivo>.gd`.
- Cada uno imprime `RESULT OK` al terminar o `FAIL <qué>` en cada chequeo roto.
- Un runner (`tests/run_tests.ps1`) las corre todas con timeout y falla si aparece un error de script, un `FAIL` o falta `RESULT OK`.
- Qué cubrir primero: que todas las fichas carguen y pasen `ContentCheck`; las reglas de combate con números conocidos; el sorteo de botín (distribución); los registros (cada nombre conocido responde); la interfaz instanciada sin errores.
- Una escena nueva se verifica instanciándola y dejando correr unos cuadros.

## 17. Checklists

**Un enemigo nuevo**
- [ ] `resources/enemies/<id>.tres`
- [ ] `scripts/enemies/<id>/<id>.gd` (extiende `Enemy`)
- [ ] `scenes/enemies/<id>/<id>.tscn` (instancia `enemy.tscn`)
- [ ] Sin `if kind == ...` en ninguna regla
- [ ] `ContentCheck` sin avisos y pruebas en verde

**Un ítem nuevo**
- [ ] `resources/items/<id>.tres` con `slot`, `weapon_kind`, `attack_type`, `rarity`, `loot_role` y `loot_from` si cae como botín
- [ ] Ningún script menciona su id

**Una habilidad nueva**
- [ ] `resources/abilities/<id>.tres` con `stat` o `launch`, rangos, costos y texto con marcadores
- [ ] Si es una forma de lanzar nueva: una clase `LaunchKind` y una línea en el registro

**Una misión nueva**
- [ ] `resources/quests/<id>.tres`; usa el cuadro de misión que ya existe
- [ ] Si necesita un paso nuevo: una clase y una línea en `QuestStepKinds`

**Una pantalla nueva**
- [ ] `scenes/ui/<pantalla>.tscn` con la forma completa en el editor
- [ ] Un script que solo da función
- [ ] Textos compartidos en `ui/shared/`
- [ ] Revisada a ojo: nada cortado, nada pegado

**Un tipo nuevo de algo que ya tiene registro**
- [ ] Una clase que extiende la base, una línea en el registro, `ContentCheck` lo reconoce

## 18. Anti-patrones

| Mal | Por qué | En su lugar |
|---|---|---|
| `if kind == "goblin"` en la base | Ata la regla a un contenido | Campo en la ficha o estrategia |
| Un script que sabe de todo | Cualquier cambio lo rompe | Un módulo por tema |
| Cifras sueltas en un script | Nadie las encuentra al balancear | `config/` o la ficha |
| Una ficha sin los datos que la distinguen | Hay que leer código para entenderla | Un campo por rasgo |
| Texto armado en los módulos de juego | Mezcla regla con presentación | Texto en la ficha con marcadores |
| Interfaz creada en `_ready` | El editor y el juego difieren | Escena con los nodos |
| Un módulo que llama a un reproductor o una ventana | La partida depende de la salida | Señal que otros escuchan |
| Copiar un script a otra pantalla | Dos lugares que arreglar | Sacarlo a `shared` |
| Un archivo que crece mezclando temas | Responsabilidades mezcladas | Partir por tema; el largo solo avisa |
| Un valor mágico para "cualquiera" | Hay que recordar la excepción | Vacío significa cualquiera |
| Un ID de contenido en el código | El contenido ya no es solo dato | La referencia va en un recurso |

## 19. Trampas de Godot y GDScript

- **`:=` sobre un `Variant` no compila.** `var id := dict[key]` falla. Se tipa a mano: `var id: String = dict[key]`.
- **Un `class_name` nuevo no existe hasta que Godot lo registra.** Abrí el editor o corré `godot --headless --path . --import`. En modo `--script` sin eso, las demás clases fallan con "Could not find type".
- **En `--script`, un `load()` a nivel de clase de algo que usa un autoload falla al compilar**, porque los autoloads aún no existen. Se declara la variable y se asigna dentro de `_init`, tras esperar dos cuadros.
- **Un `.tscn` o `.tres` con BOM no abre.** Escribirlos en UTF-8 sin BOM (en PowerShell, `Set-Content -Encoding utf8` agrega el BOM).
- **Los `.uid` van al repositorio**, junto a sus scripts y recursos. Si faltan, Godot los regenera y ensucia el historial.
- **Mover una escena exige actualizar las rutas** que la citan (`const SCENE := "res://…"`). `ContentCheck` y una prueba que instancie todas las escenas lo detectan.
- **`load()` devuelve el mismo objeto cacheado.** Una ficha modificada en runtime queda modificada para todos. Las fichas son de solo lectura; el estado vive en los módulos.
- **Un registro de estrategias es `static`**: una instancia por forma, sin estado propio. El estado va en el módulo que la llama.

## 20. Resumen de una línea por regla

1. El contenido es un `.tres`; la regla es un script; la forma es una escena.
2. Un contenido nuevo no toca código que ya anda.
3. Un `if` comprueba una situación, nunca nombra un tipo.
4. Lo que cambia por tipo es un campo o una estrategia de un registro.
5. Los módulos de la partida emiten señales; la interfaz y el sonido escuchan.
6. Una cifra del juego va a `config/`; una cifra de un contenido, a su ficha.
7. Un script, una temática. Las ~150 líneas avisan; la responsabilidad única decide.
8. Los números se calculan en el módulo; el texto lo arma la interfaz.
9. El script de una escena da función, no forma.
10. Si el contenido se rompe en silencio, una prueba lo grita.
