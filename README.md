# ChambIA 💼

**Una skill para Claude que te acompaña en tu búsqueda de trabajo:** evalúa avisos, arma CVs a medida de una página compatibles con ATS, responde los formularios de postulación y busca avisos en LinkedIn por ti.

Nació de una búsqueda laboral real en Chile, después de revisar decenas de avisos y armar más de 30 CVs a medida. Todo lo que aprendimos en ese proceso quedó convertido en reglas.

## Qué hace

| Le dices… | ChambIA… |
|---|---|
| "¿Y este?" + el texto o las capturas de un aviso | Te dice si calza (alto, medio o bajo), qué cumples, qué te falta, cuáles son los excluyentes y si vale la pena postular |
| "Ármame el CV" | Adapta tu CV al aviso en una página, compatible con ATS, y genera el PDF |
| "¿Cuántos años de experiencia tienes en…? (máx. 255 caracteres)" | Te entrega la respuesta lista para copiar, sin inflar nada |
| "¿Cuánto pido?" | Sugiere la pretensión de renta líquida (y bruta) según el cargo y tu último sueldo |
| "Busca avisos que se ajusten a mi perfil" | Recorre LinkedIn con un navegador y te entrega una lista ordenada por calce |
| "¿Le escribo a la reclutadora?" | Redacta la nota de conexión y el mensaje directo |

## La regla de oro

**ChambIA nunca inventa experiencia.** Si un aviso pide algo que no has confirmado, te pregunta antes de ponerlo en tu CV. Un CV inflado se cae en la primera entrevista.

## Instalación

### En Claude (claude.ai o la app de escritorio)
Funciona desde el **plan gratuito** de Claude.

1. Activa **Code execution and file creation** en **Settings → Capabilities** (en algunas versiones aparece como "Create and edit files"). Las skills lo necesitan.
2. Descarga este repositorio como `.zip` (botón **Code → Download ZIP**).
3. En Claude, ve a **Customize → Skills**, haz clic en **+**, luego en **Create skill** y elige **Upload a skill**. Sube el `.zip`.
4. Activa ChambIA en tu lista de skills.

En planes de empresa (Team o Enterprise), el administrador tiene que habilitar las skills para la organización.

### En Claude Code
```bash
git clone https://github.com/ismasegoviavial/chambIA ~/.claude/skills/chambia
```

## Primer uso
1. Copia `references/perfil_ejemplo.md` como `perfil.md` y complétalo con tus datos, o simplemente sube tu CV y tu perfil de LinkedIn en PDF y pídele a Claude que arme tu perfil.
2. Pega tu primer aviso y pregunta: **"¿Y este?"**

> ⚠️ **No subas tu `perfil.md` ni tus CVs a un repositorio público.** Contienen tu teléfono, tu correo y tu historial de sueldos. El `.gitignore` de este repositorio ya los excluye.

## Contenido

```
chambia/
├── SKILL.md                     # Instrucciones para Claude
├── templates/cv_plantilla.html  # Plantilla del CV (datos ficticios)
├── scripts/render_cv.sh         # Genera el PDF con Chrome y verifica que sea de una página
└── references/
    ├── perfil_ejemplo.md        # Estructura del perfil (ficticio)
    ├── filtros.md               # Patrones para descartar avisos rápido
    ├── formularios.md           # Respuestas tipo, límites de caracteres y renta líquido ↔ bruto
    └── linkedin.md              # Cómo buscar avisos con un navegador
```

## Requisitos
- Para generar PDFs: Google Chrome o Chromium (y opcionalmente `poppler-utils` para verificar las páginas).
- Para buscar en LinkedIn: un navegador que Claude pueda controlar (la app de escritorio de Claude o la extensión Claude in Chrome), con tu sesión iniciada. Sin eso, igual puedes pegar el texto de cada aviso.

## Limitaciones
- Las referencias de renta y la conversión líquido ↔ bruto son aproximadas y pensadas para Chile. Verifica con tu liquidación.
- LinkedIn puede limitar la navegación automatizada. En ese caso, pega el texto del aviso.
- ChambIA te ayuda a postular mejor. No garantiza entrevistas.

## Licencia
MIT. Úsala, adáptala y compártela.
