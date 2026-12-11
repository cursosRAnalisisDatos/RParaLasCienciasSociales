

# PARTE II. EJERCICIOS RESUELTOS

Cada ejercicio incluye su solución inmediatamente después. El código está escrito con la sintaxis completa de los chunks de RMarkdown para que pueda copiarse directamente al archivo `.Rmd`.

## Ejercicio 1. Crear el primer documento RMarkdown

**Objetivo:** reconocer la estructura de un documento RMarkdown.

Crear un documento nuevo en RStudio con el nombre `mi_primer_documento.Rmd`.

El documento deberá incluir un encabezado YAML y las siguientes secciones:

- Introducción.
- Objetivo.
- Desarrollo.
- Resultados.
- Conclusiones.

### Solución

El archivo debe comenzar con el siguiente encabezado. Se coloca al inicio del documento, fuera de cualquier chunk.

```` 
---
title: "Mi primer documento reproducible"
author: "Nombre del estudiante"
date: "`r Sys.Date()`"
output: html_document
---
````

A continuación, incorporar el contenido:

# Introducción

El análisis de datos permite identificar patrones y características de los fenómenos sociales.

## Objetivo

Conocer las posibilidades de RMarkdown para elaborar documentos que integren texto, código y resultados.

## Desarrollo

En este documento se realizarán operaciones básicas utilizando R.

## Resultados

Los resultados se presentarán mediante código de R.

## Conclusiones

RMarkdown permite documentar y comunicar los resultados de un análisis.

**Comprobación:** guardar el archivo y presionar el botón **Knit**. Se deberá generar un documento HTML con los encabezados y textos organizados.

---

## Ejercicio 2. Incorporar código de R

**Objetivo:** integrar código de R, obtener resultados y utilizar código en línea.

Crear un vector con ocho calificaciones. Calcular el promedio, el valor máximo y el valor mínimo. Finalmente, incorporar el promedio dentro de un párrafo.

### Solución

**a) Crear un vector de datos**

Copiar el siguiente chunk:

```` 
```{r}
calificaciones <- c(8, 9, 7, 10, 8, 9, 6, 10)

calificaciones
```
````

**b) Calcular el promedio**

```` 
```{r}
promedio <- mean(calificaciones)

promedio
```
````

**c) Obtener el valor máximo y mínimo**

```` 
```{r}
max(calificaciones)

min(calificaciones)
```
````

**d) Redondear el promedio**

```` 
```{r}
round(promedio, 2)
```
````

**e) Incorporar el resultado en el texto**

Escribir directamente en el documento:

El promedio de las calificaciones obtenidas fue de `r round(promedio, 2)`.

El código en línea permite insertar resultados de R dentro de un párrafo sin necesidad de crear un chunk independiente.

**f) Experimentar con las opciones de los chunks**

Mostrar el código y el resultado:

```` 
```{r}
sum(calificaciones)
```
````

Mostrar solamente el resultado:

```` 
```{r, echo=FALSE}
sum(calificaciones)
```
````

Mostrar el código sin ejecutarlo:

```` 
```{r, eval=FALSE}
sum(calificaciones)
```
````

Ejecutar instrucciones sin mostrar código ni resultados:

```` 
```{r, include=FALSE}
total_calificaciones <- sum(calificaciones)
```
````

**Comprobación:** generar el documento con Knit y observar las diferencias en la presentación de cada chunk.

---

## Ejercicio 3. Trabajar con una base de datos

**Objetivo:** crear una base de datos, explorar su estructura y calcular estadísticas descriptivas.

Se utilizará una base ficticia de 20 personas jóvenes. Las variables registran su edad, principal preocupación, plataforma utilizada, minutos diarios de uso y número de publicaciones semanales.

### Solución

**a) Crear la base de datos**

Copiar el siguiente chunk completo:

```` 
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

**b) Mostrar las primeras observaciones**

```` 
```{r}
head(encuesta)
```
````

Resultado esperado: una tabla con las primeras seis observaciones y las cinco variables de la base.

**c) Revisar la estructura de la base**

```` 
```{r}
str(encuesta)
```
````

**d) Obtener un resumen estadístico**

```` 
```{r}
summary(encuesta)
```
````

Resultados principales:

| Variable | Mínimo | Mediana | Media | Máximo |
|---|---:|---:|---:|---:|
| edad | 18 | 20 | 20.4 | 24 |
| minutos | 90 | 190 | 187.5 | 310 |
| publicaciones | 2 | 5 | 4.9 | 9 |

**e) Calcular la edad promedio**

```` 
```{r}
promedio_edad <- mean(encuesta$edad)

promedio_edad
```
````

**f) Calcular el tiempo promedio de uso de redes sociales**

```` 
```{r}
promedio_minutos <- mean(encuesta$minutos)

promedio_minutos
```
````

**Interpretación de ejemplo:**

La edad promedio de las personas encuestadas es de 20.4 años. El tiempo promedio de uso de redes sociales es de 187.5 minutos diarios, equivalente a poco más de tres horas.

Estos resultados corresponden únicamente a los datos ficticios utilizados en el ejercicio.

---

## Ejercicio 4. Presentar resultados mediante tablas y gráficas

**Objetivo:** construir tablas de frecuencias y elaborar visualizaciones para comunicar los resultados de un análisis.

Utilizar la base `encuesta` creada en el ejercicio anterior.

### Solución

**a) Obtener la frecuencia de las preocupaciones**

```` 
```{r}
frecuencias <- table(encuesta$preocupacion)

frecuencias
```
````

**b) Calcular los porcentajes**

```` 
```{r}
porcentajes <- prop.table(frecuencias) * 100

round(porcentajes, 2)
```
````

**c) Construir una tabla de frecuencias y porcentajes**

```` 
```{r}
tabla_preocupaciones <- data.frame(
  preocupacion = names(frecuencias),
  frecuencia = as.vector(frecuencias),
  porcentaje = round(as.vector(porcentajes), 2)
)

tabla_preocupaciones
```
````

**d) Presentar la tabla en el documento**

```` 
```{r}
knitr::kable(
  tabla_preocupaciones,
  caption = "Principales preocupaciones de las personas encuestadas"
)
```
````

Resultado esperado:

| Preocupación | Frecuencia | Porcentaje |
|---|---:|---:|
| Economía | 6 | 30 |
| Educación | 4 | 20 |
| Medio ambiente | 4 | 20 |
| Seguridad | 6 | 30 |

**Interpretación de ejemplo:**

En esta encuesta ficticia, la economía y la seguridad son las principales preocupaciones, con 30% de las respuestas cada una. La educación y el medio ambiente representan 20% respectivamente.

**e) Elaborar una gráfica de barras**

Primero, cargar la biblioteca:

```` 
```{r}
library(ggplot2)
```
````

Después, generar la gráfica:

```` 
```{r}
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Principales preocupaciones",
    x = "Preocupación",
    y = "Número de personas"
  ) +
  theme_minimal()
```
````

Resultado esperado: una gráfica de barras en la que Economía y Seguridad tienen una frecuencia de 6, mientras que Educación y Medio ambiente tienen una frecuencia de 4.

**Interpretación de ejemplo:**

La gráfica permite observar que las preocupaciones relacionadas con la economía y la seguridad tienen mayor frecuencia dentro de este grupo ficticio.

**f) Elaborar un histograma del tiempo de uso**

```` 
```{r}
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(
    bins = 10,
    fill = "darkseagreen",
    color = "white"
  ) +
  labs(
    title = "Distribución del tiempo de uso de redes sociales",
    x = "Minutos de uso",
    y = "Frecuencia"
  ) +
  theme_minimal()
```
````

Resultado esperado: un histograma que muestra la distribución de los minutos diarios de uso de redes sociales.

**Interpretación de ejemplo:**

Los tiempos de uso se distribuyen en un intervalo de 90 a 310 minutos diarios. El promedio es de 187.5 minutos, aunque existen diferencias entre las personas encuestadas.

**g) Elaborar una gráfica de dispersión**

```` 
```{r}
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "steelblue", size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Tiempo de uso y número de publicaciones",
    x = "Minutos de uso de redes sociales",
    y = "Número de publicaciones"
  ) +
  theme_minimal()
```
````

Resultado esperado: una gráfica con los minutos de uso en el eje horizontal y el número de publicaciones en el eje vertical, además de una línea de tendencia.

**Interpretación de ejemplo:**

En los datos ficticios se observa una tendencia positiva: las personas que utilizan las redes sociales durante más tiempo tienden a registrar un mayor número de publicaciones.

Esta observación no demuestra que utilizar más tiempo las redes sociales provoque un aumento en las publicaciones. Se trata únicamente de una asociación observada en los datos.

**h) Modificar las dimensiones de una gráfica**

```` 
```{r, fig.width=7, fig.height=5, fig.align="center"}
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Principales preocupaciones",
    x = "Preocupación",
    y = "Frecuencia"
  ) +
  theme_minimal()
```
````

Resultado esperado: la misma gráfica de barras, presentada con un ancho de 7 pulgadas, un alto de 5 pulgadas y alineación centrada.

---

## Ejercicio 5. Actividad integradora: elaborar un reporte reproducible

**Objetivo:** integrar texto, código, estadísticas, tablas y gráficas en un documento que comunique los resultados de un análisis.

Elaborar un reporte utilizando la base `encuesta`. El documento deberá incluir introducción, descripción de los datos, análisis de las preocupaciones, análisis del uso de redes sociales y conclusiones.

### Solución

A continuación se presenta un ejemplo de cómo podría quedar el reporte final. Los fragmentos de texto se incorporan directamente al documento y todos los procedimientos de R se ejecutan mediante chunks completos.

**1. Introducción**

Incorporar el siguiente texto:

# Análisis de las preocupaciones juveniles y el uso de redes sociales

## Introducción

El uso de redes sociales forma parte de las actividades cotidianas de muchos jóvenes. Estas plataformas también permiten expresar opiniones y compartir preocupaciones relacionadas con distintos problemas sociales.

El objetivo de este ejercicio es explorar las principales preocupaciones de un grupo de jóvenes y describir algunos aspectos de su uso de redes sociales.

**2. Descripción de los datos**

Incorporar la definición completa de `encuesta` del ejercicio 3.

Después, agregar el texto:

## Descripción de los datos

La base de datos contiene información ficticia de 20 personas jóvenes. Se consideran variables relacionadas con la edad, las preocupaciones sociales, la plataforma utilizada, el tiempo de uso y el número de publicaciones semanales.

Mostrar las primeras observaciones:

```` 
```{r}
head(encuesta)
```
````

Obtener un resumen:

```` 
```{r}
summary(encuesta)
```
````

**3. Análisis de las preocupaciones**

Calcular las frecuencias:

```` 
```{r}
frecuencias <- table(encuesta$preocupacion)

frecuencias
```
````

Construir la tabla:

```` 
```{r}
porcentajes <- prop.table(frecuencias) * 100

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

Generar la gráfica:

```` 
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

Interpretación de ejemplo:

La economía y la seguridad son las preocupaciones con mayor frecuencia, cada una representa el 30% de las respuestas. La educación y el medio ambiente representan el 20% cada una.

En este ejercicio, los resultados muestran que los temas económicos y de seguridad tienen mayor presencia entre las personas encuestadas.

**4. Análisis del uso de redes sociales**

Calcular el promedio de minutos:

```` 
```{r}
promedio_minutos <- mean(encuesta$minutos)

promedio_minutos
```
````

Generar el histograma:

```` 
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

Interpretación de ejemplo:

El tiempo promedio de uso de redes sociales es de `r round(promedio_minutos, 1)` minutos diarios.

Esto equivale aproximadamente a tres horas de uso al día. Sin embargo, existen diferencias importantes entre las personas encuestadas.

**5. Exploración de la relación entre variables**

Generar la gráfica de dispersión:

```` 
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

Interpretación de ejemplo:

La gráfica muestra una tendencia positiva entre el tiempo de uso de redes sociales y el número de publicaciones semanales.

En este conjunto de datos ficticio, las personas que registran más minutos de uso también tienden a realizar más publicaciones.

Este resultado describe una asociación y no permite establecer una relación de causalidad.

**6. Conclusiones**

Incorporar el siguiente texto:

## Conclusiones

El análisis permitió identificar las principales preocupaciones de las personas jóvenes incluidas en la encuesta ficticia.

La economía y la seguridad fueron las categorías con mayor frecuencia. Por otra parte, el tiempo promedio de uso de redes sociales fue de aproximadamente 188 minutos diarios.

También se observó una tendencia positiva entre el tiempo de uso y el número de publicaciones semanales.

Estos resultados muestran cómo las herramientas de R permiten explorar información, construir tablas y generar visualizaciones para comunicar hallazgos.

Es importante recordar que los datos utilizados son ficticios y que las conclusiones no pueden generalizarse a la población juvenil.

### Producto final

El reporte deberá guardarse en dos formatos:

1. `analisis_encuesta.Rmd`: archivo fuente que contiene el texto y el código.
2. `analisis_encuesta.html`: documento generado mediante Knit.

### Comprobación final

Antes de entregar, verificar que:

- El documento se genera sin errores.
- Todos los chunks se ejecutan correctamente.
- No existen objetos utilizados antes de ser creados.
- Las tablas y gráficas aparecen en el documento.
- Las interpretaciones corresponden a los resultados obtenidos.
- El documento incluye introducción y conclusiones.
