---
name: commit
description: >-
  Lee lo que está en staging, arma el mensaje de commit y copia al portapapeles
  el comando listo para pegar. Se usa con /commit. No ejecuta el commit.
disable-model-invocation: true
---

# Commit

Arma el comando de commit a partir de lo que ya está en staging y lo deja en el portapapeles. No corre `git commit` ni `git add`.

## Pasos

1. En la raíz del repo, leé solo el staging:

```
git diff --cached --name-only
git diff --cached
```

2. Si no hay nada en staging, decilo y parar. No armes un commit con lo que no está staged. No copies nada al portapapeles.

3. Si hay un secreto (`.env`, credenciales, llaves), avisalo y no armes el comando hasta que salga del staging.

4. El mensaje dice por qué, en español, en una o dos frases. No listes archivos. Empieza con uno de estos prefijos y dos puntos:

- `feat:` comportamiento nuevo
- `fix:` un fallo
- `test:` una prueba
- `doc:` documentación o reglas

5. Si el staging mezcla temas, no armes un solo commit. Proponé uno por tema, en el orden en que se commitean, cada uno con su prefijo, su porqué y las rutas que le tocan. No copies un comando: commitearía la mezcla. La persona deja en staging solo el primero y vuelve a llamar `/commit`.

6. Si es un solo tema, el comando va en una sola línea de PowerShell, con el mensaje entre comillas simples:

```
git commit -m 'feat: mensaje'
```

Si el mensaje tiene un apóstrofo, duplicarlo (`no''s`).

7. Copiá esa línea al portapapeles. No la ejecutes:

```
Set-Clipboard -Value "git commit -m 'feat: mensaje'"
```

8. En el chat, mostrá la misma línea en un bloque de código y una línea: está en el portapapeles. Si propusiste varios commits, uno por renglón con una línea en blanco entre ellos, y no copies ninguno. No uses lista de markdown.
