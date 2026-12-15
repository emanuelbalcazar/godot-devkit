---
name: numbers
description: >-
  Contrasta un número cerrado en docs/design/DECISIONS.md con lo que hace el
  código, en un caso conocido. Se usa con /numbers. No cambia la cifra.
disable-model-invocation: true
---

# Números

La persona dice qué cifra quiere comprobar (daño, precio, botín, vida, experiencia).

1. Leé esa cifra en `docs/design/DECISIONS.md`. Si no está cerrada, parás: la cierra `design`.
2. Buscá dónde el código la aplica, en `scripts/config/` o en la ficha.
3. Calculá un caso conocido y mostrá la cuenta: el dato, la fórmula y el resultado.
4. Si el código no da ese resultado, decí la diferencia. No cambies el número ni el script.
5. Tres renglones, con una línea en blanco entre ellos: la cifra de la hoja, la cuenta, y si cierra. No uses lista de markdown.
