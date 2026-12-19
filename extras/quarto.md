# Markdown, R Markdown y Quarto
## De escribir documentos a publicar análisis reproducibles

## 1. Introducción

Durante el curso hemos utilizado diferentes herramientas para escribir código, documentar procedimientos, analizar datos y presentar resultados.

También hemos conocido Markdown y R Markdown, dos herramientas que permiten estructurar documentos e integrar código de programación.

Pero ¿sabías que podemos utilizar estas mismas ideas para crear reportes profesionales, presentaciones, libros digitales, sitios web y tableros interactivos?

Para comprender cómo podemos lograrlo, conoceremos tres herramientas que comparten una misma filosofía, pero tienen diferentes posibilidades:

- **Markdown:** permite escribir documentos estructurados mediante texto plano.
- **R Markdown:** permite combinar texto, código de R y resultados dentro de un mismo documento.
- **Quarto:** amplía estas posibilidades y permite construir publicaciones reproducibles utilizando diferentes lenguajes de programación.

La idea es comprender cómo pasamos de escribir documentos a construir productos completos de comunicación científica y técnica.

---

# 2. Markdown: escribir documentos estructurados

## ¿Qué es Markdown?

Markdown es un lenguaje de marcado ligero que permite dar formato a documentos utilizando texto plano.

Su principal característica es que no necesitamos utilizar un procesador de textos para estructurar la información. Podemos escribir directamente utilizando una sintaxis sencilla.

Por ejemplo, para crear un encabezado utilizamos el símbolo `#`, para crear una lista utilizamos guiones y para resaltar una palabra utilizamos asteriscos.

Un documento Markdown utiliza la extensión `.md`.

### Ejemplo

```markdown
# Introducción a R

## Análisis de datos

R es un lenguaje de programación utilizado
para el análisis estadístico.

### Algunas características

- Manipulación de datos.
- Análisis estadístico.
- Visualización de información.

**R es una herramienta de código abierto.**
```

El resultado es un documento estructurado con encabezados, párrafos, listas y texto resaltado.

## ¿Qué podemos hacer con Markdown?

Markdown permite incorporar diferentes elementos:

| Elemento | Sintaxis |
|---|---|
| Encabezado 1 | `# Título` |
| Encabezado 2 | `## Subtítulo` |
| Negritas | `**texto**` |
| Cursivas | `*texto*` |
| Lista | `- elemento` |
| Lista numerada | `1. elemento` |
| Enlace | `[texto](URL)` |
| Imagen | `![descripción](imagen.png)` |
| Código | `` `código` `` |
| Bloque de código | Tres acentos graves |

También podemos construir tablas, incorporar imágenes, escribir ecuaciones matemáticas y organizar bloques de código.

### ¿Dónde se utiliza Markdown?

Markdown se ha convertido en una herramienta muy popular para documentar proyectos y compartir información.

Algunos ejemplos son:

- GitHub: documentación de repositorios mediante archivos README.
- Documentación de software.
- Blogs y plataformas de publicación.
- Notas y apuntes.
- Documentación técnica.
- Sistemas de gestión de conocimiento.

![Ejemplo de documentación Markdown en GitHub](https://docs.github.com/assets/cb-11934/images/help/writing/readme-rendered.png)

### ¿Cuál es su principal limitación?

Markdown permite estructurar y presentar información, pero por sí solo no ejecuta código de programación.

Por ejemplo, podemos escribir:

```markdown
La media de los datos es 25.
```

Pero Markdown no puede calcular automáticamente esa media a partir de una base de datos.

Para lograrlo necesitamos integrar un lenguaje de programación.

Y precisamente aquí aparece R Markdown.

---

# 3. R Markdown: integrar programación y documentación

## ¿Qué es R Markdown?

R Markdown es una herramienta que permite combinar texto, código de R y resultados dentro de un mismo documento.

Su extensión es `.Rmd`.

A diferencia de un archivo Markdown tradicional, un documento R Markdown puede ejecutar instrucciones de R e incorporar automáticamente sus resultados.

Esto permite construir reportes reproducibles: documentos donde el código, los cálculos y las visualizaciones forman parte del mismo proceso de elaboración.

### ¿Cómo funciona?

Un documento R Markdown integra tres componentes principales:

1. **YAML:** contiene los metadatos y las opciones de configuración del documento.
2. **Markdown:** contiene el texto y la estructura del documento.
3. **Chunks:** contienen los bloques de código que se ejecutarán.

### Ejemplo de un documento R Markdown

````markdown
---
title: "Análisis de datos"
author: "Estudiante"
date: "2026-12-19"
output: html_document
---

# Introducción

En este documento realizaremos un análisis
del conjunto de datos iris.

## Exploración de los datos

```{r}
head(iris)
```

## Estadísticas descriptivas

```{r}
summary(iris)
```

## Visualización

```{r}
library(ggplot2)

ggplot(iris, aes(x = Sepal.Length,
                 y = Sepal.Width,
                 color = Species)) +
  geom_point() +
  theme_minimal()
```
````

Observemos que podemos escribir explicaciones y ejecutar código dentro del mismo documento.

Cuando generamos el reporte, R Markdown ejecuta los chunks e incorpora los resultados en el documento final.

## ¿Cómo se genera el documento?

R Markdown utiliza principalmente dos herramientas:

- **knitr:** ejecuta los chunks de código y recupera sus resultados.
- **Pandoc:** transforma el documento en el formato de salida seleccionado.

El proceso puede representarse así:

```text
          ARCHIVO .Rmd
               |
               v
             knitr
               |
        Ejecuta el código
          de los chunks
               |
               v
          ARCHIVO .md
               |
               v
            Pandoc
               |
               v
        DOCUMENTO FINAL
               |
       +-------+-------+
       |       |       |
      HTML    PDF    WORD
```

En RStudio podemos realizar este proceso mediante el botón **Knit**.

## ¿Qué podemos generar con R Markdown?

R Markdown permite producir diferentes tipos de documentos:

- Reportes HTML.
- Documentos PDF.
- Documentos Word.
- Presentaciones.
- Documentos académicos.
- Reportes estadísticos reproducibles.

Por ejemplo, podemos generar un reporte que contenga los resultados de una investigación, sus tablas estadísticas y las gráficas construidas con `ggplot2`.

![Ejemplo de documento R Markdown](https://rmarkdown.rstudio.com/lesson-2/images/markdown.png)

## ¿Por qué es importante la reproducibilidad?

Imaginemos que realizamos un análisis estadístico y obtenemos una serie de resultados.

Si posteriormente cambia nuestra base de datos, tendríamos que actualizar manualmente las tablas, gráficas y conclusiones.

Con R Markdown podemos ejecutar nuevamente el documento y obtener resultados actualizados.

Esto permite que el análisis y su documentación permanezcan conectados.

**La reproducibilidad consiste en conservar el procedimiento que permite obtener los resultados, no solamente presentar los resultados finales.**

---

# 4. Quarto: ampliar las posibilidades de publicación

## ¿Qué es Quarto?

Quarto es un sistema de publicación científica y técnica de código abierto desarrollado por Posit.

Retoma muchas de las ideas de R Markdown, pero amplía sus posibilidades de publicación e integración con otros lenguajes de programación.

Su extensión de archivo es `.qmd`.

Al igual que R Markdown, permite combinar:

- Texto Markdown.
- Código ejecutable.
- Resultados.
- Tablas.
- Gráficas.
- Ecuaciones matemáticas.
- Referencias bibliográficas.

Sin embargo, Quarto no está limitado al lenguaje R.

También permite trabajar con Python, Julia y Observable JavaScript.

![Ejemplo de publicación Quarto](https://quarto.org/images/demo-jupyter-output.png)

## ¿Por qué surgió Quarto?

R Markdown fue una herramienta muy importante para integrar programación y documentación.

Sin embargo, el análisis de datos y la investigación científica comenzaron a involucrar cada vez más lenguajes de programación y diferentes formas de publicación.

Quarto surge para ofrecer un sistema unificado que permita crear publicaciones reproducibles sin depender exclusivamente de R.

Esto significa que podemos utilizar diferentes lenguajes dentro de un mismo ecosistema de publicación.

## ¿Qué podemos crear con Quarto?

Además de los reportes tradicionales, Quarto permite crear:

| Producto | Aplicación |
|---|---|
| Reportes | Presentar resultados de análisis e investigaciones. |
| Documentos PDF | Elaborar informes académicos y técnicos. |
| Presentaciones | Exponer proyectos y resultados. |
| Sitios web | Publicar materiales educativos y documentación. |
| Blogs | Compartir artículos y análisis. |
| Libros digitales | Organizar contenidos en capítulos. |
| Dashboards | Construir tableros de información. |

### Presentaciones

Podemos crear presentaciones que funcionan directamente en un navegador mediante RevealJS.

Estas presentaciones pueden incorporar animaciones, transiciones, código, gráficas y elementos interactivos.

### Sitios web

Podemos organizar múltiples documentos en un sitio web con navegación, secciones y diferentes páginas.

### Libros digitales

Podemos reunir varios documentos `.qmd` en una publicación organizada por capítulos.

### Dashboards

Podemos integrar indicadores, tablas y visualizaciones para explorar información de manera más dinámica.

![Ejemplo de dashboard en Quarto](https://quarto.org/docs/dashboards/)

La posibilidad de integrar Shiny permite, además, desarrollar aplicaciones con componentes interactivos.

---

# 5. Markdown vs. R Markdown vs. Quarto

Ahora que conocemos las tres herramientas, podemos compararlas directamente.

| Característica | Markdown | R Markdown | Quarto |
|---|---|---|---|
| Extensión | `.md` | `.Rmd` | `.qmd` |
| Texto estructurado | Sí | Sí | Sí |
| Sintaxis Markdown | Sí | Sí | Sí |
| Código ejecutable | No nativo | Sí | Sí |
| Código R | No nativo | Sí | Sí |
| Código Python | No nativo | Sí, mediante configuraciones | Sí |
| Código Julia | No nativo | No es su enfoque principal | Sí |
| Gráficas automáticas | No nativo | Sí | Sí |
| Reportes HTML | Mediante herramientas adicionales | Sí | Sí |
| Documentos PDF | Mediante herramientas adicionales | Sí | Sí |
| Documentos Word | Mediante herramientas adicionales | Sí | Sí |
| Presentaciones | Mediante herramientas adicionales | Sí | Sí |
| Libros digitales | Mediante herramientas adicionales | Con bookdown | Sí |
| Sitios web | Mediante herramientas adicionales | Con extensiones | Sí |
| Dashboards | Mediante herramientas adicionales | Con flexdashboard | Sí |

**Nota:** las tres herramientas pueden ampliarse mediante otras herramientas y extensiones. La tabla muestra sus posibilidades habituales y no todas las integraciones existentes.

## ¿Cuál es la diferencia fundamental?

Podemos resumirlo de esta manera:

**Markdown:** permite escribir y estructurar documentos.

**R Markdown:** permite integrar programación y resultados dentro de documentos.

**Quarto:** permite ampliar la publicación reproducible a diferentes lenguajes y productos digitales.

---

# 6. Comparación de la sintaxis

Una de las ventajas de Quarto es que conserva gran parte de la sintaxis que ya conocemos.

Sin embargo, existen algunas diferencias importantes respecto a R Markdown.

## 6.1. Encabezado YAML

En Markdown tradicional podemos utilizar encabezados y texto, pero no necesitamos un encabezado YAML para generar un documento.

En R Markdown:

```yaml
---
title: "Análisis de datos"
author: "Estudiante"
output: html_document
---
```

En Quarto:

```yaml
---
title: "Análisis de datos"
author: "Estudiante"
format: html
---
```

Observemos que R Markdown utiliza `output`, mientras que Quarto utiliza `format`.

## 6.2. Chunks de código

Esta es una de las diferencias que más notarán quienes ya trabajaron con R Markdown.

En R Markdown, las opciones se escriben directamente en la primera línea del chunk:

````markdown
```{r, echo=FALSE, warning=FALSE}
summary(iris)
```
````

En Quarto, las opciones se escriben preferentemente como comentarios especiales dentro del chunk:

````markdown
```{r}
#| echo: false
#| warning: false

summary(iris)
```
````

Podemos comparar algunas opciones:

| R Markdown | Quarto |
|---|---|
| `echo=FALSE` | `#\| echo: false` |
| `warning=FALSE` | `#\| warning: false` |
| `message=FALSE` | `#\| message: false` |
| `fig.width=8` | `#\| fig-width: 8` |
| `fig.cap="Gráfica"` | `#\| fig-cap: "Gráfica"` |

La nueva sintaxis permite separar las opciones del código y facilita su lectura.

## 6.3. Código en línea

También podemos insertar resultados directamente dentro de un párrafo.

En R Markdown:

```markdown
La media es `r mean(iris$Sepal.Length)`.
```

En Quarto:

```markdown
La media es `{r} mean(iris$Sepal.Length)`.
```

En ambos casos, el resultado se calcula automáticamente cuando se genera el documento.

---

# 7. ¿Cómo se ejecutan los documentos?

En R Markdown estamos acostumbrados a utilizar el botón **Knit** de RStudio.

En Quarto utilizamos el botón **Render**.

Ambos realizan una función semejante: procesar el documento y generar el producto final.

| R Markdown | Quarto |
|---|---|
| Archivo `.Rmd` | Archivo `.qmd` |
| Botón Knit | Botón Render |
| `rmarkdown::render()` | `quarto::quarto_render()` |

También podemos generar documentos Quarto desde la terminal:

```bash
quarto render mi_documento.qmd
```

Para especificar el formato de salida:

```bash
quarto render mi_documento.qmd --to html
```

O:

```bash
quarto render mi_documento.qmd --to pdf
```

Una característica interesante es que podemos definir varios formatos de salida en el mismo encabezado YAML.

Por ejemplo:

```yaml
---
title: "Análisis de datos"
format:
  html:
    toc: true
  pdf:
    toc: true
---
```

Así podemos generar diferentes versiones de un mismo documento sin duplicar su contenido.

---

# 8. Un ejemplo práctico: de un documento a una publicación

Imaginemos que queremos presentar un análisis de la base de datos `iris`.

Podríamos utilizar un documento `.qmd` con la siguiente estructura:

````markdown
---
title: "Exploración del conjunto de datos Iris"
author: "Curso de Introducción a R"
date: today
format:
  html:
    toc: true
    code-fold: true
---

# Introducción

El conjunto de datos iris contiene información
sobre diferentes características de flores
pertenecientes a tres especies.

# Exploración de los datos

```{r}
head(iris)
```

# Estadísticas descriptivas

```{r}
summary(iris)
```

# Visualización

```{r}
library(ggplot2)

ggplot(iris, aes(
  x = Sepal.Length,
  y = Sepal.Width,
  color = Species
)) +
  geom_point(size = 3) +
  theme_minimal() +
  labs(
    title = "Características de las flores Iris",
    x = "Longitud del sépalo",
    y = "Ancho del sépalo",
    color = "Especie"
  )
```

# Conclusiones

El análisis exploratorio permite observar
las diferencias entre las especies
a partir de las características de sus flores.
````

Al ejecutar Render, Quarto genera un documento HTML con:

- Título y autor.
- Índice de contenidos.
- Secciones organizadas.
- Resultados estadísticos.
- Visualizaciones.
- Código que puede mostrarse u ocultarse.

Todo se genera automáticamente a partir del archivo fuente.

---

# 9. ¿Debemos abandonar R Markdown?

No.

R Markdown continúa siendo una herramienta útil y sus documentos siguen funcionando.

Quarto no implica que tengamos que abandonar el trabajo realizado anteriormente.

De hecho, muchos documentos `.Rmd` pueden procesarse directamente con Quarto, aunque algunas características específicas de R Markdown pueden requerir modificaciones.

Entonces, ¿cuándo conviene utilizar cada uno?

| Situación | Herramienta |
|---|---|
| Documentar un repositorio en GitHub | Markdown |
| Escribir apuntes o instrucciones | Markdown |
| Crear un reporte estadístico tradicional | R Markdown o Quarto |
| Mantener un proyecto existente en R Markdown | R Markdown |
| Iniciar un proyecto nuevo de publicación | Quarto |
| Integrar diferentes lenguajes de programación | Quarto |
| Crear un libro digital | Quarto |
| Publicar un sitio web académico | Quarto |
| Construir dashboards | Quarto |

La elección depende de las necesidades del proyecto.

---

# 10. De un repositorio Markdown a un libro digital con Quarto

Una de las aplicaciones más interesantes de Quarto es la posibilidad de organizar múltiples documentos en una sola publicación.

Imaginemos que tenemos un curso de R con diferentes módulos.

Actualmente podemos organizarlo mediante archivos Markdown independientes:

```text
Curso-R/
│
├── README.md
├── modulo-01.md
├── modulo-02.md
├── modulo-03.md
├── modulo-04.md
├── modulo-05.md
└── modulo-06.md
```

Cada archivo contiene un tema del curso.

Esto funciona perfectamente para documentar y compartir materiales en GitHub.

Sin embargo, cuando los estudiantes descargan el repositorio, tienen que consultar cada archivo de manera independiente.

Con Quarto podemos transformar esta estructura en un libro digital:

```text
Curso-R/
│
├── _quarto.yml
├── index.qmd
│
├── modulos/
│   ├── 01-introduccion.qmd
│   ├── 02-operaciones.qmd
│   ├── 03-objetos.qmd
│   ├── 04-control.qmd
│   ├── 05-datos.qmd
│   └── 06-estadistica.qmd
│
└── referencias.qmd
```

El archivo `_quarto.yml` permite configurar la estructura general del proyecto.

Por ejemplo:

```yaml
project:
  type: book

book:
  title: "Introducción a R"
  author: "Curso de R"
  chapters:
    - index.qmd
    - modulos/01-introduccion.qmd
    - modulos/02-operaciones.qmd
    - modulos/03-objetos.qmd
    - modulos/04-control.qmd
    - modulos/05-datos.qmd
    - modulos/06-estadistica.qmd

format:
  html:
    theme: cosmo
    toc: true
```

Al ejecutar Quarto, todos los documentos se integran en un libro digital con:

- Portada.
- Índice de contenidos.
- Navegación entre capítulos.
- Búsqueda.
- Formato uniforme.
- Resultados y visualizaciones.

De esta manera, podemos compartir una sola publicación HTML en lugar de pedir a los estudiantes que conviertan individualmente cada archivo.

**Esta es una de las grandes ventajas de Quarto: pasar de documentos independientes a proyectos completos de publicación.**

---

# 11. Instalación y primeros pasos con Quarto

Para comenzar a utilizar Quarto necesitamos:

1. R.
2. RStudio.
3. Quarto.

Quarto se instala de manera independiente de R.

Podemos descargarlo desde su página oficial:

https://quarto.org/docs/get-started/

Una vez instalado, podemos crear un documento `.qmd` desde RStudio y utilizar el botón Render para generar nuestro primer reporte.

También podemos consultar la documentación oficial:

https://quarto.org/docs/

---

# 12. Conclusiones

Markdown, R Markdown y Quarto comparten una misma filosofía: utilizar documentos de texto para organizar, comunicar y compartir información.

Sin embargo, cada herramienta amplía las posibilidades de la anterior.

Markdown nos permite escribir documentos estructurados.

R Markdown nos enseñó a integrar programación, resultados y documentación en un mismo archivo.

Quarto retoma esa filosofía y la amplía para crear publicaciones reproducibles en diferentes formatos y utilizando distintos lenguajes de programación.

Por lo tanto, no se trata de aprender tres herramientas completamente independientes, sino de comprender cómo evoluciona una misma idea.

> **Markdown nos permite documentar. R Markdown nos permite documentar y analizar. Quarto nos permite llevar esos análisis a publicaciones completas.**

---

# 13. Recursos para seguir aprendiendo

### Markdown

- [Markdown Guide](https://www.markdownguide.org/)
- [GitHub: Writing on GitHub](https://docs.github.com/en/get-started/writing-on-github)

### R Markdown

- [R Markdown: documentación oficial](https://rmarkdown.rstudio.com/)
- [R Markdown: The Definitive Guide](https://bookdown.org/yihui/rmarkdown/)

### Quarto

- [Quarto: sitio oficial](https://quarto.org/)
- [Documentación de Quarto](https://quarto.org/docs/)
- [Quarto con R](https://quarto.org/docs/computations/r.html)
- [Quarto: galería de proyectos](https://quarto.org/docs/gallery/)
- [Quarto: presentaciones](https://quarto.org/docs/presentations/)
- [Quarto: libros](https://quarto.org/docs/books/)
- [Quarto: dashboards](https://quarto.org/docs/dashboards/)
- [R Markdown y Quarto: preguntas frecuentes](https://quarto.org/docs/faq/rmarkdown.html)
