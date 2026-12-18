# Módulo 9. Análisis de una base de datos real

**Censo de Población y Vivienda 2020 – INEGI**  
**Autor:** Nombre del estudiante

> **Versión Markdown para GitHub.** Este archivo permite consultar el contenido, las explicaciones y el código R directamente desde el repositorio. GitHub muestra los bloques de código, pero no ejecuta R ni calcula resultados dinámicos. Para reproducir el análisis y generar el reporte con tablas, gráficas y resultados, utiliza `Modulo_9_Analisis_INEGI_RMarkdown.Rmd` desde RStudio y selecciona **Knit → Knit to HTML**.

Los archivos de datos requeridos son `MuestraInegi-2020-personas.csv` y `MUN.csv`. Deben estar disponibles en el directorio de trabajo indicado por el código.

---

## Configuración del entorno R

El documento R Markdown utiliza `ggplot2` para las visualizaciones y `knitr` para controlar la presentación de los resultados. El siguiente bloque muestra la configuración utilizada al generar el reporte HTML.

```r
knitr::opts_chunk$set(
  echo = TRUE,
  eval = TRUE,
  message = FALSE,
  warning = FALSE,
  comment = "#>",
  collapse = TRUE,
  fig.align = "center",
  fig.width = 8,
  fig.height = 5,
  dpi = 120,
  out.width = "90%",
  cache = FALSE
)

options(
  width = 100,
  scipen = 999
)

library(ggplot2)
```

## Nota sobre la ejecución del código

Los bloques siguientes contienen código R convertido desde los chunks del documento R Markdown. En GitHub se presentan como código fuente: **no se ejecutan dentro de la página**. Para ejecutar el análisis y obtener tablas y gráficas, utiliza el archivo `.Rmd` en RStudio. El bloque de configuración anterior documenta los ajustes del reporte; las opciones `knitr::opts_chunk$set()` se aplican al generar documentos R Markdown.

# Introducción

En este módulo se integrarán los conocimientos adquiridos durante el curso para desarrollar un análisis exploratorio de una base de datos real del Censo de Población y Vivienda 2020 del Instituto Nacional de Estadística y Geografía (INEGI).

A diferencia de los ejercicios anteriores, en los que se trabajaron funciones y procedimientos de manera individual, ahora se desarrollará un análisis que permitirá aplicar diferentes herramientas de R dentro de un mismo proyecto.

El ejercicio utilizará información relacionada con la edad, la asistencia escolar y la condición de actividad económica de las personas.

La pregunta general que orienta el análisis es:

**¿Cómo se relacionan la asistencia escolar y la condición de actividad económica de las personas según su edad?**

Para responderla se realizarán dos análisis complementarios:

1. Examinar cómo cambia la asistencia escolar entre diferentes grupos de edad.
2. Comparar la condición de actividad económica entre las personas que asisten y no asisten a la escuela, considerando a la población de 12 años y más.

El propósito es recorrer las principales etapas de un análisis de datos: identificación de variables, importación, exploración, integración, limpieza, transformación, análisis, visualización e interpretación de resultados.

## Cómo utilizar este reporte

Este documento está elaborado con **R Markdown**: combina texto en Markdown, código de R y resultados que se generan al ejecutar los chunks.

Al generar el archivo HTML:

- El índice flotante permite navegar entre las secciones.
- La numeración organiza automáticamente los apartados.
- Los fragmentos de código pueden mostrarse u ocultarse.
- El botón de descarga permite recuperar el código fuente desde el reporte.
- La fecha y las cifras calculadas mediante expresiones de R en línea se actualizan al volver a generar el documento.

Mantén los dos archivos CSV en el directorio de trabajo de R. En esta versión Markdown, los nombres de archivo aparecen directamente en el código; en el documento `.Rmd` pueden modificarse mediante los parámetros del encabezado YAML.

# Algoritmo general para realizar un análisis de datos

Antes de comenzar a trabajar con R, es importante reconocer que un análisis de datos sigue una secuencia de pasos.

Cada etapa tiene un propósito y contribuye a responder la pregunta de investigación.

## Secuencia de trabajo

| Paso | Etapa | Actividad |
|---|---|---|
| 1 | Definir el problema | Establecer qué se desea investigar. |
| 2 | Identificar los datos | Localizar la fuente de información y consultar el diccionario de datos. |
| 3 | Importar los datos | Leer los archivos y almacenarlos en objetos de R. |
| 4 | Explorar los datos | Examinar dimensiones, nombres, estructura y registros. |
| 5 | Integrar información | Relacionar diferentes bases mediante identificadores comunes, cuando sea necesario. |
| 6 | Evaluar la calidad | Identificar valores faltantes, códigos especiales y posibles inconsistencias. |
| 7 | Preparar los datos | Convertir variables, recodificar categorías y seleccionar registros. |
| 8 | Analizar los datos | Construir tablas de frecuencia, calcular porcentajes y comparar variables. |
| 9 | Visualizar resultados | Representar gráficamente la información. |
| 10 | Interpretar resultados | Explicar los patrones encontrados. |
| 11 | Elaborar conclusiones | Responder la pregunta inicial y reconocer las limitaciones. |
| 12 | Comunicar resultados | Presentar el análisis mediante un documento reproducible. |

## Representación del algoritmo

```text
INICIO
  |
  v
Definir la pregunta de investigación
  |
  v
Identificar la fuente de información
  |
  v
Consultar el diccionario de datos
  |
  v
Importar los archivos
  |
  v
Explorar la estructura de los datos
  |
  v
¿Se necesita integrar otras bases?
  |
  +---- SÍ ----> Homologar claves e integrar
  |                       |
  +---- NO ---------------+
  |
  v
Evaluar la calidad de los datos
  |
  v
Preparar y transformar las variables
  |
  v
Seleccionar los registros para el análisis
  |
  v
Construir tablas y calcular porcentajes
  |
  v
Generar visualizaciones
  |
  v
Interpretar los resultados
  |
  v
Elaborar conclusiones y reconocer limitaciones
  |
  v
Presentar el análisis en R Markdown
  |
  v
FIN
```

A lo largo del módulo se desarrollará cada una de estas etapas utilizando una base de datos real.

# Fuente de información y variables

## Fuente de información

La información proviene de los microdatos del Cuestionario Básico del Censo de Población y Vivienda 2020 del INEGI.

Para el ejercicio se utilizarán dos archivos:

- `MuestraInegi-2020-personas.csv`: contiene registros de personas y sus características.
- `MUN.csv`: contiene las claves geográficas y los nombres de entidades y municipios.

El primer archivo contiene la información que se analizará, mientras que el segundo permitirá complementar los registros con información geográfica.

## Identificación de las variables

Antes de comenzar el análisis es necesario conocer qué información contiene cada variable y qué significan sus códigos.

Para ello se consulta el diccionario de datos de la tabla Personas y las fichas correspondientes de la Red Nacional de Metadatos del INEGI.

Las variables principales son:

| Variable | Descripción |
|---|---|
| `EDAD` | Edad en años cumplidos. |
| `ASISTEN` | Asistencia escolar. |
| `CONACT` | Condición de actividad económica. |
| `ENT` | Clave de entidad federativa. |
| `MUN` | Clave de municipio o demarcación territorial. |

### Códigos de la variable ASISTEN

| Código | Significado |
|---|---|
| 1 | Sí |
| 3 | No |
| 9 | No especificado |

Su universo corresponde a residentes habituales de tres años cumplidos o más.

### Códigos de la variable CONACT

| Código | Significado |
|---|---|
| 10 | Trabajó |
| 13 a 19 | Se identifica que trabaja mediante la verificación de actividad |
| 20 | Tenía trabajo, pero no trabajó |
| 30 | Buscó trabajo |
| 40 | Pensionada(o) o jubilada(o) |
| 50 | Estudiante |
| 60 | Quehaceres del hogar |
| 70 | Incapacitada(o) permanentemente para trabajar |
| 80 | No trabaja |
| 99 | No especificado |

Su universo corresponde a residentes habituales de 12 años cumplidos o más.

Para facilitar el análisis se agruparán los códigos de `CONACT` en tres categorías:

- **Ocupada:** códigos 10 y 13 al 20.
- **Desocupada:** código 30.
- **No económicamente activa:** códigos 40, 50, 60, 70 y 80.

Los códigos no especificados o no contemplados se excluirán del análisis de actividad económica.

# Importación y exploración de los datos

## Importación de archivos

El primer paso práctico consiste en importar los archivos CSV a R.

Se utilizará `read.csv()`, que permite leer archivos delimitados por comas y almacenar su contenido en objetos.

Inicialmente, las variables se importarán como texto para conservar sus códigos originales.

```r
if (!file.exists("MuestraInegi-2020-personas.csv")) {
  stop(
    "No se encontró el archivo de personas: ",
    "MuestraInegi-2020-personas.csv",
    ". Coloque el CSV en la carpeta del proyecto o ajuste el parámetro correspondiente."
  )
}

if (!file.exists("MUN.csv")) {
  stop(
    "No se encontró el catálogo geográfico: ",
    "MUN.csv",
    ". Coloque el CSV en la carpeta del proyecto o ajuste el parámetro correspondiente."
  )
}

datos <- read.csv(
  "MuestraInegi-2020-personas.csv",
  stringsAsFactors = FALSE,
  colClasses = "character"
)

municipios <- read.csv(
  "MUN.csv",
  stringsAsFactors = FALSE,
  colClasses = "character"
)

variables_personas <- c("EDAD", "ASISTEN", "CONACT", "ENT", "MUN")
variables_municipios <- c("CVE_ENT", "CVE_MUN", "NOM_ENT", "NOM_MUN")

faltan_personas <- setdiff(variables_personas, names(datos))
faltan_municipios <- setdiff(variables_municipios, names(municipios))

if (length(faltan_personas) > 0) {
  stop(
    "Faltan variables en el archivo de personas: ",
    paste(faltan_personas, collapse = ", ")
  )
}

if (length(faltan_municipios) > 0) {
  stop(
    "Faltan variables en MUN.csv: ",
    paste(faltan_municipios, collapse = ", ")
  )
}
```

Se han creado dos objetos:

- `datos`: contiene la información de las personas.
- `municipios`: contiene el catálogo geográfico.

## Exploración de la estructura

Antes de realizar cualquier transformación es necesario conocer cómo están organizados los datos.

Se utilizarán algunas funciones estudiadas durante el curso.

```r
dim(datos)
```

La función `dim()` devuelve el número de filas y columnas.

```r
names(datos)
```

`names()` permite conocer los nombres de las variables.

```r
str(datos)
```

`str()` muestra la estructura del objeto y los tipos de datos.

```r
head(datos)
```

`head()` permite visualizar los primeros registros.

También podemos obtener un resumen general:

```r
summary(datos)
```

Al ejecutar el análisis en R, `nrow(datos)` permite obtener el número de registros y `ncol(datos)` el número de variables. Estos valores dependen de los archivos CSV utilizados.

**Pregunta de análisis:**

¿Por qué es importante explorar una base de datos antes de comenzar a trabajar con ella?

**Respuesta orientativa:** porque permite conocer su estructura, identificar las variables disponibles, reconocer los tipos de datos y detectar posibles problemas antes de realizar el análisis.

## Exploración del catálogo geográfico

Se realiza el mismo procedimiento con el archivo de municipios.

```r
dim(municipios)

names(municipios)

str(municipios)

head(municipios)
```

Este archivo contiene las claves geográficas y los nombres de entidades y municipios.

Su información se utilizará para complementar los registros de personas.

# Integración de las bases de datos

La base de personas contiene las claves `ENT` y `MUN`, pero no necesariamente los nombres completos de las entidades y municipios.

Para incorporar esta información se utilizará el catálogo geográfico.

Este procedimiento permite relacionar dos bases mediante identificadores comunes.

## Homologación de claves

Las claves geográficas deben tener la misma longitud para poder utilizarlas como identificadores de integración.

Por ejemplo:

- Una entidad debe tener dos dígitos.
- Un municipio debe tener tres dígitos.

Se utilizará `sprintf()` para completar con ceros a la izquierda cuando sea necesario.

```r
formatear_clave <- function(x, ancho) {
  x_num <- suppressWarnings(as.integer(trimws(x)))
  resultado <- rep(NA_character_, length(x_num))
  validos <- !is.na(x_num)

  resultado[validos] <- sprintf(
    paste0("%0", ancho, "d"),
    x_num[validos]
  )

  resultado
}

datos$CLAVE_ENT <- formatear_clave(datos$ENT, 2)
datos$CLAVE_MUN <- formatear_clave(datos$MUN, 3)

municipios$CLAVE_ENT <- formatear_clave(municipios$CVE_ENT, 2)
municipios$CLAVE_MUN <- formatear_clave(municipios$CVE_MUN, 3)
```

Posteriormente, se concatenan las claves de entidad y municipio mediante `paste0()`.

```r
datos$CLAVE_ENT_MUN <- ifelse(
  is.na(datos$CLAVE_ENT) | is.na(datos$CLAVE_MUN),
  NA_character_,
  paste0(datos$CLAVE_ENT, datos$CLAVE_MUN)
)

municipios$CLAVE_ENT_MUN <- ifelse(
  is.na(municipios$CLAVE_ENT) | is.na(municipios$CLAVE_MUN),
  NA_character_,
  paste0(municipios$CLAVE_ENT, municipios$CLAVE_MUN)
)
```

Por ejemplo:

| Entidad | Municipio | Clave integrada |
|---|---|---|
| 9 | 2 | 09002 |
| 15 | 33 | 15033 |
| 1 | 1 | 01001 |

Las claves integradas permitirán identificar los registros geográficos correspondientes.

## Comprobación de las claves

Antes de integrar las bases se revisa que el catálogo no tenga claves duplicadas.

```r
sum(is.na(municipios$CLAVE_ENT_MUN))
sum(duplicated(municipios$CLAVE_ENT_MUN))
```

El resultado esperado es cero.

Si aparecen claves duplicadas, será necesario revisar el catálogo antes de continuar, porque podrían multiplicarse los registros durante la integración.

```r
if (anyNA(municipios$CLAVE_ENT_MUN)) {
  stop("El catálogo contiene claves geográficas faltantes o no válidas.")
}

if (anyDuplicated(municipios$CLAVE_ENT_MUN) > 0) {
  stop("El catálogo contiene claves geográficas duplicadas. Revise el archivo MUN.csv.")
}
```

## Integración mediante merge()

Se utilizará `merge()` para relacionar ambas bases.

Primero se guarda el orden original de los registros.

```r
datos$ORDEN <- seq_len(nrow(datos))

registrosOriginales <- nrow(datos)
```

Ahora se realiza la integración.

```r
datos <- merge(
  datos,
  municipios[, c(
    "CLAVE_ENT_MUN",
    "NOM_ENT",
    "NOM_MUN"
  )],
  by = "CLAVE_ENT_MUN",
  all.x = TRUE,
  sort = FALSE
)
```

Se recupera el orden original.

```r
datos <- datos[order(datos$ORDEN), ]

datos$ORDEN <- NULL
```

El argumento `all.x = TRUE` permite conservar todos los registros de personas, aunque algunos no encuentren correspondencia en el catálogo.

## Comprobación de la integración

Se verifica que la integración no haya aumentado el número de registros.

```r
nrow(datos)

registrosOriginales

nrow(datos) == registrosOriginales
```

El resultado esperado de la última instrucción es `TRUE`.

También se revisa si existen registros sin correspondencia geográfica.

```r
faltantesEntidad <- sum(is.na(datos$NOM_ENT))

faltantesMunicipio <- sum(is.na(datos$NOM_MUN))

faltantesEntidad

faltantesMunicipio
```

Estos resultados indican cuántos registros no encontraron correspondencia en el catálogo.

## Distribución geográfica de los registros

Se puede conocer cómo se distribuyen los registros por entidad federativa.

```r
tablaEntidad <- as.data.frame(
  table(datos$NOM_ENT)
)

names(tablaEntidad) <- c(
  "Entidad",
  "Registros"
)

tablaEntidad <- tablaEntidad[
  order(-tablaEntidad$Registros),
]

knitr::kable(
  tablaEntidad,
  caption = "Registros por entidad federativa"
)
```

También se identifican los municipios representados.

```r
tablaMunicipios <- as.data.frame(
  table(
    datos$NOM_ENT,
    datos$NOM_MUN
  )
)

tablaMunicipios <- tablaMunicipios[
  tablaMunicipios$Freq > 0,
]

names(tablaMunicipios) <- c(
  "Entidad",
  "Municipio",
  "Registros"
)

knitr::kable(
  tablaMunicipios,
  caption = "Registros por entidad y municipio"
)
```

**Pregunta de análisis:**

¿Qué ventaja tiene integrar el catálogo geográfico con la base de personas?

**Respuesta orientativa:** permite complementar los códigos con nombres de entidades y municipios, facilitando la identificación y la interpretación de la información.

La integración permite conocer el origen geográfico de los registros. Sin embargo, no se realizarán comparaciones detalladas por municipio debido al tamaño reducido de la muestra.

# Exploración y calidad de los datos

En esta etapa se revisan las variables que se utilizarán en el análisis.

Es importante identificar los valores faltantes y los códigos especiales antes de realizar cálculos.

## Exploración de la variable EDAD

La variable `EDAD` contiene la edad de las personas en años cumplidos.

Como se importó inicialmente como texto, es necesario convertirla a formato numérico.

```r
datos$EDAD <- suppressWarnings(
  as.numeric(datos$EDAD)
)
```

El código 999 se considera no especificado y se transforma en un valor faltante.

```r
datos$EDAD[datos$EDAD == 999] <- NA
```

Se obtiene un resumen estadístico.

```r
summary(datos$EDAD)
```

El resumen permite identificar valores mínimos, máximos, medianas y cuartiles.

**Pregunta de análisis:**

¿Por qué es necesario convertir la edad a formato numérico?

**Respuesta orientativa:** porque permite realizar operaciones matemáticas, obtener estadísticas descriptivas y construir grupos de edad.

## Exploración de ASISTEN

Se revisa la frecuencia de los códigos originales.

```r
tablaAsistenOriginal <- table(
  datos$ASISTEN,
  useNA = "ifany"
)

tablaAsistenOriginal
```

Esto permite conocer cuántos registros corresponden a cada código.

## Exploración de CONACT

Se realiza el mismo procedimiento para la condición de actividad económica.

```r
tablaConactOriginal <- table(
  datos$CONACT,
  useNA = "ifany"
)

tablaConactOriginal
```

**Pregunta de análisis:**

¿Por qué es importante revisar los códigos originales antes de recodificar una variable?

**Respuesta orientativa:** porque permite conocer las categorías existentes, identificar códigos especiales y evitar clasificaciones incorrectas.

## Identificación de valores faltantes

Se revisan los valores faltantes de las variables de la base.

```r
faltantes <- colSums(
  is.na(datos)
)

faltantes[faltantes > 0]
```

La función `is.na()` identifica los valores faltantes y `colSums()` permite contar cuántos existen en cada columna.

Es importante considerar que no todos los valores faltantes representan errores.

Por ejemplo:

- `ASISTEN` no aplica a personas menores de tres años.
- `CONACT` no aplica a personas menores de 12 años.

Por ello, antes de eliminar registros es necesario considerar el universo de cada variable.

# Preparación de los datos

En esta etapa se transformarán las variables originales para facilitar su interpretación y posterior análisis.

## Recodificación de la asistencia escolar

La variable `ASISTEN` utiliza códigos numéricos almacenados como texto.

Se creará una nueva variable llamada `asistencia` con categorías descriptivas.

```r
datos$asistencia <- factor(
  ifelse(
    datos$ASISTEN == "1",
    "Sí",
    ifelse(
      datos$ASISTEN == "3",
      "No",
      NA
    )
  ),
  levels = c("Sí", "No")
)
```

La nueva variable tendrá dos categorías:

- Sí.
- No.

El código 9 y los registros sin información válida quedarán como valores faltantes.

Se revisa la transformación.

```r
table(
  datos$asistencia,
  useNA = "ifany"
)
```

## Recodificación de la condición de actividad

Se agruparán los códigos originales de `CONACT` en tres categorías.

```r
datos$actividad <- factor(
  ifelse(
    datos$CONACT %in% c("10", as.character(13:20)),
    "Ocupada",
    ifelse(
      datos$CONACT == "30",
      "Desocupada",
      ifelse(
        datos$CONACT %in% c(
          "40",
          "50",
          "60",
          "70",
          "80"
        ),
        "No económicamente activa",
        NA
      )
    )
  ),
  levels = c(
    "Ocupada",
    "Desocupada",
    "No económicamente activa"
  )
)
```

Se revisa la nueva clasificación.

```r
table(
  datos$actividad,
  useNA = "ifany"
)
```

**Pregunta de análisis:**

¿Qué ventaja tiene crear variables descriptivas a partir de códigos?

**Respuesta orientativa:** facilita la interpretación de los resultados y permite trabajar con categorías comprensibles en tablas y gráficas.

## Construcción de la base para analizar asistencia escolar

Para estudiar la asistencia escolar se consideran las personas que cumplen las siguientes condiciones:

- Tienen tres años o más.
- Cuentan con una edad válida.
- Tienen información válida de asistencia escolar.

Se crea una nueva base llamada `datosEscolar`.

```r
datosEscolar <- datos[
  !is.na(datos$EDAD) &
  datos$EDAD >= 3 &
  !is.na(datos$asistencia),
]
```

Se revisan sus dimensiones.

```r
dim(datosEscolar)
```

## Construcción de grupos de edad

Para facilitar las comparaciones se agruparán las edades en cuatro categorías:

| Grupo | Edad |
|---|---|
| 1 | 3 a 11 años |
| 2 | 12 a 17 años |
| 3 | 18 a 24 años |
| 4 | 25 años o más |

Se utilizará `cut()` para construir la variable `grupo_edad`.

```r
datosEscolar$grupo_edad <- cut(
  datosEscolar$EDAD,
  breaks = c(2, 11, 17, 24, Inf),
  labels = c(
    "3 a 11",
    "12 a 17",
    "18 a 24",
    "25 o más"
  ),
  right = TRUE
)
```

Se revisa la distribución de los grupos.

```r
table(
  datosEscolar$grupo_edad,
  useNA = "ifany"
)
```

## Construcción de la base para relacionar asistencia y actividad económica

Para estudiar la relación entre asistencia escolar y condición de actividad económica se utilizarán únicamente personas de 12 años y más.

Se consideran los registros que tienen información válida en las tres variables:

- Edad.
- Asistencia escolar.
- Condición de actividad económica.

```r
datosRelacion <- datos[
  !is.na(datos$EDAD) &
  datos$EDAD >= 12 &
  !is.na(datos$asistencia) &
  !is.na(datos$actividad),
]
```

Se revisan las dimensiones de las dos bases de análisis.

```r
nrow(datosEscolar)

nrow(datosRelacion)
```

La primera base se utilizará para analizar la asistencia escolar según la edad.

La segunda se utilizará para comparar la condición de actividad económica según la asistencia escolar.

**Pregunta de análisis:**

¿Por qué se construyen dos bases de datos diferentes?

**Respuesta orientativa:** porque cada análisis utiliza un universo distinto. La asistencia escolar se estudia desde los tres años, mientras que la condición de actividad económica se analiza desde los 12 años.

# Análisis descriptivo

Una vez preparadas las variables y seleccionados los registros, se puede comenzar el análisis.

En esta etapa se utilizarán tablas de frecuencia y porcentajes para identificar cómo se distribuyen las categorías.

## Distribución de la asistencia escolar

Se calcula la frecuencia de personas que asisten y no asisten a la escuela.

```r
tablaAsistencia <- table(
  datosEscolar$asistencia
)

tablaAsistencia
```

Para conocer la proporción que representa cada categoría se utiliza `prop.table()`.

```r
porcentajeAsistencia <- round(
  prop.table(tablaAsistencia) * 100,
  2
)

porcentajeAsistencia
```

Se obtiene una distribución porcentual de la asistencia escolar.

## Asistencia escolar según grupo de edad

Se construye una tabla de contingencia para relacionar los grupos de edad con la asistencia escolar.

```r
tablaEdad <- table(
  datosEscolar$grupo_edad,
  datosEscolar$asistencia
)

# Se excluyen de la tabla porcentual los grupos sin observaciones.
tablaEdad <- tablaEdad[
  rowSums(tablaEdad) > 0,
  ,
  drop = FALSE
]

tablaEdad
```

Se calculan los porcentajes por grupo de edad.

```r
porcentajeEdad <- round(
  prop.table(
    tablaEdad,
    margin = 1
  ) * 100,
  2
)

knitr::kable(
  as.data.frame.matrix(porcentajeEdad),
  caption = "Porcentaje de asistencia escolar dentro de cada grupo de edad"
)

grupo_mayor_asistencia <- rownames(porcentajeEdad)[
  which.max(porcentajeEdad[, "Sí"])
]

grupo_menor_asistencia <- rownames(porcentajeEdad)[
  which.min(porcentajeEdad[, "Sí"])
]

porcentaje_mayor_asistencia <- max(porcentajeEdad[, "Sí"])
porcentaje_menor_asistencia <- min(porcentajeEdad[, "Sí"])
```

El argumento `margin = 1` indica que los porcentajes se calculan por filas.

Por lo tanto, cada grupo de edad representa el 100% de sus registros.

El código calcula automáticamente el grupo de edad con mayor y menor proporción de asistencia escolar, así como sus porcentajes. Los nombres de los grupos y sus valores concretos se obtienen al ejecutar el documento `.Rmd` con los archivos CSV.

Estos valores se calculan automáticamente a partir de la tabla, por lo que se actualizarán si cambia la base de datos.

**Pregunta de análisis:**

¿Por qué es conveniente calcular porcentajes por grupo de edad y no solamente utilizar frecuencias?

**Respuesta orientativa:** porque los grupos pueden tener cantidades diferentes de registros. Los porcentajes permiten comparar sus distribuciones independientemente de su tamaño.

## Condición de actividad según asistencia escolar

Se construye una tabla que relaciona la asistencia escolar con la condición de actividad económica.

```r
tablaActividad <- table(
  datosRelacion$asistencia,
  datosRelacion$actividad
)

# Se conservan únicamente las categorías de asistencia con registros.
tablaActividad <- tablaActividad[
  rowSums(tablaActividad) > 0,
  ,
  drop = FALSE
]

tablaActividad
```

Se calculan los porcentajes por categoría de asistencia.

```r
porcentajeActividad <- round(
  prop.table(
    tablaActividad,
    margin = 1
  ) * 100,
  2
)

knitr::kable(
  as.data.frame.matrix(porcentajeActividad),
  caption = "Condición de actividad económica según asistencia escolar (%)"
)

categoria_mas_frecuente_asistentes <- if ("Sí" %in% rownames(porcentajeActividad)) {
  names(which.max(porcentajeActividad["Sí", ]))
} else {
  "No hay registros suficientes"
}

categoria_mas_frecuente_no_asistentes <- if ("No" %in% rownames(porcentajeActividad)) {
  names(which.max(porcentajeActividad["No", ]))
} else {
  "No hay registros suficientes"
}
```

Cada fila representa el 100% de las personas de una categoría de asistencia.

Esto permite comparar cómo se distribuye la condición de actividad económica entre quienes asisten y quienes no asisten a la escuela.

El código identifica automáticamente la categoría de actividad económica más frecuente entre quienes asisten y entre quienes no asisten a la escuela. Los nombres concretos se obtienen al ejecutar el documento `.Rmd` con los archivos CSV.

**Pregunta de análisis:**

¿Qué información proporciona esta tabla que no podemos obtener fácilmente observando únicamente las frecuencias originales?

**Respuesta orientativa:** permite comparar la distribución porcentual de las categorías de actividad económica entre ambos grupos de asistencia escolar.

# Visualización de los resultados

Las tablas permiten organizar y resumir la información, mientras que las gráficas facilitan la identificación de patrones y diferencias.

Para esta etapa se utilizará `ggplot2`, paquete estudiado anteriormente en el curso.

## Asistencia escolar según grupo de edad

Se construirá una gráfica de barras apiladas al 100%.

Este tipo de gráfica permite comparar la proporción de personas que asisten y no asisten a la escuela dentro de cada grupo de edad.

```r
ggplot(
  datosEscolar,
  aes(
    x = grupo_edad,
    fill = asistencia
  )
) +
  geom_bar(
    position = "fill"
  ) +
  scale_y_continuous(
    labels = function(x) {
      paste0(round(x * 100), "%")
    }
  ) +
  labs(
    title = "Asistencia escolar según grupo de edad",
    x = "Grupo de edad",
    y = "Porcentaje",
    fill = "Asistencia"
  ) +
  theme_minimal()
```

**Interpretación:**

La gráfica permite observar cómo cambia la proporción de asistencia escolar entre los diferentes grupos de edad.

En cada grupo, las barras representan el 100% de los registros con información válida de asistencia. Por ello, la comparación se realiza entre proporciones y no entre cantidades absolutas.

La tabla de porcentajes anterior permite identificar con precisión qué grupos presentan mayor asistencia y en cuáles aumenta la proporción de personas que no asisten.

## Condición de actividad según asistencia escolar

Se construirá una segunda gráfica de barras apiladas al 100%.

El propósito es comparar la distribución de la condición de actividad económica entre quienes asisten y quienes no asisten a la escuela.

```r
ggplot(
  datosRelacion,
  aes(
    x = asistencia,
    fill = actividad
  )
) +
  geom_bar(
    position = "fill"
  ) +
  scale_y_continuous(
    labels = function(x) {
      paste0(round(x * 100), "%")
    }
  ) +
  labs(
    title = "Condición de actividad según asistencia escolar",
    x = "¿Asiste a la escuela?",
    y = "Porcentaje",
    fill = "Condición de actividad"
  ) +
  theme_minimal()
```

**Interpretación:**

La gráfica permite comparar las proporciones de personas ocupadas, desocupadas y no económicamente activas entre quienes asisten y quienes no asisten a la escuela.

Se debe observar qué categorías presentan mayores diferencias entre ambos grupos.

**Pregunta de análisis:**

¿Qué ventaja ofrecen las gráficas frente a las tablas de frecuencias?

**Respuesta orientativa:** permiten identificar visualmente patrones, diferencias y tendencias, facilitando la comparación entre categorías.

# Conclusiones y limitaciones

## Conclusiones

Una vez construidas las tablas y gráficas, corresponde interpretar los resultados y responder la pregunta inicial.

Para elaborar las conclusiones se deben considerar los porcentajes obtenidos en las etapas anteriores.

Se recomienda responder las siguientes preguntas:

**1. ¿Cómo cambia la asistencia escolar entre los grupos de edad?**

Respuesta orientativa: se debe identificar qué grupos presentan una mayor proporción de asistencia y en cuáles disminuye. La interpretación debe apoyarse en los porcentajes calculados.

**2. ¿Qué diferencias se observan en la condición de actividad económica según la asistencia escolar?**

Respuesta orientativa: se deben comparar las proporciones de población ocupada, desocupada y no económicamente activa entre quienes asisten y quienes no asisten a la escuela.

**3. ¿Qué resultados llaman más la atención?**

Respuesta orientativa: se deben destacar las diferencias más importantes observadas en las tablas y gráficas, utilizando los porcentajes correspondientes.

**4. ¿Qué información adicional sería útil para profundizar el análisis?**

Respuesta orientativa: podrían incorporarse otras variables, como sexo, nivel de escolaridad, entidad federativa o características del hogar.

Las conclusiones definitivas deben redactarse utilizando los resultados reales generados al ejecutar el código.

No se deben afirmar relaciones causales, ya que el ejercicio permite identificar asociaciones y diferencias descriptivas, pero no demostrar que una variable sea la causa de otra.

## Limitaciones del análisis

Este ejercicio utiliza una muestra pequeña de microdatos con fines didácticos.

Por lo tanto, es necesario considerar las siguientes limitaciones:

- Los resultados describen únicamente los registros incluidos en los archivos utilizados.
- No representan estadísticamente a toda la población de México.
- El número de registros por municipio es reducido.
- Las variables tienen universos diferentes, por lo que no todas las personas pueden incluirse en cada análisis.
- Los valores no especificados se excluyeron de los análisis correspondientes.
- La asociación observada entre asistencia escolar y actividad económica no demuestra una relación causal.

# Referencias

Instituto Nacional de Estadística y Geografía (INEGI). Censo de Población y Vivienda 2020.

Documentación consultada:

- Diccionario de datos de la tabla Personas del Cuestionario Básico.
- Descripción de la base de datos del Cuestionario Básico.
- Cuestionario Básico del Censo de Población y Vivienda 2020.
- Ficha de metadatos de la variable EDAD.
- Ficha de metadatos de la variable ASISTEN.
- Ficha de metadatos de la variable CONACT.

La descripción y codificación de las variables se obtuvo de la documentación oficial del INEGI. Los archivos CSV utilizados corresponden a los datos de ejemplo proporcionados para el ejercicio.


# Reproducibilidad y entrega

Antes de entregar el reporte, comprueba lo siguiente:

1. El documento `.Rmd` y los dos archivos CSV están disponibles en las rutas indicadas.
2. El reporte se genera desde el inicio mediante **Knit**, sin depender de objetos creados manualmente en la consola.
3. Las tablas y gráficas aparecen en el HTML.
4. Las claves geográficas no presentan duplicados en el catálogo.
5. La integración conserva el número original de registros.
6. Las conclusiones se redactan a partir de los resultados obtenidos al ejecutar el documento.

Entrega el archivo fuente `.Rmd` y el reporte generado `.html`. El HTML permite consultar los resultados; el `.Rmd` permite reproducir, revisar y modificar el análisis.

---

## Archivos recomendados para el repositorio

Se recomienda conservar los siguientes archivos en GitHub:

- `Modulo_9_Analisis_INEGI_RMarkdown.Rmd`: documento fuente reproducible. Ejecuta el código, calcula resultados y genera el reporte.
- `Modulo_9_Analisis_INEGI.md`: versión de consulta para GitHub. Permite leer las explicaciones y revisar el código, pero no ejecuta los bloques.
- `Modulo_9_Analisis_INEGI.html`: reporte generado desde RStudio, con los resultados, tablas y gráficas de la ejecución.

### ¿Cómo mantenerlos actualizados?

Realiza los cambios primero en el archivo `.Rmd`. Después actualiza esta versión `.md` para mantener sincronizada la documentación del repositorio. Cuando cambien los datos o el código, vuelve a generar el HTML desde RStudio.
