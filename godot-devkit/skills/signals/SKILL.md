---
name: signals
description: >-
  Lista señales que se emiten y nadie escucha, y conexiones a una señal que ya
  no existe. Se usa con /signals. No conecta ni borra.
disable-model-invocation: true
---

# Señales

La partida emite. La interfaz y el sonido escuchan. Si el cable falta, el golpe ocurre y no hay número ni sonido.

1. En `scripts/`, buscá cada `signal` y cada `.emit(`.
2. Buscá quién escucha: `.connect(` en `*.gd` y `[connection signal=` en `*.tscn`.
3. Listá cada señal que se emite y nadie conecta, con el script que la emite.
4. Listá cada conexión a una señal que ese nodo o ese script ya no declara, con el archivo y la línea.
5. No conectes ni borres. Cada señal o conexión rota en su renglón, con una línea en blanco entre una y otra. No uses lista de markdown. Si no hay nada, una línea: sano.
