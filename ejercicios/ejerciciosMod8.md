# Módulo 8. R Markdown. Ejercicios

## Objetivo

Integrar texto, código, resultados estadísticos, tablas y gráficas en un documento que permita comunicar los resultados de un análisis de datos.

## Ejercicio: Análisis de las preocupaciones juveniles y el uso de redes sociales

Utiliza la base de datos `encuesta` para elaborar un reporte mediante R Markdown. El documento deberá integrar texto explicativo, código de R, resultados estadísticos, tablas y gráficas.

Sigue los pasos para construir el documento.

---

## 1. Crear y configurar el documento

Abre RStudio y crea un nuevo documento R Markdown.

En el menú de RStudio selecciona:

`File → New File → R Markdown...`

En la ventana que aparece:

1. Escribe como título: `Análisis de las preocupaciones juveniles y el uso de redes sociales`.
2. En Author escribe tu nombre.
3. Selecciona HTML como formato de salida.
4. Haz clic en OK.

Guarda el documento con el nombre:

`analisis_encuesta.Rmd`

### Configuración del documento

Al inicio del documento, reemplaza el contenido YAML por el siguiente bloque:

```yaml
---
title: "Análisis de las preocupaciones juveniles y el uso de redes sociales"
author: "Escribe aquí tu nombre"
date: "`r Sys.Date()`"
output: html_document
---
```

La expresión `r Sys.Date()` permite mostrar automáticamente la fecha en que se genera el documento.

Inmediatamente después del encabezado YAML, agrega el siguiente chunk para configurar las opciones de ejecución y cargar el paquete `ggplot2`:

````markdown
```{r setup, include=FALSE}
knitr::opts_chunk$set(
  echo = TRUE,
  message = FALSE,
  warning = FALSE
)

library(ggplot2)
```
````

---

## 2. Introducción

Agrega un título de nivel 1 utilizando `#` y el siguiente texto:

````markdown
# Análisis de las preocupaciones juveniles y el uso de redes sociales
````

Agrega un subtítulo de nivel 2 utilizando `##` y el texto `Introducción`:

````markdown
## Introducción
````

Debajo del subtítulo, incorpora el siguiente texto:

````markdown
El uso de redes sociales forma parte de las actividades cotidianas de muchos jóvenes. Estas plataformas también permiten expresar opiniones y compartir preocupaciones relacionadas con distintos problemas sociales.

El objetivo de este ejercicio es explorar las principales preocupaciones de un grupo de jóvenes y describir algunos aspectos de su uso de redes sociales.
````

---

## 3. Descripción de los datos

Agrega un subtítulo de nivel 2 con el nombre `Descripción de los datos`:

````markdown
## Descripción de los datos
````

Incorpora el siguiente párrafo:

````markdown
La base de datos contiene información ficticia de 20 personas jóvenes. Se consideran variables relacionadas con la edad, las preocupaciones sociales, la plataforma utilizada, el tiempo de uso y el número de publicaciones semanales.
````

Crea un chunk de R para construir la base de datos `encuesta`.

La base contiene las siguientes variables:

- `edad`: edad de las personas encuestadas.
- `preocupacion`: principal preocupación social.
- `plataforma`: plataforma de redes sociales utilizada.
- `minutos`: tiempo diario de uso de redes sociales, expresado en minutos.
- `publicaciones`: número de publicaciones semanales.

Agrega el siguiente chunk completo:

````markdown
```{r}
encuesta <- data.frame(
  edad = c(18, 19, 20, 21, 22, 19, 23, 20, 18, 24,
           21, 22, 19, 20, 23, 18, 21, 22, 20, 19),

  preocupacion = c(
    "Economía", "Seguridad", "Educación", "Economía",
    "Medio ambiente", "Seguridad", "Economía", "Educación",
    "Seguridad", "Medio ambiente", "Economía", "Seguridad",
    "Educación", "Economía", "Medio ambiente", "Seguridad",
    "Economía", "Seguridad", "Medio ambiente", "Educación"
  ),

  plataforma = c(
    "Instagram", "TikTok", "Instagram", "TikTok",
    "YouTube", "Instagram", "TikTok", "Instagram",
    "TikTok", "YouTube", "Instagram", "TikTok",
    "Instagram", "YouTube", "TikTok", "Instagram",
    "TikTok", "Instagram", "YouTube", "TikTok"
  ),

  minutos = c(
    120, 180, 90, 240, 150, 200, 300, 100, 210, 160,
    250, 180, 130, 270, 190, 220, 140, 310, 170, 230
  ),

  publicaciones = c(
    3, 5, 2, 6, 4, 5, 8, 2, 6, 3,
    7, 4, 3, 8, 5, 6, 2, 9, 4, 7
  )
)

encuesta
```
````

Muestra las primeras seis observaciones de la base de datos utilizando la función `head()`:

````markdown
```{r}
head(encuesta)
```
````

Obtén un resumen estadístico de las variables utilizando la función `summary()`:

````markdown
```{r}
summary(encuesta)
```
````

---

## 4. Análisis de las principales preocupaciones

Agrega un subtítulo de nivel 2 con el nombre `Análisis de las preocupaciones`:

````markdown
## Análisis de las preocupaciones
````

Calcula la frecuencia de cada categoría de la variable `preocupacion` utilizando la función `table()`.

Guarda el resultado en un objeto llamado `frecuencias` y muestra su contenido:

````markdown
```{r}
frecuencias <- table(encuesta$preocupacion)

frecuencias
```
````

Calcula el porcentaje que representa cada preocupación respecto al total de personas encuestadas.

Utiliza `prop.table()` para obtener las proporciones y multiplica el resultado por 100:

````markdown
```{r}
porcentajes <- prop.table(frecuencias) * 100

porcentajes
```
````

Construye una tabla que reúna las frecuencias y los porcentajes de cada preocupación.

Para ello, crea un objeto llamado `tabla_preocupaciones` utilizando `data.frame()`. Finalmente, utiliza `knitr::kable()` para presentar la tabla en el documento:

````markdown
```{r}
tabla_preocupaciones <- data.frame(
  preocupacion = names(frecuencias),
  frecuencia = as.vector(frecuencias),
  porcentaje = round(as.vector(porcentajes), 2)
)

knitr::kable(
  tabla_preocupaciones,
  caption = "Frecuencia de las principales preocupaciones"
)
```
````

Elabora una gráfica de barras que permita comparar la frecuencia de las principales preocupaciones.

Utiliza `ggplot()` y `geom_bar()`. La gráfica deberá incluir un título descriptivo, etiquetas para ambos ejes y un tema visual minimalista:

````markdown
```{r}
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Principales preocupaciones juveniles",
    x = "Preocupación",
    y = "Frecuencia"
  ) +
  theme_minimal()
```
````

Agrega un párrafo que interprete los resultados de la tabla y la gráfica:

````markdown
La economía y la seguridad son las preocupaciones con mayor frecuencia, cada una representa el 30% de las respuestas. La educación y el medio ambiente representan el 20% cada una.

En este ejercicio, los resultados muestran que los temas económicos y de seguridad tienen mayor presencia entre las personas encuestadas.
````

---

## 5. Análisis del uso de redes sociales

Agrega un subtítulo de nivel 2 con el nombre `Análisis del uso de redes sociales`:

````markdown
## Análisis del uso de redes sociales
````

Calcula el promedio de minutos diarios que las personas encuestadas utilizan las redes sociales.

Utiliza la función `mean()` y guarda el resultado en un objeto llamado `promedio_minutos`:

````markdown
```{r}
promedio_minutos <- mean(encuesta$minutos)

promedio_minutos
```
````

Elabora un histograma para visualizar la distribución del tiempo diario de uso de redes sociales.

Utiliza `geom_histogram()` con 10 intervalos. Incluye un título y etiquetas para ambos ejes:

````markdown
```{r}
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(
    bins = 10,
    fill = "darkseagreen",
    color = "white"
  ) +
  labs(
    title = "Tiempo diario de uso de redes sociales",
    x = "Minutos",
    y = "Frecuencia"
  ) +
  theme_minimal()
```
````

Redacta un párrafo que comunique el promedio obtenido.

Utiliza código R en línea para insertar automáticamente el resultado de `promedio_minutos`, redondeado a un decimal:

````markdown
El tiempo promedio de uso de redes sociales es de `r round(promedio_minutos, 1)` minutos diarios.

Esto equivale aproximadamente a tres horas y doce minutos de uso al día. Sin embargo, existen diferencias importantes entre las personas encuestadas.
````

---

## 6. Exploración de la relación entre variables

Agrega un subtítulo de nivel 2 con el nombre `Exploración de la relación entre variables`:

````markdown
## Exploración de la relación entre variables
````

Elabora una gráfica de dispersión para explorar la relación entre el tiempo diario de uso de redes sociales y el número de publicaciones semanales.

Utiliza:

- `minutos` en el eje horizontal.
- `publicaciones` en el eje vertical.
- `geom_point()` para representar las observaciones.
- `geom_smooth()` para agregar una línea de tendencia mediante un modelo lineal.

Agrega el siguiente chunk:

````markdown
```{r}
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "steelblue", size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Tiempo de uso y número de publicaciones",
    x = "Minutos diarios",
    y = "Publicaciones semanales"
  ) +
  theme_minimal()
```
````

Agrega un párrafo que describa el comportamiento observado en la gráfica.

Recuerda que una asociación entre variables no necesariamente implica una relación de causalidad:

````markdown
La gráfica muestra una tendencia positiva entre el tiempo de uso de redes sociales y el número de publicaciones semanales.

En este conjunto de datos ficticio, las personas que registran más minutos de uso también tienden a realizar más publicaciones.

Este resultado describe una asociación y no permite establecer una relación de causalidad.
````

---

## 7. Conclusiones

Agrega un subtítulo de nivel 2 con el nombre `Conclusiones`:

````markdown
## Conclusiones
````

Redacta un apartado de conclusiones que recupere los principales resultados del análisis.

Incluye las preocupaciones más frecuentes, el promedio de uso de redes sociales y la relación observada entre las variables:

````markdown
El análisis permitió identificar las principales preocupaciones de las personas jóvenes incluidas en la encuesta ficticia.

La economía y la seguridad fueron las categorías con mayor frecuencia, cada una representó el 30% de las respuestas. Por otra parte, el tiempo promedio de uso de redes sociales fue de 192 minutos diarios.

También se observó una tendencia positiva entre el tiempo de uso y el número de publicaciones semanales.

Estos resultados muestran cómo las herramientas de R permiten explorar información, construir tablas y generar visualizaciones para comunicar hallazgos.

Es importante recordar que los datos utilizados son ficticios y que las conclusiones no pueden generalizarse a la población juvenil.
````

---

## 8. Generar el reporte

Una vez que hayas terminado de integrar todas las secciones, genera el reporte en formato HTML.

En RStudio, haz clic en el botón **Knit**, ubicado en la parte superior del editor del documento R Markdown.

Al ejecutar Knit, RStudio procesará el documento y generará un archivo llamado:

`analisis_encuesta.html`

Este archivo contendrá los textos, resultados estadísticos, tablas y gráficas que integraste en el documento.

Si aparece un error, revisa que:

- Los nombres de los objetos estén escritos correctamente.
- Los chunks tengan sus delimitadores de apertura y cierre.
- Los objetos se creen antes de utilizarlos.
- El paquete `ggplot2` esté instalado y disponible.

Si necesitas instalar `ggplot2`, ejecuta una sola vez en la consola de R:

```r
install.packages("ggplot2")
```

---

## 9. Entrega

1. `analisis_encuesta.Rmd`: documento fuente con las instrucciones, textos y código.
2. `analisis_encuesta.html`: reporte generado mediante Knit.


