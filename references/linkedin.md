# Buscar avisos en LinkedIn con un navegador

## Requisitos
- Un navegador que Claude pueda controlar (por ejemplo, el navegador integrado de la app de escritorio de Claude o la extensión Claude in Chrome).
- Sesión de LinkedIn iniciada en ese navegador. Si LinkedIn pide iniciar sesión, pídele al usuario que lo haga él. Claude nunca escribe contraseñas.
- Solo lectura: no postular, no guardar avisos, no enviar mensajes, no seguir empresas.

## URLs útiles
Búsqueda con palabras clave, ubicación y antigüedad:

```
https://www.linkedin.com/jobs/search/?keywords=<palabras>&location=Santiago%2C%20Chile&f_TPR=<filtro>
```

- `f_TPR=r86400`: últimas 24 horas
- `f_TPR=r604800`: última semana
- Paginación (en la página de resultados): agrega `&start=25`, `&start=50`, etc. (25 avisos por página).

## Procedimiento
1. Define 3 búsquedas que cubran el perfil (por ejemplo: "planificación control de gestión", "planificación operaciones logística" y "estrategia analytics procesos").
2. Para cada búsqueda, recorre **todas** las páginas. Extrae el texto del listado (título, empresa, comuna, modalidad, antigüedad y si ya postuló, que aparece como "Solicitados").
3. Descarta por título lo que claramente no calza: prácticas, ventas, cargos técnicos de otro rubro, empresas o modalidades que el usuario excluyó (ver `filtros.md`).
4. Abre en detalle los avisos cuyo título calce y lee las funciones y los requisitos. En el panel de detalle, el texto útil va desde "Acerca del empleo" hasta "Acerca de la empresa".
5. Evalúa cada aviso con el flujo de evaluación de la skill.

## Cómo reportar
- Di **qué revisaste:** cuántas búsquedas, cuántas páginas de cada una, cuántos avisos abriste en detalle y cuáles juzgaste solo por el título.
- Si te detuviste antes de terminar, dilo y ofrece seguir.
- Ordena el resultado en "Las mejores", "Para considerar con reparos" y "Descartadas" (con el motivo en pocas palabras).
- Señala los que ya aparecen como "Solicitados" para no repetir postulaciones.
- Termina proponiendo con cuál CV empezar.

## Problemas comunes
- **LinkedIn bloquea la página (error 429) o pide iniciar sesión:** pide al usuario que pegue el texto del aviso.
- **El panel de detalle muestra un aviso anterior:** espera a que el título del panel coincida con el aviso que abriste antes de leer.
- **Los resultados se repiten entre búsquedas:** deduplica por título y empresa.
