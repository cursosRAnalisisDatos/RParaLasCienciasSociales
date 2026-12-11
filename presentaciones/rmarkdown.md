# Módulo 8. Creación de documentos reproducibles con RMarkdown

## Objetivo general

Aprender a crear documentos reproducibles que integren texto, código de R, resultados, tablas y gráficas mediante RMarkdown, para comunicar los resultados de un análisis de datos.

## Aprendizajes esperados

Al finalizar el módulo, el estudiante será capaz de:

- Reconocer la importancia de la programación reproducible.
- Identificar la estructura de un documento RMarkdown.
- Integrar texto, código de R y resultados en un mismo documento.
- Controlar la presentación del código y sus resultados.
- Incorporar tablas y gráficas en un documento.
- Generar documentos en distintos formatos.

# PARTE I. TEORÍA

## 8.1. Introducción a la programación reproducible

### ¿Qué es la programación reproducible?

La programación reproducible consiste en documentar un proceso de análisis de tal manera que otra persona pueda ejecutarlo y obtener los mismos resultados, siempre que disponga de los datos y las condiciones necesarias.

En el análisis de datos es común trabajar con diferentes archivos:

- Un archivo con los datos.
- Un script con las instrucciones de análisis.
- Un documento con los resultados.
- Gráficas y tablas guardadas por separado.

Este procedimiento puede dificultar la actualización del análisis. Por ejemplo, si cambia la base de datos, es necesario volver a ejecutar el código, actualizar las gráficas y modificar manualmente el documento.

RMarkdown permite integrar estos elementos en un solo archivo.

### ¿Qué es RMarkdown?

RMarkdown es una herramienta que permite crear documentos que combinan:

- Texto explicativo.
- Código de R.
- Resultados de la ejecución del código.
- Tablas.
- Gráficas.

A partir de un archivo RMarkdown se pueden generar documentos en diferentes formatos, como HTML, PDF y Word.

### Diferencia entre un script de R y un documento RMarkdown

| Característica | Script de R (`.R`) | Documento RMarkdown (`.Rmd`) |
|---|---|---|
| Código de R | Sí | Sí |
| Texto explicativo | Mediante comentarios | Como texto del documento |
| Resultados | En consola o archivos externos | Integrados en el documento |
| Gráficas | En dispositivos gráficos o archivos | Integradas en el documento |
| Documento final | No directamente | HTML, PDF, Word, entre otros |

Un script está diseñado principalmente para ejecutar instrucciones. Un documento RMarkdown permite explicar el análisis y presentar sus resultados.

### ¿Por qué utilizar RMarkdown?

Algunas de sus ventajas son:

1. **Reproducibilidad:** el código y los resultados permanecen integrados.
2. **Actualización:** al modificar los datos, se puede volver a generar el documento.
3. **Organización:** permite estructurar el análisis mediante secciones.
4. **Comunicación:** facilita explicar los procedimientos y presentar los resultados.
5. **Transparencia:** permite que otras personas revisen cómo se obtuvieron los resultados.

---

## 8.2. Estructura de un documento RMarkdown

Un documento RMarkdown tiene la extensión `.Rmd` y se compone de tres elementos principales:

1. Encabezado YAML.
2. Texto escrito en Markdown.
3. Fragmentos de código o chunks de R.

### 8.2.1. Encabezado YAML

El encabezado YAML contiene información general del documento, como el título, el autor, la fecha y el formato de salida.

Se coloca al inicio del archivo y se delimita con tres guiones:

```yaml
---
title: "Mi primer documento reproducible"
author: "Nombre del estudiante"
date: "`r Sys.Date()`"
output: html_document
---
```

Los elementos principales son:

| Elemento | Descripción |
|---|---|
| `title` | Título del documento |
| `author` | Nombre del autor |
| `date` | Fecha del documento |
| `output` | Formato del documento final |

El formato de salida puede modificarse según las necesidades del análisis.

Para generar HTML:

```yaml
output: html_document
```

Para generar PDF:

```yaml
output: pdf_document
```

Para generar Word:

```yaml
output: word_document
```

**Nota:** para generar documentos PDF se necesita tener instalado un sistema LaTeX. Para este módulo se recomienda comenzar con HTML.

### 8.2.2. Escritura en Markdown

Markdown es un lenguaje de marcado ligero que permite dar formato al texto utilizando símbolos sencillos.

En RMarkdown se utiliza para escribir títulos, subtítulos, listas, tablas y otros elementos del documento.

**Encabezados**

Se utiliza el símbolo `#` para definir niveles de encabezado:

```markdown
# Título principal

## Sección

### Subsección
```

**Negritas y cursivas**

```markdown
Este texto está en **negritas**.

Este texto está en *cursivas*.
```

**Listas**

Lista sin orden:

```markdown
- Economía
- Seguridad
- Educación
- Medio ambiente
```

Lista numerada:

```markdown
1. Importar los datos.
2. Explorar la información.
3. Analizar las variables.
4. Presentar los resultados.
```

**Enlaces**

```markdown
[Consultar INEGI](https://www.inegi.org.mx/)
```

**Tablas**

```markdown
| Variable | Descripción |
|---|---|
| edad | Edad de la persona |
| preocupacion | Principal preocupación |
| plataforma | Red social utilizada |
```

Estos elementos permiten organizar la información y mejorar la presentación del documento.

---

## 8.3. Integración de código de R

Una de las características más importantes de RMarkdown es la posibilidad de incorporar código de R dentro del documento.

### 8.3.1. ¿Qué es un chunk?

Un chunk es un fragmento de código que RMarkdown puede ejecutar durante la generación del documento.

Su estructura es la siguiente:

````markdown
```{r}
# Código de R
x <- 10
y <- 20

x + y
```
````

Los elementos principales son:

- Los tres acentos graves iniciales indican el comienzo del chunk.
- `{r}` indica que el contenido es código de R.
- Las instrucciones se escriben dentro del chunk.
- Los tres acentos graves finales indican que termina el chunk.

Al generar el documento, R ejecuta el código y coloca el resultado en el lugar correspondiente.

**Primer ejemplo:**

````markdown
```{r}
x <- 10
y <- 20

x + y
```
````

Al ejecutar este chunk, el resultado será:

```text
[1] 30
```

### 8.3.2. Opciones de los chunks

Es posible controlar cómo se muestra el código y sus resultados mediante diferentes opciones.

| Opción | Función |
|---|---|
| `echo=TRUE` | Muestra el código y los resultados. |
| `echo=FALSE` | Oculta el código, pero muestra los resultados. |
| `eval=FALSE` | Muestra el código, pero no lo ejecuta. |
| `include=FALSE` | Ejecuta el código, pero no muestra ni el código ni sus resultados. |
| `message=FALSE` | Oculta los mensajes generados durante la ejecución. |
| `warning=FALSE` | Oculta las advertencias. |

**Ejemplo 1. Mostrar el código y el resultado**

````markdown
```{r}
x <- 10
y <- 20

x + y
```
````

**Ejemplo 2. Mostrar el resultado sin mostrar el código**

````markdown
```{r, echo=FALSE}
x <- 10
y <- 20

x + y
```
````

**Ejemplo 3. Mostrar el código sin ejecutarlo**

````markdown
```{r, eval=FALSE}
x <- 10
y <- 20

x + y
```
````

**Ejemplo 4. Ejecutar instrucciones sin mostrar código ni resultados**

````markdown
```{r, include=FALSE}
x <- 10
y <- 20
resultado <- x + y
```
````

En este último caso, las instrucciones se ejecutan y el objeto `resultado` queda disponible para los siguientes chunks, aunque no se muestra en el documento.

### 8.3.3. Uso de objetos y funciones de R

Los objetos creados en un chunk pueden utilizarse en los siguientes fragmentos de código.

Para comprenderlo, utilizaremos un ejemplo que no requiere ninguna base de datos.

**Paso 1. Crear un vector**

````markdown
```{r}
calificaciones <- c(8, 9, 7, 10, 8, 9)

calificaciones
```
````

**Paso 2. Calcular el promedio**

````markdown
```{r}
promedio <- mean(calificaciones)

promedio
```
````

**Paso 3. Utilizar el objeto creado**

````markdown
```{r}
round(promedio, 2)
```
````

También podemos realizar operaciones directamente con el objeto:

````markdown
```{r}
promedio + 1
```
````

Los ejemplos anteriores funcionan porque el objeto `calificaciones` se creó en el primer chunk y `promedio` se creó en el segundo.

**Paso 4. Incorporar el resultado dentro del texto**

RMarkdown permite insertar resultados de R directamente en un párrafo mediante código en línea.

Por ejemplo, después de ejecutar los chunks anteriores, podemos escribir en el documento:

```markdown
El promedio de las calificaciones es de `r round(promedio, 2)`.
```

Al generar el documento, RMarkdown sustituye la expresión por el resultado calculado.

**Importante:** los chunks se ejecutan en orden. Por ello, primero debemos crear los objetos y después utilizarlos.

### 8.3.4. Código en línea

Además de los chunks, RMarkdown permite insertar pequeñas instrucciones de R directamente en el texto.

La sintaxis consiste en colocar el código entre acentos graves y anteponer la letra `r`.

Por ejemplo, podemos escribir:

```markdown
La suma de 10 y 20 es `r 10 + 20`.
```

El resultado aparecerá integrado en el párrafo:

La suma de 10 y 20 es 30.

También podemos utilizar objetos creados previamente:

```markdown
El promedio obtenido fue de `r round(promedio, 2)`.
```

Esto permite que los resultados numéricos del texto se actualicen automáticamente cuando cambian los datos o los cálculos.

---

## 8.4. Integración de resultados, tablas y gráficas

Un documento reproducible no solamente presenta código: también debe comunicar los resultados de manera clara.

Para ello se pueden integrar estadísticas descriptivas, tablas y visualizaciones.

En esta sección utilizaremos una base de práctica relacionada con las preocupaciones juveniles y el uso de redes sociales.

### 8.4.1. Preparación de los datos

Antes de comenzar el análisis, debemos disponer de una base de datos.

En este ejemplo construiremos una base pequeña con información ficticia para practicar las funciones de RMarkdown.

La base tendrá las siguientes variables:

| Variable | Descripción | Tipo de dato |
|---|---|---|
| `edad` | Edad de la persona encuestada | Numérica |
| `preocupacion` | Principal preocupación | Categórica |
| `plataforma` | Plataforma que utiliza con mayor frecuencia | Categórica |
| `minutos` | Tiempo diario de uso de redes sociales, en minutos | Numérica |
| `publicaciones` | Número de publicaciones realizadas por semana | Numérica |

**Paso 1. Crear la base de datos**

El siguiente chunk contiene la definición completa de la base:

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

**Paso 2. Comprobar que la base se creó correctamente**

````markdown
```{r}
head(encuesta)
```
````

**Paso 3. Revisar la estructura de la base**

````markdown
```{r}
str(encuesta)
```
````

A partir de este momento, los siguientes ejemplos utilizarán la base `encuesta` creada en el primer chunk de esta sección.

### 8.4.2. Estadísticas descriptivas

Podemos utilizar funciones conocidas de R para describir las variables numéricas.

**Calcular la edad promedio**

````markdown
```{r}
promedio_edad <- mean(encuesta$edad, na.rm = TRUE)

promedio_edad
```
````

**Calcular el promedio de tiempo de uso de redes sociales**

````markdown
```{r}
promedio_minutos <- mean(encuesta$minutos, na.rm = TRUE)

promedio_minutos
```
````

**Identificar el tiempo máximo de uso**

````markdown
```{r}
max(encuesta$minutos, na.rm = TRUE)
```
````

**Identificar el tiempo mínimo de uso**

````markdown
```{r}
min(encuesta$minutos, na.rm = TRUE)
```
````

Los resultados pueden acompañarse de una explicación escrita que ayude a interpretar la información.

Por ejemplo, después de ejecutar el chunk que calcula `promedio_edad`, podemos incorporar el resultado directamente en el texto:

```markdown
La edad promedio de las personas encuestadas es de `r round(promedio_edad, 1)` años.
```

### 8.4.3. Tablas de frecuencias

Para conocer cuántas personas mencionaron cada preocupación, podemos utilizar `table()`.

**Paso 1. Calcular las frecuencias**

````markdown
```{r}
frecuencias <- table(encuesta$preocupacion)

frecuencias
```
````

**Paso 2. Calcular los porcentajes**

````markdown
```{r}
porcentajes <- prop.table(frecuencias) * 100

round(porcentajes, 2)
```
````

**Paso 3. Construir una tabla con frecuencias y porcentajes**

````markdown
```{r}
tabla_preocupaciones <- data.frame(
  preocupacion = names(frecuencias),
  frecuencia = as.vector(frecuencias),
  porcentaje = round(as.vector(porcentajes), 2)
)

tabla_preocupaciones
```
````

**Paso 4. Presentar la tabla dentro del documento**

Para presentar una tabla con mejor formato podemos utilizar `knitr::kable()`:

````markdown
```{r}
knitr::kable(
  tabla_preocupaciones,
  caption = "Principales preocupaciones de las personas encuestadas"
)
```
````

La función `kable()` permite presentar los resultados como una tabla integrada en el documento.

### 8.4.4. Integración de gráficas con ggplot2

RMarkdown permite incorporar directamente las gráficas generadas con `ggplot2`.

Primero debemos instalar la biblioteca, si todavía no está instalada. Esta instrucción se ejecuta una sola vez en la consola de RStudio:

````r
install.packages("ggplot2")
````

Después, debemos cargarla en el documento mediante un chunk:

````markdown
```{r}
library(ggplot2)
```
````

A partir de este momento podemos utilizar sus funciones.

**Gráfica de barras: principales preocupaciones**

````markdown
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

Esta gráfica permite comparar la frecuencia de las diferentes categorías de preocupación.

**Histograma: tiempo de uso de redes sociales**

````markdown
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

El histograma permite observar cómo se distribuyen los tiempos de uso registrados.

**Gráfica de dispersión: tiempo de uso y publicaciones**

````markdown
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

La gráfica de dispersión permite explorar si existe alguna asociación entre ambas variables. La presencia de una tendencia no implica necesariamente una relación causal.

### 8.4.5. Personalización de las gráficas

También es posible modificar el tamaño y la alineación de las gráficas mediante opciones de los chunks.

| Opción | Función |
|---|---|
| `fig.width` | Ancho de la gráfica en pulgadas |
| `fig.height` | Alto de la gráfica en pulgadas |
| `fig.align` | Alineación de la gráfica |

Ejemplo:

````markdown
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

De esta manera podemos controlar la presentación de los resultados en el documento final.

---

## 8.5. Generación de documentos

Una vez que el documento contiene el texto, el código y los resultados, podemos generar el archivo final.

### 8.5.1. ¿Qué significa Knit?

En RStudio, la opción **Knit** permite ejecutar los fragmentos de código y construir el documento final.

Durante este proceso:

1. RMarkdown interpreta el encabezado YAML.
2. Se ejecutan los chunks de código en orden.
3. Se generan las tablas y gráficas.
4. Se integran los resultados con el texto.
5. Se produce el documento en el formato seleccionado.

Es importante recordar que el documento se genera ejecutando nuevamente el código en una sesión independiente. Por ello, los objetos y las bibliotecas necesarios deben estar definidos o cargados dentro del propio archivo.

### 8.5.2. Formatos de salida

RMarkdown permite generar diferentes tipos de documentos.

| Formato | Características |
|---|---|
| HTML | Documento que puede abrirse en un navegador. |
| PDF | Documento adecuado para impresión y distribución. |
| Word | Documento editable en Microsoft Word o programas compatibles. |

Para generar un documento HTML, el encabezado YAML debe incluir:

```yaml
output: html_document
```

Para PDF:

```yaml
output: pdf_document
```

Para Word:

```yaml
output: word_document
```

**Nota técnica:** la generación de PDF requiere una instalación de LaTeX. Para trabajar en este módulo se recomienda comenzar con HTML, ya que no requiere configurar LaTeX.

### 8.5.3. Requisitos para trabajar con RMarkdown

Es necesario contar con los paquetes correspondientes.

Si todavía no están instalados, ejecutar una sola vez en la consola de RStudio:

````r
install.packages("rmarkdown")
install.packages("knitr")
install.packages("ggplot2")
````

El paquete `rmarkdown` permite generar los documentos; `knitr` ejecuta e integra los chunks de código; y `ggplot2` se utilizará para las visualizaciones.

No es necesario ejecutar `library(rmarkdown)` para utilizar la opción Knit de RStudio.

---

# PARTE II. EJERCICIOS

Los siguientes ejercicios se realizan después de revisar los contenidos teóricos.

## Ejercicio 1. Crear el primer documento RMarkdown

**Objetivo:** reconocer la estructura de un documento RMarkdown.

1. Abrir RStudio.
2. Seleccionar `File > New File > R Markdown`.
3. Escribir el título: *Mi primer documento reproducible*.
4. Indicar el nombre del autor.
5. Seleccionar HTML como formato de salida.
6. Crear las siguientes secciones utilizando Markdown:

```markdown
# Introducción

## Objetivo

## Desarrollo

## Resultados

## Conclusiones
```

7. Guardar el archivo con el nombre `mi_primer_documento.Rmd`.

**Producto esperado:** un documento RMarkdown con encabezado YAML y secciones organizadas.

---

## Ejercicio 2. Incorporar código de R

**Objetivo:** integrar código de R y controlar su visualización.

Dentro del documento creado en el ejercicio anterior, agregar los siguientes chunks.

**a) Crear un vector de datos**

````markdown
```{r}
calificaciones <- c(8, 9, 7, 10, 8, 9, 6, 10)

calificaciones
```
````

**b) Calcular el promedio**

````markdown
```{r}
promedio <- mean(calificaciones)

promedio
```
````

**c) Obtener el valor máximo y mínimo**

````markdown
```{r}
max(calificaciones)

min(calificaciones)
```
````

**d) Redondear el promedio**

````markdown
```{r}
round(promedio, 2)
```
````

Modificar las opciones de los chunks para probar las diferencias entre:

- `echo=TRUE`
- `echo=FALSE`
- `eval=FALSE`
- `include=FALSE`

**Producto esperado:** un documento que integre código, resultados y texto explicativo.

---

## Ejercicio 3. Trabajar con una base de datos

**Objetivo:** crear una base de datos y realizar una exploración inicial.

Utilizar la base `encuesta` definida en la sección 8.4.1.

1. Incorporar en el documento la definición completa de la base.
2. Mostrar las primeras observaciones.
3. Revisar la estructura.
4. Obtener un resumen de las variables.
5. Calcular la edad promedio.
6. Calcular el promedio de minutos de uso de redes sociales.

**Producto esperado:** un documento que incluya la base de datos y sus principales características.

---

## Ejercicio 4. Presentar resultados mediante tablas y gráficas

**Objetivo:** integrar tablas y visualizaciones en un documento reproducible.

A partir de la base `encuesta`:

1. Obtener la frecuencia de cada preocupación.
2. Calcular los porcentajes correspondientes.
3. Construir una tabla con ambos resultados.
4. Presentar la tabla mediante `knitr::kable()`.
5. Elaborar una gráfica de barras de las preocupaciones.
6. Elaborar un histograma del tiempo de uso de redes sociales.
7. Elaborar una gráfica de dispersión entre minutos de uso y publicaciones.

En cada gráfica:

- Incluir un título.
- Etiquetar los ejes.
- Elegir colores adecuados.
- Utilizar `theme_minimal()`.
- Ajustar el tamaño mediante las opciones del chunk.

Agregar una breve interpretación debajo de cada tabla y gráfica.

**Producto esperado:** un documento con resultados descriptivos, una tabla y tres gráficas integradas.

---

## Ejercicio 5. Actividad integradora: elaborar un reporte reproducible

**Objetivo:** integrar los conocimientos del módulo en un documento que comunique los resultados de un análisis de datos.

Utilizando la base `encuesta`, elaborar un reporte con la siguiente estructura:

### 1. Introducción

Explicar brevemente el tema de estudio y el objetivo del análisis.

### 2. Descripción de los datos

- Presentar las variables de la base.
- Mostrar las primeras observaciones.
- Describir las características generales de los datos.

### 3. Análisis de las preocupaciones

- Obtener una tabla de frecuencias.
- Calcular los porcentajes.
- Incorporar una gráfica de barras.
- Interpretar los resultados.

### 4. Análisis del uso de redes sociales

- Calcular el promedio de minutos de uso.
- Elaborar un histograma.
- Describir el comportamiento de la variable.

### 5. Exploración de la relación entre variables

- Elaborar una gráfica de dispersión entre minutos de uso y publicaciones.
- Describir el patrón observado.
- Señalar si parece existir alguna asociación entre las variables.

### 6. Conclusiones

Escribir una conclusión general que responda al objetivo del análisis y recupere los principales hallazgos.

### Requisitos del documento

El reporte deberá:

- Tener encabezado YAML.
- Incluir la carga de bibliotecas y la definición o importación de los datos.
- Utilizar encabezados Markdown para organizar las secciones.
- Integrar texto explicativo y código de R.
- Incluir tablas y gráficas.
- Presentar interpretaciones de los resultados.
- Generarse correctamente mediante Knit.

**Producto final:**

Entregar dos archivos:

1. El documento fuente `analisis_encuesta.Rmd`.
2. El reporte generado `analisis_encuesta.html`.

---

## Cierre del módulo

RMarkdown permite integrar el proceso de análisis de datos y su comunicación en un solo documento. Esto facilita actualizar los resultados, documentar los procedimientos y compartir análisis reproducibles.

La elaboración de reportes reproducibles constituye una herramienta importante para el trabajo con datos en las ciencias sociales.

## Distribución sugerida del tiempo

| Sección | Contenido | Tiempo |
|---|---|---:|
| 8.1 | Introducción a la programación reproducible | 15 min |
| 8.2 | Estructura de un documento RMarkdown | 25 min |
| 8.3 | Integración de código de R | 35 min |
| 8.4 | Resultados, tablas y gráficas | 40 min |
| 8.5 | Generación de documentos | 15 min |
| Ejercicios | Actividades prácticas e integradora | 50 min |
| **Total** | | **180 min** |
