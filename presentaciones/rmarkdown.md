# Módulo 8. RMarkdown: documentación y comunicación de análisis de datos

**Duración:** 3 horas.

## Objetivo general

Aprender a utilizar RMarkdown para elaborar documentos reproducibles que integren texto, código, resultados, tablas y gráficas, permitiendo documentar y comunicar análisis realizados en R.

## Aprendizajes esperados

Al finalizar el módulo, el estudiante podrá:

1. Reconocer la importancia de la programación reproducible.
2. Crear y estructurar documentos RMarkdown.
3. Integrar texto y código de R en un mismo documento.
4. Controlar la ejecución y visualización de los bloques de código.
5. Incorporar tablas, resultados y gráficas.
6. Generar documentos HTML con los resultados de un análisis.

---

# 8.1. Introducción a la programación reproducible

## ¿Qué es la programación reproducible?

Cuando realizamos un análisis de datos, generalmente ejecutamos diferentes instrucciones para importar, transformar, explorar y visualizar información.

Sin embargo, los resultados de un análisis no deberían depender únicamente de las instrucciones que ejecutamos en nuestra consola. Es importante conservar tanto el código como las explicaciones y los resultados obtenidos.

La programación reproducible busca que un análisis pueda ejecutarse nuevamente y producir los resultados correspondientes a partir de los datos y las instrucciones utilizadas.

Por ejemplo, en el módulo anterior trabajamos con una encuesta ficticia sobre las preocupaciones de los jóvenes y su uso de redes sociales.

Durante ese ejercicio construimos diferentes gráficas para responder preguntas como:

- ¿Cuáles son las principales preocupaciones de las personas encuestadas?
- ¿Qué plataformas utilizan con mayor frecuencia?
- ¿Cuánto tiempo dedican a las redes sociales?
- ¿Existe alguna relación entre el tiempo que pasan en redes sociales y el número de publicaciones?

Hasta ahora hemos trabajado principalmente con instrucciones de R y visualizaciones. En este módulo aprenderemos a integrar todo ese trabajo en un documento que explique qué hicimos, cómo lo hicimos y qué resultados obtuvimos.

## ¿Qué es RMarkdown?

RMarkdown es un formato que permite combinar diferentes elementos en un mismo documento:

- Texto explicativo.
- Código de R.
- Resultados de la ejecución del código.
- Tablas.
- Gráficas.
- Imágenes.

El documento resultante puede convertirse en diferentes formatos, como HTML, PDF y Word.

## Diferencias entre un script de R y un documento RMarkdown

| Script de R (`.R`) | RMarkdown (`.Rmd`) |
|---|---|
| Contiene instrucciones de R. | Combina texto y código. |
| Se ejecuta como un programa. | Se ejecuta para generar un documento. |
| Los resultados se consultan en consola o paneles. | Los resultados pueden integrarse en el documento. |
| Está orientado principalmente a escribir y ejecutar código. | Está orientado a documentar y comunicar análisis. |

**Idea principal:** un script permite ejecutar instrucciones; un documento RMarkdown permite explicar y presentar el proceso completo de un análisis.

---

# 8.2. Estructura de un documento RMarkdown

## 8.2.1. Creación de un archivo RMarkdown

Para trabajar con RMarkdown utilizaremos RStudio.

Primero debemos instalar el paquete `rmarkdown`:

```r
install.packages("rmarkdown")
```

También cargaremos la biblioteca:

```r
library(rmarkdown)
```

Para crear un documento nuevo:

1. Abrir RStudio.
2. Seleccionar `File`.
3. Elegir `New File`.
4. Seleccionar `R Markdown`.
5. Escribir el título y el nombre del autor.
6. Seleccionar HTML como formato de salida.
7. Presionar `OK`.

RStudio generará un documento de ejemplo con algunas instrucciones y bloques de código.

Guardaremos nuestro archivo con el nombre:

`analisis_encuesta.Rmd`

### ¿Qué contiene un archivo `.Rmd`?

Un documento RMarkdown combina tres elementos principales:

1. Encabezado YAML: contiene información y configuración del documento.
2. Texto Markdown: permite escribir y organizar el contenido.
3. Bloques de código: permiten ejecutar instrucciones de R e incorporar sus resultados.

## 8.2.2. Encabezado YAML

Al inicio del documento encontraremos una sección delimitada por tres guiones (`---`).

Esta sección se conoce como encabezado YAML y permite configurar las características generales del documento.

Ejemplo:

```yaml
---
title: "Análisis de una encuesta sobre jóvenes y redes sociales"
author: "Nombre del estudiante"
date: "Diciembre de 2026"
output: html_document
---
```

Explicación:

| Elemento | Descripción |
|---|---|
| `title` | Título del documento. |
| `author` | Nombre del autor. |
| `date` | Fecha de elaboración. |
| `output` | Formato del documento que se generará. |

En este ejemplo utilizamos `html_document`, que indica que el resultado será un documento HTML.

**Importante:** el encabezado YAML debe colocarse al principio del archivo y respetar su sintaxis. Los espacios y las comillas deben escribirse correctamente.

## 8.2.3. Introducción al lenguaje Markdown

Markdown es un lenguaje de marcado ligero que permite dar formato al texto utilizando caracteres especiales.

No necesitamos utilizar botones de formato ni escribir código HTML para organizar nuestro documento.

### Títulos y subtítulos

Se utiliza el símbolo `#` para definir encabezados.

```markdown
# Título principal

## Segundo nivel

### Tercer nivel
```

Cuantos más símbolos `#` utilizamos, menor es el nivel del encabezado.

### Texto en negritas y cursivas

```markdown
**Este texto está en negritas.**

*Este texto está en cursivas.*
```

### Listas

Lista sin numeración:

```markdown
- Economía
- Seguridad
- Educación
- Medio ambiente
```

Lista numerada:

```markdown
1. Preparación de los datos.
2. Análisis exploratorio.
3. Visualización.
4. Interpretación.
```

### Enlaces

```markdown
[INEGI](https://www.inegi.org.mx/)
```

### Tablas

También podemos construir tablas utilizando barras verticales y guiones:

```markdown
| Variable | Descripción |
|---|---|
| edad | Edad de la persona |
| preocupacion | Principal preocupación |
| plataforma | Plataforma utilizada |
| minutos | Tiempo diario en redes |
| publicaciones | Número de publicaciones |
```

### Ejercicio 1. Construyendo la estructura del documento

Crea un archivo RMarkdown con los siguientes elementos:

- Título: Análisis de una encuesta sobre jóvenes y redes sociales.
- Autor: tu nombre.
- Fecha: fecha actual.
- Un apartado de introducción.
- Un apartado llamado Descripción de los datos.
- Una lista con las variables de la encuesta.

No es necesario incluir todavía código de R.

---

# 8.3. Integración de código de R

Una de las principales ventajas de RMarkdown es que podemos ejecutar instrucciones de R directamente dentro del documento.

Para ello utilizamos bloques de código, conocidos como *code chunks*.

## 8.3.1. ¿Qué es un chunk?

Un chunk es un espacio delimitado en el que podemos escribir y ejecutar instrucciones de R.

Su estructura es la siguiente:

````markdown
```{r}
# Instrucciones de R

x <- 10
y <- 20

x + y
```
````

El bloque comienza con tres acentos graves y `{r}`, y termina con otros tres acentos graves.

Todo lo que se encuentre dentro del bloque será interpretado como código de R.

**Ejemplo:**

````markdown
La suma de dos números:

```{r}
x <- 10
y <- 20

resultado <- x + y
resultado
```
````

Al ejecutar el documento, aparecerá el texto y debajo el resultado de la operación.

## 8.3.2. Opciones de configuración de los chunks

Podemos modificar el comportamiento de los bloques de código mediante diferentes parámetros.

| Parámetro | Función |
|---|---|
| `echo=TRUE` | Muestra el código y sus resultados. |
| `echo=FALSE` | Oculta el código, pero muestra los resultados. |
| `eval=FALSE` | No ejecuta el código, pero lo muestra. |
| `include=FALSE` | Ejecuta el código, pero no muestra ni el código ni sus resultados. |
| `message=FALSE` | Oculta los mensajes generados durante la ejecución. |
| `warning=FALSE` | Oculta las advertencias. |

### Ejemplo 1. Mostrar el código y el resultado

````markdown
```{r}
edad <- c(19, 21, 22, 20, 24)

mean(edad)
```
````

En el documento aparecerá la instrucción y el resultado.

### Ejemplo 2. Mostrar únicamente el resultado

````markdown
```{r, echo=FALSE}
edad <- c(19, 21, 22, 20, 24)

mean(edad)
```
````

En este caso, el lector verá el resultado, pero no las instrucciones utilizadas para calcularlo.

### Ejemplo 3. Ejecutar instrucciones sin mostrar resultados

````markdown
```{r, include=FALSE}
library(ggplot2)

encuesta <- data.frame(
  edad = c(19, 21, 22, 20, 24)
)
```
````

Este tipo de bloque es útil para preparar el entorno de trabajo, cargar bibliotecas o definir objetos que utilizaremos posteriormente.

### Ejercicio 2. Probando los chunks

Crea tres bloques de código diferentes:

1. Uno que muestre el código y el resultado.
2. Uno que muestre únicamente el resultado.
3. Uno que ejecute las instrucciones sin mostrar nada en el documento.

Utiliza operaciones matemáticas sencillas para comprobar su funcionamiento.

## 8.3.3. Preparación de los datos de la encuesta

Ahora comenzaremos a trabajar con la base de datos del módulo 7.

Recordemos que utilizamos una encuesta ficticia de 20 personas sobre preocupaciones juveniles y uso de redes sociales.

Para que nuestro documento sea reproducible, necesitamos que los datos estén disponibles cuando se ejecute el archivo RMarkdown.

Esto significa que no debemos depender únicamente de objetos que hayamos creado anteriormente en la consola de R.

Para ello, podemos incluir la construcción de la base dentro de un chunk.

Utilizaremos el mismo código que trabajamos en el módulo anterior:

````markdown
```{r, include=FALSE}
encuesta <- data.frame(
  edad = c(19, 21, 22, 20, 24, 23, 26, 21, 25, 22,
           27, 20, 23, 19, 24, 26, 21, 25, 22, 28),

  preocupacion = c(
    "Economía", "Seguridad", "Medio ambiente", "Educación",
    "Economía", "Seguridad", "Economía", "Medio ambiente",
    "Seguridad", "Educación", "Economía", "Seguridad",
    "Medio ambiente", "Educación", "Seguridad", "Economía",
    "Educación", "Medio ambiente", "Seguridad", "Economía"
  ),

  plataforma = c(
    "Instagram", "TikTok", "TikTok", "Instagram", "YouTube",
    "TikTok", "Instagram", "YouTube", "TikTok", "Instagram",
    "YouTube", "TikTok", "Instagram", "YouTube", "Instagram",
    "TikTok", "Instagram", "YouTube", "TikTok", "Instagram"
  ),

  minutos = c(
    120, 180, 150, 90, 60, 210, 130, 75, 200, 100,
    80, 190, 140, 50, 160, 220, 110, 70, 170, 95
  ),

  publicaciones = c(
    4, 8, 6, 3, 2, 9, 5, 2, 7, 4,
    3, 8, 5, 1, 6, 10, 4, 2, 7, 3
  )
)
```
````

Utilizamos `include=FALSE` porque necesitamos crear el objeto `encuesta`, pero no es necesario mostrar todas las instrucciones de construcción de la base en el reporte final.

### Exploración inicial

Ahora podemos incluir una sección para describir los datos.

Texto del documento:

> La base de datos contiene información de 20 personas encuestadas. Se consideran variables relacionadas con la edad, las principales preocupaciones, las plataformas utilizadas y el tiempo dedicado a las redes sociales.

Agregamos un chunk:

````markdown
```{r}
head(encuesta)
```
````

La función `head()` permite visualizar las primeras seis observaciones.

También podemos utilizar:

````markdown
```{r}
str(encuesta)
```
````

La función `str()` permite conocer la estructura de la base de datos, el número de observaciones y el tipo de cada variable.

Y:

````markdown
```{r}
summary(encuesta)
```
````

La función `summary()` genera un resumen descriptivo de las variables.

**Ejercicio 3. Explorando la encuesta**

Incorpora al documento las funciones `head()`, `str()` y `summary()`.

Agrega un párrafo explicando qué información contiene la base de datos y qué tipos de variables se utilizarán en el análisis.

---

# 8.4. Integración de resultados, tablas y gráficas

Hasta ahora hemos aprendido a combinar texto y código. En esta sección incorporaremos resultados y visualizaciones para construir un reporte más completo.

## 8.4.1. Incorporación de resultados

RMarkdown permite mostrar directamente los resultados de las operaciones realizadas en R.

Por ejemplo, podemos calcular el promedio de edad:

````markdown
```{r}
mean(encuesta$edad)
```
````

O calcular el tiempo promedio dedicado a las redes sociales:

````markdown
```{r}
mean(encuesta$minutos)
```
````

También podemos utilizar funciones para obtener resultados que posteriormente explicaremos en el documento.

**Ejemplo de redacción:**

> El tiempo promedio registrado en la muestra permite obtener una primera aproximación al uso de redes sociales entre las personas encuestadas.

La idea es que el reporte no sea únicamente una colección de resultados numéricos. Cada resultado debe estar acompañado de una explicación.

## 8.4.2. Incorporación de tablas

Podemos presentar los resultados de una manera más organizada utilizando tablas.

Por ejemplo, queremos conocer cuántas personas mencionaron cada preocupación.

Primero calculamos las frecuencias:

````markdown
```{r}
frecuencias <- as.data.frame(
  table(encuesta$preocupacion)
)

names(frecuencias) <- c(
  "Preocupación",
  "Frecuencia"
)

frecuencias
```
````

El resultado será una tabla con las categorías y sus frecuencias.

También podemos calcular porcentajes:

````markdown
```{r}
frecuencias$Porcentaje <-
  frecuencias$Frecuencia /
  sum(frecuencias$Frecuencia) * 100

frecuencias
```
````

De esta manera podemos presentar tanto el número de personas como su proporción respecto al total de la muestra.

**Ejemplo de interpretación:**

> La tabla permite identificar cuáles son las preocupaciones que aparecen con mayor frecuencia en la encuesta. En esta muestra ficticia, Economía y Seguridad presentan las frecuencias más altas.

## 8.4.3. Incorporación de gráficas

Una de las ventajas de RMarkdown es que podemos incorporar directamente las gráficas generadas con `ggplot2`.

Recordemos que en el módulo 7 aprendimos a construir diferentes visualizaciones.

Ahora utilizaremos algunas de ellas dentro de nuestro documento.

### Ejemplo 1. Principales preocupaciones

Texto del documento:

> Para identificar cuáles son las principales preocupaciones de las personas encuestadas, construiremos una gráfica de barras que muestre la frecuencia de cada categoría.

Código:

````markdown
```{r}
library(ggplot2)

ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Principales preocupaciones",
    x = "Tipo de preocupación",
    y = "Número de personas"
  ) +
  theme_minimal()
```
````

La gráfica aparecerá directamente en el documento generado.

### Ejemplo 2. Tiempo dedicado a las redes sociales

Texto del documento:

> Para conocer cómo se distribuye el tiempo dedicado a las redes sociales, utilizaremos un histograma de la variable `minutos`.

Código:

````markdown
```{r}
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(
    bins = 6,
    fill = "skyblue",
    color = "black"
  ) +
  labs(
    title = "Distribución del tiempo en redes sociales",
    x = "Minutos diarios",
    y = "Frecuencia"
  ) +
  theme_minimal()
```
````

### Ejemplo 3. Relación entre tiempo y publicaciones

Texto del documento:

> Finalmente, exploraremos si existe una relación entre el tiempo dedicado a las redes sociales y el número de publicaciones.

Código:

````markdown
```{r}
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Tiempo en redes sociales y publicaciones",
    x = "Minutos diarios",
    y = "Número de publicaciones"
  ) +
  theme_minimal()
```
````

**Interpretación:** podemos observar si existe una tendencia entre ambas variables. Sin embargo, debemos recordar que una asociación entre variables no demuestra una relación de causalidad.

## 8.4.4. Configuración de las gráficas

También podemos controlar las dimensiones de las gráficas mediante opciones de los chunks.

Por ejemplo:

````markdown
```{r, fig.width=7, fig.height=5}
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "steelblue") +
  theme_minimal()
```
````

| Parámetro | Descripción |
|---|---|
| `fig.width` | Ancho de la gráfica. |
| `fig.height` | Alto de la gráfica. |
| `fig.align` | Alineación de la gráfica. |

Ejemplo:

```r
fig.align = "center"
```

Esto permite controlar la presentación de las visualizaciones dentro del documento.

### Ejercicio 4. Construyendo un reporte visual

Incorpora al documento:

1. Una tabla de frecuencias de la variable `preocupacion`.
2. Una gráfica de barras de la variable `plataforma`.
3. Un histograma de la variable `edad`.
4. Un diagrama de caja de `minutos` según `plataforma`.
5. Un párrafo de interpretación para cada visualización.

Utiliza las opciones de configuración para mejorar la presentación de las gráficas.

---

# 8.5. Generación de documentos

Una vez que hemos integrado texto, código, tablas y gráficas, podemos generar nuestro documento final.

Este proceso se conoce como *Knit* o compilación.

## 8.5.1. ¿Qué significa Knit?

Knit es el proceso mediante el cual RMarkdown ejecuta los bloques de código y combina sus resultados con el texto para generar un documento.

Durante este proceso:

1. Se lee el archivo `.Rmd`.
2. Se ejecutan los bloques de código.
3. Se recuperan los resultados obtenidos.
4. Se integran el texto, las tablas y las gráficas.
5. Se genera el documento en el formato seleccionado.

## 8.5.2. Generación de un documento HTML

Para generar nuestro documento:

1. Abrir el archivo `analisis_encuesta.Rmd`.
2. Localizar el botón `Knit` en RStudio.
3. Seleccionar `Knit to HTML`.
4. Esperar a que termine la ejecución.
5. Visualizar el documento generado.

El resultado será un archivo HTML que podremos abrir en cualquier navegador.

**Importante:** RMarkdown ejecuta los bloques de código en un entorno independiente. Por eso, todas las bibliotecas, datos y objetos necesarios deben definirse dentro del documento o cargarse desde archivos externos. No basta con que existan previamente en la consola.

## 8.5.3. Otros formatos de salida

Además de HTML, podemos generar documentos en otros formatos.

| Formato | Características |
|---|---|
| HTML | Documento interactivo que puede visualizarse en un navegador. |
| PDF | Documento de presentación que puede imprimirse. |
| Word | Documento editable en Microsoft Word. |

Para modificar el formato de salida, cambiamos el encabezado YAML.

**HTML:**

```yaml
output: html_document
```

**PDF:**

```yaml
output: pdf_document
```

**Word:**

```yaml
output: word_document
```

La generación de PDF requiere una instalación adicional de LaTeX, por lo que en este curso trabajaremos principalmente con HTML.

---

# 8.6. Actividad integradora: elaboración de un reporte con RMarkdown

Ahora utilizaremos lo aprendido para elaborar un pequeño reporte sobre las preocupaciones juveniles y el uso de redes sociales.

El propósito es integrar texto, código, resultados y visualizaciones en un documento que pueda ejecutarse nuevamente.

## Instrucciones

Utilizando la base de datos `encuesta`, elabora un documento RMarkdown que contenga los siguientes apartados:

### 1. Portada y presentación

Incluye:

- Título del análisis.
- Nombre del estudiante.
- Fecha de elaboración.

### 2. Introducción

Escribe un párrafo que explique:

- ¿Cuál es el tema de la encuesta?
- ¿Qué información contiene?
- ¿Qué se pretende explorar mediante el análisis?

### 3. Descripción de los datos

Incluye:

- Las primeras seis observaciones utilizando `head()`.
- La estructura de la base utilizando `str()`.
- Un resumen estadístico utilizando `summary()`.

Explica brevemente qué tipo de información contiene cada variable.

### 4. Análisis de las preocupaciones

Construye una tabla de frecuencias para la variable `preocupacion`.

Agrega una gráfica de barras que permita visualizar cuáles son las principales preocupaciones.

Escribe una interpretación de los resultados.

### 5. Análisis del uso de redes sociales

Construye:

- Una gráfica de barras para comparar las plataformas.
- Un histograma para visualizar la distribución del tiempo dedicado a las redes sociales.
- Un diagrama de caja para comparar el tiempo de uso según la plataforma.

Escribe una breve interpretación de cada gráfica.

### 6. Relación entre variables

Construye un diagrama de dispersión para explorar la relación entre `minutos` y `publicaciones`.

Agrega una línea de tendencia utilizando `geom_smooth()`.

Explica qué observas y cuáles son las limitaciones de esta comparación.

### 7. Conclusiones

Escribe un apartado final que responda:

- ¿Cuáles son las principales preocupaciones identificadas?
- ¿Qué plataforma aparece con mayor frecuencia?
- ¿Qué patrones se observan en el tiempo dedicado a las redes sociales?
- ¿Qué relación se observa entre el tiempo de uso y las publicaciones?
- ¿Qué limitaciones tiene la encuesta?

Recuerda que se trata de una muestra ficticia de 20 observaciones, por lo que no podemos generalizar los resultados a toda la población juvenil.

## Producto esperado

Un documento `.Rmd` y su correspondiente archivo HTML que contenga:

- Texto explicativo.
- Código de R.
- Tablas de resultados.
- Visualizaciones.
- Interpretación de los resultados.
- Conclusiones.

El documento deberá ejecutarse correctamente mediante el botón `Knit`, sin depender de objetos creados previamente en la consola.

---

# 8.7. Resumen de conceptos y funciones

| Elemento | Descripción |
|---|---|
| `.Rmd` | Extensión de los archivos RMarkdown. |
| YAML | Encabezado de configuración del documento. |
| Markdown | Lenguaje para estructurar y dar formato al texto. |
| Chunk | Bloque que contiene instrucciones de R. |
| `echo` | Controla si se muestra el código. |
| `eval` | Controla si se ejecuta el código. |
| `include` | Controla si se incorpora el contenido del chunk. |
| `message` | Controla la visualización de mensajes. |
| `warning` | Controla la visualización de advertencias. |
| `fig.width` | Define el ancho de las gráficas. |
| `fig.height` | Define el alto de las gráficas. |
| Knit | Ejecuta el documento y genera el archivo de salida. |

## Cierre del módulo

RMarkdown permite integrar en un mismo documento el código, los resultados y las explicaciones de un análisis de datos.

Esto facilita la documentación, revisión y reproducción de los procedimientos realizados.

En el siguiente módulo utilizaremos estos conocimientos para desarrollar un análisis exploratorio completo de una base de datos real, desde la preparación de la información hasta la interpretación y comunicación de los resultados.

---

# Distribución del tiempo

| Sección | Tiempo |
|---|---:|
| 8.1. Introducción a la programación reproducible | 15 min |
| 8.2. Estructura y sintaxis Markdown | 30 min |
| 8.3. Integración de código de R | 40 min |
| 8.4. Integración de resultados y gráficas | 35 min |
| 8.5. Generación de documentos | 20 min |
| 8.6. Actividad integradora | 40 min |
| **Total** | **180 min** |
