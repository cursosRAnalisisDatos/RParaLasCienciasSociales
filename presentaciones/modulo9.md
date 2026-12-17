---
title: "Análisis de una base de datos real"
subtitle: "Censo de Población y Vivienda 2020 – INEGI"
output:
  html_document:
    toc: true
    toc_depth: 3
    number_sections: true
    df_print: paged
---

```{r setup, include=FALSE}
knitr::opts_chunk$set(
  echo = TRUE,
  warning = FALSE,
  message = FALSE
)
```

# Introducción

En este reporte se analiza una muestra de microdatos del Censo de Población y Vivienda 2020 del Instituto Nacional de Estadística y Geografía (INEGI).

El objetivo es explorar la relación entre la asistencia escolar y la condición de actividad económica de las personas, considerando su edad.

La pregunta que orienta el análisis es:

**¿Cómo se relacionan la asistencia escolar y la condición de actividad económica de las personas según su edad?**

El ejercicio tiene una finalidad didáctica. Se busca mostrar las etapas de un análisis de datos, desde la identificación de las variables hasta la elaboración de tablas, gráficas e interpretaciones.

# 1. Fuente de información y variables

## 1.1. Fuente de información

La información proviene de los microdatos del Cuestionario Básico del Censo de Población y Vivienda 2020 del INEGI.

Se utilizaron dos archivos:

- `MuestraInegi-2020-personas.csv`: contiene registros de personas y sus características.
- `MUN.csv`: contiene las claves geográficas y los nombres de entidades y municipios.

## 1.2. Identificación de las variables

Para conocer el significado de las variables se consultó el diccionario de datos de la tabla Personas y las fichas correspondientes de la Red Nacional de Metadatos del INEGI.

Las variables utilizadas son:

| Variable | Descripción |
|---|---|
| `EDAD` | Edad en años cumplidos. |
| `ASISTEN` | Asistencia escolar. |
| `CONACT` | Condición de actividad económica. |
| `ENT` | Clave de entidad federativa. |
| `MUN` | Clave de municipio o demarcación territorial. |

### Códigos de las variables

La variable `ASISTEN` utiliza los siguientes códigos:

| Código | Significado |
|---|---|
| 1 | Sí |
| 3 | No |
| 9 | No especificado |

Su universo corresponde a residentes habituales de tres años cumplidos o más.

La variable `CONACT` utiliza los siguientes códigos:

| Código | Significado |
|---|---|
| 10 | Trabajó |
| 13 a 19 | Se rescata que trabaja mediante la verificación de actividad |
| 20 | Tenía trabajo, pero no trabajó |
| 30 | Buscó trabajo |
| 40 | Pensionada(o) o jubilada(o) |
| 50 | Estudiante |
| 60 | Quehaceres del hogar |
| 70 | Incapacitada(o) permanentemente para trabajar |
| 80 | No trabaja |
| 99 | No especificado |

Su universo corresponde a residentes habituales de 12 años cumplidos o más.

Para el análisis se agruparán las respuestas de `CONACT` en tres categorías:

- Ocupada: códigos 10 y 13 al 20.
- Desocupada: código 30.
- No económicamente activa: códigos 40, 50, 60, 70 y 80.

Los códigos no especificados o no contemplados se excluirán del análisis de actividad.

# 2. Importación y exploración de los datos

## 2.1. Importación de archivos

Se importan los dos archivos CSV. Las variables se leen inicialmente como texto para conservar los códigos originales.

```{r}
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
```

## 2.2. Dimensiones y estructura

Se revisan las dimensiones, los nombres de las variables y los primeros registros.

```{r}
dim(datos)
names(datos)
str(datos)
head(datos)
```

La base contiene `r nrow(datos)` registros y `r ncol(datos)` variables.

## 2.3. Exploración del catálogo geográfico

```{r}
dim(municipios)
names(municipios)
head(municipios)
```

El catálogo contiene las claves de las entidades y municipios, así como sus nombres. Se utilizará para complementar la información geográfica de la base de personas.

# 3. Integración de las bases de datos

La base de personas contiene las claves `ENT` y `MUN`. Para facilitar la interpretación, se incorporarán los nombres de entidad y municipio mediante el catálogo geográfico.

## 3.1. Homologación de claves

Se preparan las claves para que tengan la misma longitud y puedan utilizarse como identificadores de integración.

```{r}
datos$CLAVE_ENT <- sprintf("%02d", as.integer(datos$ENT))
datos$CLAVE_MUN <- sprintf("%03d", as.integer(datos$MUN))

municipios$CLAVE_ENT <- sprintf("%02d", as.integer(municipios$CVE_ENT))
municipios$CLAVE_MUN <- sprintf("%03d", as.integer(municipios$CVE_MUN))

datos$CLAVE_ENT_MUN <- paste0(
  datos$CLAVE_ENT,
  datos$CLAVE_MUN
)

municipios$CLAVE_ENT_MUN <- paste0(
  municipios$CLAVE_ENT,
  municipios$CLAVE_MUN
)
```

## 3.2. Integración mediante `merge()`

Se integran los nombres geográficos a la base de personas. Se utiliza `all.x = TRUE` para conservar todos los registros de personas.

```{r}
datos$ORDEN <- seq_len(nrow(datos))

datos <- merge(
  datos,
  municipios[, c("CLAVE_ENT_MUN", "NOM_ENT", "NOM_MUN")],
  by = "CLAVE_ENT_MUN",
  all.x = TRUE,
  sort = FALSE
)

datos <- datos[order(datos$ORDEN), ]

datos$ORDEN <- NULL
```

## 3.3. Comprobación de la integración

Se revisa si existen registros sin correspondencia en el catálogo.

```{r}
faltantes_entidad <- sum(is.na(datos$NOM_ENT))
faltantes_municipio <- sum(is.na(datos$NOM_MUN))

faltantes_entidad
faltantes_municipio
```

Los resultados indican cuántos registros no encontraron correspondencia geográfica.

## 3.4. Distribución geográfica de los registros

Se cuentan los registros por entidad.

```{r}
tablaEntidad <- as.data.frame(
  table(datos$NOM_ENT)
)

names(tablaEntidad) <- c("Entidad", "Registros")

knitr::kable(
  tablaEntidad,
  caption = "Registros por entidad federativa"
)
```

También se identifican los municipios representados.

```{r}
tablaMunicipios <- as.data.frame(
  table(datos$NOM_ENT, datos$NOM_MUN)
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

Esta integración permite identificar el origen geográfico de los registros. No se realizarán comparaciones detalladas por municipio debido al tamaño reducido de la muestra.

# 4. Exploración y calidad de los datos

## 4.1. Variable EDAD

Se convierte la edad a formato numérico. El código 999 se considera no especificado y se transforma en un valor faltante.

```{r}
datos$EDAD <- as.numeric(datos$EDAD)

datos$EDAD[datos$EDAD == 999] <- NA

summary(datos$EDAD)
```

## 4.2. Variable ASISTEN

Se revisa la frecuencia de los códigos de asistencia escolar.

```{r}
tablaAsistenOriginal <- table(
  datos$ASISTEN,
  useNA = "ifany"
)

tablaAsistenOriginal
```

## 4.3. Variable CONACT

Se revisa la frecuencia de los códigos de condición de actividad económica.

```{r}
tablaConactOriginal <- table(
  datos$CONACT,
  useNA = "ifany"
)

tablaConactOriginal
```

## 4.4. Valores faltantes

Se revisan los valores faltantes de la base.

```{r}
faltantes <- colSums(is.na(datos))

faltantes[faltantes > 0]
```

Los valores faltantes deben interpretarse considerando el universo de cada variable. Por ejemplo, `ASISTEN` no aplica a personas menores de tres años y `CONACT` no aplica a personas menores de 12 años.

# 5. Preparación de los datos

## 5.1. Recodificación de la asistencia escolar

Se crea una variable descriptiva a partir de los códigos originales de `ASISTEN`.

```{r}
datos$asistencia <- ifelse(
  datos$ASISTEN == "1", "Sí",
  ifelse(
    datos$ASISTEN == "3", "No",
    NA
  )
)
```

El código 9, correspondiente a no especificado, queda excluido del análisis.

## 5.2. Recodificación de la condición de actividad

Se agrupan los códigos de `CONACT` en tres categorías.

```{r}
datos$actividad <- ifelse(
  datos$CONACT %in% c("10", as.character(13:20)),
  "Ocupada",
  ifelse(
    datos$CONACT == "30",
    "Desocupada",
    ifelse(
      datos$CONACT %in% c("40", "50", "60", "70", "80"),
      "No económicamente activa",
      NA
    )
  )
)
```

Los códigos 99 y cualquier otro código no contemplado quedan como valores faltantes para este análisis.

## 5.3. Base para analizar asistencia escolar

Se consideran las personas de tres años y más que tienen información válida de edad y asistencia.

```{r}
datosEscolar <- datos[
  !is.na(datos$EDAD) &
  datos$EDAD >= 3 &
  !is.na(datos$asistencia),
]
```

Se construyen grupos de edad para facilitar la comparación.

```{r}
datosEscolar$grupo_edad <- cut(
  datosEscolar$EDAD,
  breaks = c(2, 11, 17, 24, Inf),
  labels = c("3 a 11", "12 a 17", "18 a 24", "25 o más"),
  right = TRUE
)

table(datosEscolar$grupo_edad)
```

## 5.4. Base para analizar asistencia y actividad económica

Para relacionar las dos variables se consideran las personas de 12 años y más que tienen información válida de edad, asistencia y actividad.

```{r}
datosRelacion <- datos[
  !is.na(datos$EDAD) &
  datos$EDAD >= 12 &
  !is.na(datos$asistencia) &
  !is.na(datos$actividad),
]
```

Se revisa el número de registros que cumplen las condiciones.

```{r}
nrow(datosEscolar)
nrow(datosRelacion)
```

# 6. Análisis descriptivo

## 6.1. Distribución de la asistencia escolar

Se calcula la frecuencia de personas que asisten y no asisten a la escuela.

```{r}
tablaAsistencia <- table(
  datosEscolar$asistencia
)

tablaAsistencia
```

Se calculan los porcentajes.

```{r}
porcentajeAsistencia <- round(
  prop.table(tablaAsistencia) * 100,
  2
)

porcentajeAsistencia
```

## 6.2. Asistencia escolar según grupo de edad

Se construye una tabla que relaciona los grupos de edad con la asistencia escolar.

```{r}
tablaEdad <- table(
  datosEscolar$grupo_edad,
  datosEscolar$asistencia
)

tablaEdad
```

Se calculan porcentajes por grupo de edad. Cada fila representa el 100% de las personas de ese grupo.

```{r}
porcentajeEdad <- round(
  prop.table(tablaEdad, margin = 1) * 100,
  2
)

porcentajeEdad
```

## 6.3. Condición de actividad según asistencia escolar

Se construye una tabla para comparar la condición de actividad económica entre quienes asisten y quienes no asisten a la escuela.

```{r}
tablaActividad <- table(
  datosRelacion$asistencia,
  datosRelacion$actividad
)

tablaActividad
```

Se calculan porcentajes por condición de asistencia.

```{r}
porcentajeActividad <- round(
  prop.table(tablaActividad, margin = 1) * 100,
  2
)

porcentajeActividad
```

Cada fila representa el 100% de las personas de una categoría de asistencia.

# 7. Visualización de los resultados

## 7.1. Asistencia escolar según grupo de edad

Se utiliza una gráfica de barras apiladas al 100% para comparar la proporción de personas que asisten y no asisten a la escuela en cada grupo de edad.

```{r}
library(ggplot2)

ggplot(
  datosEscolar,
  aes(x = grupo_edad, fill = asistencia)
) +
  geom_bar(position = "fill") +
  scale_y_continuous(
    labels = function(x) paste0(round(x * 100), "%")
  ) +
  labs(
    title = "Asistencia escolar según grupo de edad",
    x = "Grupo de edad",
    y = "Porcentaje",
    fill = "Asistencia"
  ) +
  theme_minimal()
```

**Interpretación:** la gráfica permite observar cómo cambia la proporción de asistencia escolar entre los grupos de edad.

## 7.2. Condición de actividad según asistencia escolar

Se utiliza otra gráfica de barras apiladas al 100% para comparar la condición de actividad económica.

```{r}
ggplot(
  datosRelacion,
  aes(x = asistencia, fill = actividad)
) +
  geom_bar(position = "fill") +
  scale_y_continuous(
    labels = function(x) paste0(round(x * 100), "%")
  ) +
  labs(
    title = "Condición de actividad según asistencia escolar",
    x = "¿Asiste a la escuela?",
    y = "Porcentaje",
    fill = "Condición de actividad"
  ) +
  theme_minimal()
```

**Interpretación:** la gráfica permite comparar la distribución de las categorías de actividad económica entre quienes asisten y quienes no asisten a la escuela.

# 8. Conclusiones y limitaciones

## 8.1. Conclusiones

A partir de las tablas y gráficas se deben describir los patrones observados en la muestra.

Para redactar las conclusiones se recomienda responder:

- ¿Cómo cambia la asistencia escolar entre los grupos de edad?
- ¿Qué diferencias se observan en la condición de actividad económica según la asistencia escolar?
- ¿Qué resultados llaman más la atención?
- ¿Qué información adicional sería útil para profundizar el análisis?

Las conclusiones deben apoyarse en las frecuencias, porcentajes y gráficas generadas. No se deben afirmar relaciones causales.

## 8.2. Limitaciones

Este ejercicio utiliza una muestra pequeña de microdatos con fines didácticos. Por lo tanto:

- Los resultados describen únicamente los registros incluidos en los archivos utilizados.
- No representan a la población de México.
- El número de registros por municipio es reducido.
- Las variables tienen universos distintos, por lo que no todas las personas pueden incluirse en cada análisis.
- La asociación observada entre asistencia escolar y actividad económica no demuestra una relación causal.

# 9. Referencias

Instituto Nacional de Estadística y Geografía (INEGI). Censo de Población y Vivienda 2020.

Documentación consultada:

- Diccionario de datos de la tabla Personas del Cuestionario Básico.
- Descripción de la base de datos Cuestionario básico.
- Cuestionario Básico del Censo 2020.
- Ficha de metadatos de la variable EDAD.
- Ficha de metadatos de la variable ASISTEN.
- Ficha de metadatos de la variable CONACT.

La descripción y codificación de las variables se obtuvo de la documentación oficial del INEGI. Los archivos CSV utilizados corresponden a los datos de ejemplo proporcionados para el ejercicio.
