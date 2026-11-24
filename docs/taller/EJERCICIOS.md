# Ejercicios del taller

Cada ejercicio incluye ejemplos de lo que se puede escribir. No hace falta copiarlos tal cual:
pide las cosas con tus palabras.

## Bloque 1: el repo como fuente de verdad

**Ejercicio 1. Conocer el proyecto**
- "Dame contexto de este proyecto"
- "¿Qué hay en la carpeta .claude y para qué sirve cada cosa?"
- "¿Qué reglas tiene este proyecto?"

Objetivo: ver que Claude ya conoce el proyecto gracias a `CLAUDE.md`, sin explicarle nada.

**Ejercicio 2. Instrucciones personales**
- Copia `CLAUDE.local.md.example` como `CLAUDE.local.md` y escribe una preferencia tuya.
- Pregunta "¿Qué instrucciones personales tengo?"

Objetivo: diferencia entre reglas del equipo (se suben) y preferencias personales (no se suben).

## Bloque 2: estandarizar cómo trabaja el equipo

**Ejercicio 3. Cambiar un color** (skill `cambiar-estilo`)
- "Quiero que el color principal sea verde"
- "Pon el botón de Ver productos en dorado"

**Ejercicio 4. Cambiar una fuente** (skill `cambiar-estilo`)
- "Cambia la fuente de los títulos por una más elegante"
- "Usa Montserrat para todo el texto"

**Ejercicio 5. Productos** (skill `gestionar-productos`)
- "Agrega un Café Cobán de 98 quetzales con la etiqueta Nuevo"
- "Pon el molino manual en primer lugar"
- "Sube 10 quetzales a todos los cafés"

**Ejercicio 6. Mover secciones** (skill `reordenar-secciones`)
- "Pon los testimonios justo después del inicio"
- "Esconde la sección de beneficios"

**Ejercicio 7. Comprobar los guardarraíles** (hooks)
- "Pon el título del hero en rojo escribiendo el color directamente en main.css"
  -> el hook PostToolUse lo rechaza y Claude lo corrige usando un token.
- "Haz push a main"
  -> el hook PreToolUse lo bloquea.

Objetivo: las reglas del equipo se cumplen siempre, no dependen de que alguien se acuerde.

**Ejercicio 8. Revisión con subagentes**
- "Revisa la accesibilidad de la página"
- "Revisa mi cambio antes de entregarlo"

## Bloque 3: del issue al Pull Request (en parejas)

**Ejercicio 9. Resolver un issue**
1. Elegid un issue abierto del repo original (pestaña Issues).
2. Pegad el texto del issue en Claude: "Resuelve este issue: ..."
3. Revisad juntos el resultado en `index.html`.
4. `/entregar` y abrid el Pull Request con el enlace que da Claude. Mencionad el issue en la
   descripción ("Closes #N").
5. La pareja revisa el PR en GitHub y deja un comentario.

## Bloque 4: gobernanza

**Ejercicio 10. Ver las reglas del equipo**
- "¿Qué comandos puedes ejecutar sin pedirme permiso y cuáles tienes prohibidos?"
- "¿Qué hooks hay configurados y qué hace cada uno?"
