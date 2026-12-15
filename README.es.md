# Skills de Tintero

[Read in English](README.md)

Skills para agentes de IA (Claude Code, Codex, Cursor) conectados al servidor MCP de Tintero de escritorio. Sirven para usar Tintero como segundo cerebro para escribir, documentar, estudiar e investigar, no solo para novelas.

El servidor MCP de Tintero ya explica sus tools y cómo usarlas bien. Estas skills añaden lo que él no hace solo: flujos de varios pasos y los criterios que hacen bueno un resultado (resúmenes, tests, esquemas, documentación, fichas, revisiones). Qué leer primero y en qué orden, qué guarda el agente en su memoria, qué te deja a ti y cuándo pregunta antes de actuar.

## Requisitos

- Tintero de escritorio, con el servidor MCP activado en Configuración > Avanzado > MCP.
- Un agente conectado a ese servidor. Cada skill usa solo las tools que permitas; si falta alguna, el agente lo dice y se salta ese paso.
- Algunas skills escriben en la agenda, las metas o la guía para agentes. Te preguntan antes, así que el permiso de preguntar al autor (`ask_author`) ayuda pero no es obligatorio: sin él preguntan en el chat.

## Skills

### Flujos de segundo cerebro

| Skill | Qué hace |
| --- | --- |
| `session-briefing` | Al empezar una sesión, un resumen corto: qué ha cambiado desde la última vez, metas, agenda vencida y próxima, notas pendientes. Al terminar, deja una marca para la siguiente. |
| `review` | Revisión diaria, semanal o mensual: palabras y minutos, metas, agenda, documentos tocados y un siguiente paso que puedes apuntar en la agenda. |
| `goal-cascade` | Divide un objetivo a largo plazo con fecha en hitos fechados y metas de escritura, y solo los crea cuando apruebas el plan. |
| `learn-preferences` | Apunta cada corrección que le haces al agente; cuando se repite, propone añadirla como regla a la guía para agentes del proyecto. |
| `vault-migration` | Pasa notas de Obsidian a Tintero: una nota por documento, los `[[wikilinks]]` convertidos en enlaces internos y las etiquetas del frontmatter en palabras clave. |

### Calidad de resultado

| Skill | Qué hace |
| --- | --- |
| `summaries` | Resúmenes de un tema, un capítulo o un documento técnico al nivel que necesites (corto, de estudio, ejecutivo, hoja de repaso de una página): fiel a la fuente, cifras y nombres exactos, estructurado por ideas. |
| `practice-exams` | Tests de opción múltiple, por tema o simulacro de todo el temario: distractores creíbles, opciones equilibradas, preguntas de causa y comparación, explicaciones; y cómo corregir un test que ya has hecho. |
| `explain-topic` | Explica un tema de tus apuntes al nivel que pidas, como una cadena de causas con un ejemplo y una comprobación de comprensión, solo con lo que dicen los apuntes. |
| `character-and-world-sheets` | Completa o crea fichas de personaje y elementos del mundo a partir del texto, sin inventar y sin borrar lo que escribiste; los lugares enlazados con lo que los contiene. |
| `timelines-grids-maps` | Cronologías, parrillas de tramas y mapas de estructura de una historia: carriles, tramas como columnas, celdas que dicen qué cambia, flechas solo donde hay una causa. |
| `manuscript-review` | Revisiones de un capítulo o un diálogo dejadas como anotaciones y propuestas de edición, erratas, e informes de lector beta en un documento aparte; nunca reescribe tu texto. |

### Funciones nuevas sobre Tintero

Combinan lo que el agente hace fuera (leer una web, un PDF o un fichero, buscar en internet, escribir ficheros) con lo que Tintero ya tiene (fuentes y citas, agenda, cronologías, metas, enlaces internos, memoria del proyecto).

| Skill | Qué hace |
| --- | --- |
| `capture-source` | Una URL, PDF, paper o artículo pegado pasa a ser una fuente con datos de cita (solo lo que la fuente dice) y una nota de lectura con ideas y citas literales con página o sección, enlazada con los apuntes relacionados. |
| `research-question` | Investiga una pregunta en tus apuntes y, si lo permites, fuera. La nota de síntesis separa lo que dicen tus apuntes de lo nuevo, cita cada afirmación externa y lista lo que sigue abierto. |
| `spaced-repetition` | Un plan de repasos en la agenda con intervalos crecientes (1, 3, 7, 14, 30 días, ajustados a la fecha del examen). Cada resultado reprograma el tema por cajas de Leitner, guardado en la memoria del proyecto y sin recordatorios duplicados. |
| `thesis-planner` | Para un TFG, tesis o informe largo: estructura de capítulos con presupuesto de palabras, cronograma hacia la fecha de entrega (metas, agenda), bibliografía con el estilo configurado e hitos de revisión. |
| `continuity-review` | Revisión de continuidad de una novela encima del `continuity_check` del servidor: quién sabe qué y cuándo, edades y fechas contra la cronología y el calendario de la historia, objetos y heridas, cambios de nombre. Cada hallazgo con dos citas; informe en un documento aparte. |
| `argument-check` | Lógica de un ensayo, informe o documentación: afirmaciones sin apoyo, conclusiones que no salen de lo dicho, términos con dos sentidos, contradicciones y cifras que no cuadran entre secciones. Con citas y propuestas; nunca reescribe sin permiso. |

### Usos éticos: aprender y revisar sin que la IA escriba por ti

Ayudan, enseñan, comprueban y ordenan. Ninguna escribe tu obra: dan observaciones, pistas e informes, y lo que cambia en tu texto lo decides tú. Cuando dejan marcas en un capítulo o documento, van como anotaciones (en una capa propia, tras leer las que ya hay) que nunca cambian el texto.

| Skill | Qué hace |
| --- | --- |
| `exercise-sheets` | Ejercicios de desarrollo, problemas o casos prácticos de tus apuntes, con dificultad graduada, y las soluciones y los criterios de corrección en un documento aparte para que no las veas. Los tipo test son `practice-exams`. |
| `exercise-review` | Corrige tus respuestas a una hoja: bien, parcial o mal por ejercicio, con el porqué citando tus apuntes, el error concreto y una pista. No reescribe tus respuestas ni te da la solución si no la pides. |
| `syllabus-outline` | Esquema de un temario completo: índice, ideas clave de cada tema y relaciones (causa, continuación, contraste), como flowmap o documento con enlaces a cada tema. |
| `socratic-tutor` | Te guía con preguntas y pistas graduadas, solo con tus apuntes. Da la respuesta solo si la pides tras intentarlo. |
| `writing-coach` | Feedback para que mejores tu texto: pocas observaciones priorizadas con cita, el porqué y una dirección, nunca un texto sustituto. |
| `readability-pass` | Mide la complejidad de cada capítulo con `analyze_prose` y anota los pasajes más densos para una lectura fácil o un público dado; no reescribe. |
| `fact-check` | Comprueba las afirmaciones de un documento contra tus fuentes y apuntes: confirmada, contradicha (con la fuente) o sin fuente, en un informe aparte. |

Cada `SKILL.md` trae un ejemplo de petición.

## Skills experimentales

`experimental/` guarda otras once skills que no están en el plugin: en nuestras pruebas no mejoraron lo que el agente hace solo con Tintero, o no se pudieron probar. Son `ask-the-base`, `ingest`, `lint`, `meeting-notes`, `outlines-and-flowmaps`, `study-pack`, `relink`, `plain-language`, `technical-writing`, `pdf-to-chapters` y `ai-contributions-report`. Se instalan con `--experimental` o copiándolas a mano.

## Instalación

### Claude Code (recomendado: como plugin)

```
/plugin marketplace add fnadalrod/tintero-skills
/plugin install tintero-skills@tintero
```

Para actualizar: `/plugin marketplace update tintero`. Mientras el repositorio sea privado, Claude Code lo clona con tus credenciales de git, así que necesitas acceso a él (por ejemplo, con la sesión de `gh auth login`).

### Con el instalador (Claude Code sin plugin, Codex, Cursor u otra carpeta)

Clona el repositorio y ejecuta el instalador. Copia las skills a la carpeta donde lee las suyas cada agente:

```
git clone https://github.com/fnadalrod/tintero-skills.git
cd tintero-skills
./install.sh claude              # ~/.claude/skills, todos los proyectos
./install.sh claude --project .  # .claude/skills, solo ese proyecto
./install.sh codex               # ~/.codex/skills
./install.sh cursor --project .  # .cursor/skills
./install.sh --dir RUTA          # cualquier otra carpeta
```

- `--link` crea enlaces en vez de copias, así que `git pull` las actualiza.
- `--experimental` instala también las de `experimental/`.
- `--uninstall` las quita.

En Windows, lo mismo con `.\install.ps1 claude`, `.\install.ps1 cursor -Project .` o `.\install.ps1 -Dir RUTA`.

Codex y Cursor han cambiado de carpeta de skills alguna vez. Si tu versión lee otra, usa `--dir`. Si no lee skills, pega el contenido de un `SKILL.md` en una regla del proyecto.

### Conectar el agente con Tintero

En Tintero, abre **Configuración > Avanzado > MCP**, activa **Activar el servidor MCP** y pulsa **Aplicar**. En **Conecta tu agente**, **Conectar** deja configurados Claude Code, Cursor o Claude Desktop, sin puerto ni token que copiar. Para Codex u otro agente, pon en su configuración de servidores MCP la dirección de **Escuchando en** (con `/mcp` al final) y el **Token de acceso** del apartado **Avanzado**. Después, reinicia el agente.

## Para quien contribuya

Las contribuciones son bienvenidas. Antes de enviar una skill, comprueba que lo hace mejor que el agente solo con Tintero: cómo hacerlo, y qué hace buena una skill aquí, en [CONTRIBUTING.md](CONTRIBUTING.md) (en inglés).

`catalog.txt` lista los nombres de tools y prompts del servidor MCP de Tintero. Las skills solo pueden nombrar tools que estén ahí.

```
python3 scripts/refresh_catalog.py [ruta-a-tintero/src/app/application/services/mcp]
python3 scripts/check.py
```

`check.py` comprueba el frontmatter de cada skill (`name` igual a su carpeta, `description` presente y de menos de 1024 caracteres) y que cada nombre de tool entre comillas invertidas esté en el catálogo. Sale con 1 y dice qué falla.

## Licencia

MIT. Ver [LICENSE](LICENSE).
