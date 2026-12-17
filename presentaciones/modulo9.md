# Módulo 9. Análisis de una base de datos real con R

## Objetivo

Aplicar los conocimientos adquiridos durante el curso para desarrollar un análisis exploratorio de una base de datos real del INEGI, desde la identificación de las variables hasta la interpretación y presentación de resultados.

Se trabajará con la base `datosInegiConMunicipiosOrdenado`, utilizando información relacionada con la edad, el sexo y la escolaridad.

## Aprendizajes esperados

Al finalizar el módulo, el estudiante será capaz de:

1. Identificar las características de una base de datos real.
2. Formular preguntas de investigación a partir de información disponible.
3. Explorar y revisar la calidad de los datos.
4. Preparar información para su análisis.
5. Calcular estadísticas descriptivas.
6. Comparar grupos mediante tablas y visualizaciones.
7. Interpretar resultados estadísticos considerando el contexto de los datos.
8. Elaborar un reporte reproducible utilizando RMarkdown.

---

# 9.1. Planteamiento del problema

Durante los módulos anteriores trabajamos con diferentes conjuntos de datos para aprender a utilizar las funciones de R, realizar operaciones estadísticas y construir visualizaciones.

En este módulo aplicaremos esos conocimientos a una base de datos real.

Trabajar con datos reales implica enfrentarse a situaciones que no necesariamente aparecen en los ejercicios controlados:

- Bases de datos con numerosas observaciones.
- Variables con diferentes tipos de información.
- Valores faltantes.
- Categorías representadas mediante códigos.
- Registros que requieren revisión.
- Necesidad de interpretar los resultados considerando el contexto.

El propósito será desarrollar un análisis que permita responder una pregunta de investigación utilizando información del INEGI.

## 9.1.1. Pregunta de investigación

Para este ejercicio utilizaremos tres variables:

| Variable | Descripción |
|---|---|
| `EDAD` | Edad de las personas registradas. |
| `SEXO` | Categoría de sexo registrada. |
| `ESCOLARI` | Información correspondiente a la escolaridad. |

La pregunta que orientará nuestro análisis será:

**¿Cómo se distribuyen las edades de las personas según su sexo y escolaridad?**

Esta pregunta permitirá estudiar la distribución de las edades y comparar los resultados entre diferentes grupos.

### Pregunta 1. ¿Por qué necesitamos formular una pregunta antes de comenzar el análisis?

**Respuesta:**

Porque la pregunta determina qué información necesitamos, qué variables debemos seleccionar y qué procedimientos estadísticos utilizaremos.

Sin una pregunta definida, podemos terminar realizando operaciones que no aportan información relevante al problema que queremos estudiar.

### Pregunta 2. ¿Qué tipo de análisis realizaremos?

**Respuesta:**

Realizaremos un análisis exploratorio y descriptivo. Buscaremos conocer las características de las edades y comparar su distribución según sexo y escolaridad.

No pretendemos demostrar relaciones causales, sino describir los patrones presentes en los datos.

---

# 9.2. Identificación de la base de datos

Trabajaremos exclusivamente con información del INEGI.

La base que utilizaremos se denomina:

`datosInegiConMunicipiosOrdenado`

Antes de comenzar debemos identificar qué representa cada observación y cuál es la procedencia de la información.

También debemos consultar el diccionario de datos correspondiente para conocer los significados de las variables y sus códigos.

## 9.2.1. Carga de bibliotecas

Utilizaremos `dplyr` para manipular los datos y `ggplot2` para construir las visualizaciones. También utilizaremos `knitr` para presentar tablas en el reporte.

```{r bibliotecas}
library(dplyr)
library(ggplot2)
library(knitr)
```

## 9.2.2. Disponibilidad de la base

Como ya contamos con la base de datos, verificaremos que se encuentre disponible en el entorno de trabajo.

Para este ejercicio se recuperará el objeto del entorno global de RStudio.

```{r cargar_datos}
if (!exists("datosInegiConMunicipiosOrdenado", envir = .GlobalEnv)) {
  stop("No se encuentra cargada la base datosInegiConMunicipiosOrdenado.")
}

datos <- get(
  "datosInegiConMunicipiosOrdenado",
  envir = .GlobalEnv
)

if (!is.data.frame(datos)) {
  stop("El objeto encontrado no es un data.frame.")
}

head(datos)
```

**Importante:** para ejecutar el documento mediante Knit, primero debe estar cargada la base en el entorno global de RStudio. Para que el reporte sea completamente independiente, posteriormente se puede sustituir esta recuperación por la importación directa del archivo original.

### Pregunta 3. ¿Por qué es importante identificar el origen de la información?

**Respuesta:**

Porque necesitamos conocer quién recopiló los datos, qué población representan, cuándo fueron obtenidos y bajo qué metodología se construyeron.

Esta información permite interpretar correctamente los resultados y reconocer las limitaciones del análisis.

---

# 9.3. Exploración inicial de los datos

Antes de realizar cualquier modificación necesitamos conocer la estructura de la base.

Revisaremos su tamaño, los nombres de las variables y los tipos de datos.

## 9.3.1. Dimensiones

```{r dimensiones}
cat("Número de observaciones:", nrow(datos), "\n")

cat("Número de variables:", ncol(datos), "\n")
```

## 9.3.2. Nombres de las variables

```{r nombres_variables}
names(datos)
```

## 9.3.3. Estructura de los datos

```{r estructura_datos}
str(datos)

summary(datos)
```

## 9.3.4. Identificación de las variables de interés

Verificaremos que las tres variables que utilizaremos se encuentren en la base.

```{r verificar_variables}
variables_interes <- c("EDAD", "SEXO", "ESCOLARI")

variables_interes %in% names(datos)
```

Si todas las expresiones devuelven `TRUE`, podemos continuar.

También podemos realizar una validación que detenga la ejecución si falta alguna variable:

```{r validar_variables}
if (!all(variables_interes %in% names(datos))) {
  stop("Falta alguna de las variables necesarias: EDAD, SEXO o ESCOLARI.")
}
```

### Pregunta 4. ¿Cuántas observaciones y variables contiene la base?

**Respuesta:**

El número de observaciones corresponde al resultado de `nrow(datos)` y el número de variables al resultado de `ncol(datos)`.

Las cantidades concretas se obtienen al ejecutar el código sobre la base original.

### Pregunta 5. ¿Qué diferencia existe entre una observación y una variable?

**Respuesta:**

Una observación representa un registro de la base de datos. Una variable representa una característica que se registra para cada observación.

En nuestro ejercicio, `EDAD`, `SEXO` y `ESCOLARI` son variables que describen características de los registros.

### Pregunta 6. ¿Por qué es importante conocer los tipos de datos?

**Respuesta:**

Porque las operaciones que podemos realizar dependen del tipo de variable.

Por ejemplo, podemos calcular una media para una variable cuantitativa, mientras que para una variable categórica podemos obtener frecuencias y porcentajes.

---

# 9.4. Preparación de los datos

Una vez identificada la estructura de la base, seleccionaremos las variables que utilizaremos.

No necesitamos trabajar con todas las columnas para responder nuestra pregunta de investigación.

## 9.4.1. Selección de variables

Crearemos un nuevo objeto llamado `datos_analisis`.

Este objeto contendrá únicamente las variables:

- `EDAD`
- `SEXO`
- `ESCOLARI`

```{r seleccionar_variables}
datos_analisis <- datos %>%
  select(EDAD, SEXO, ESCOLARI)

head(datos_analisis)
```

## 9.4.2. Revisión de valores faltantes

Los valores faltantes pueden afectar los cálculos estadísticos y las visualizaciones.

Por eso debemos identificar cuántos existen en cada variable.

```{r contar_faltantes}
faltantes <- colSums(is.na(datos_analisis))

faltantes
```

También podemos calcular el porcentaje de valores faltantes.

```{r porcentaje_faltantes}
porcentaje_faltantes <- colMeans(is.na(datos_analisis)) * 100

round(porcentaje_faltantes, 2)
```

### Pregunta 7. ¿Qué significa que una observación tenga un valor faltante?

**Respuesta:**

Significa que no existe información registrada para una determinada variable en esa observación.

Puede ocurrir porque la información no fue proporcionada, no se obtuvo o no corresponde al caso.

### Pregunta 8. ¿Por qué debemos revisar los valores faltantes antes de eliminarlos?

**Respuesta:**

Porque su eliminación puede reducir considerablemente el número de observaciones y modificar la composición del conjunto de datos.

Además, debemos distinguir entre valores verdaderamente faltantes y códigos especiales que representan respuestas no especificadas.

## 9.4.3. Revisión de registros duplicados

Identificaremos si existen registros completamente duplicados.

Es importante recordar que dos observaciones con características similares no necesariamente representan a la misma persona.

```{r identificar_duplicados}
duplicados <- duplicated(datos_analisis)

sum(duplicados)
```

### Pregunta 9. ¿Debemos eliminar automáticamente los registros duplicados?

**Respuesta:**

No. Primero debemos verificar si realmente representan registros repetidos.

Si dos personas diferentes tienen la misma edad, sexo y escolaridad, sus registros pueden ser completamente iguales en estas tres variables y, sin embargo, representar observaciones distintas.

Por ello, en este ejercicio solamente identificaremos los duplicados, sin eliminarlos automáticamente.

## 9.4.4. Revisión de la variable EDAD

La variable `EDAD` debe estar representada mediante valores numéricos para realizar los cálculos estadísticos.

Primero revisaremos su tipo de dato.

```{r revisar_edad}
class(datos_analisis$EDAD)

summary(datos_analisis$EDAD)

head(unique(datos_analisis$EDAD), 20)
```

Si la variable se encuentra almacenada como factor o texto con valores numéricos, realizaremos la conversión.

```{r convertir_edad}
datos_analisis$EDAD <- as.numeric(
  as.character(datos_analisis$EDAD)
)

summary(datos_analisis$EDAD)
```

Revisaremos también sus valores mínimo y máximo.

```{r rango_edad}
if (all(is.na(datos_analisis$EDAD))) {
  stop("La variable EDAD no contiene valores numéricos válidos después de la conversión.")
}

min(datos_analisis$EDAD, na.rm = TRUE)

max(datos_analisis$EDAD, na.rm = TRUE)
```

**Nota:** debemos consultar el diccionario de datos para identificar posibles códigos especiales de edad. No debemos interpretar automáticamente todos los valores numéricos como edades válidas. Si existen códigos especiales, deben identificarse y tratarse antes de continuar.

### Pregunta 10. ¿Por qué debemos revisar el rango de edades?

**Respuesta:**

Porque permite identificar valores que podrían estar fuera del rango esperado o que podrían representar códigos especiales.

Esto ayuda a detectar problemas antes de realizar los cálculos estadísticos.

## 9.4.5. Preparación del conjunto definitivo

Para realizar las comparaciones necesitamos registros con información disponible en las tres variables.

Crearemos un nuevo objeto llamado `datos_completos`.

```{r crear_datos_completos}
datos_completos <- datos_analisis %>%
  filter(
    !is.na(EDAD),
    !is.na(SEXO),
    !is.na(ESCOLARI)
  )

head(datos_completos)
```

Verificaremos que existan observaciones disponibles para continuar.

```{r validar_datos_completos}
if (nrow(datos_completos) == 0) {
  stop("No existen observaciones completas para realizar el análisis.")
}

cat("Observaciones disponibles:", nrow(datos_completos), "\n")
```

## 9.4.6. Comparación de observaciones

Revisaremos cuántas observaciones teníamos inicialmente y cuántas permanecen después de eliminar los valores faltantes.

```{r comparar_registros}
comparacion <- data.frame(
  Etapa = c(
    "Base original",
    "Variables seleccionadas",
    "Datos completos"
  ),
  Observaciones = c(
    nrow(datos),
    nrow(datos_analisis),
    nrow(datos_completos)
  )
)

kable(
  comparacion,
  caption = "Comparación del número de observaciones"
)
```

### Pregunta 11. ¿Por qué es importante conocer cuántos registros se conservaron?

**Respuesta:**

Porque permite conocer cuánta información se utilizó finalmente en el análisis.

Si se excluye una cantidad considerable de observaciones, debemos considerar que los resultados podrían representar de manera diferente al conjunto original.

---

# 9.5. Análisis estadístico descriptivo

Una vez preparados los datos, comenzaremos a estudiar las características de la variable `EDAD`.

Primero analizaremos su distribución general y posteriormente compararemos los grupos.

## 9.5.1. Medidas descriptivas de edad

Calcularemos:

- Media.
- Mediana.
- Desviación estándar.
- Mínimo.
- Máximo.
- Cuartiles.

```{r estadisticas_descriptivas}
estadisticas <- data.frame(
  Medida = c(
    "Media",
    "Mediana",
    "Desviación estándar",
    "Mínimo",
    "Máximo"
  ),
  Valor = c(
    mean(datos_completos$EDAD),
    median(datos_completos$EDAD),
    sd(datos_completos$EDAD),
    min(datos_completos$EDAD),
    max(datos_completos$EDAD)
  )
)

kable(
  estadisticas,
  digits = 2,
  caption = "Estadísticas descriptivas de la edad"
)
```

```{r cuartiles_edad}
quantile(
  datos_completos$EDAD,
  probs = c(0, 0.25, 0.50, 0.75, 1)
)
```

### Pregunta 12. ¿Qué representa la media de edad?

**Respuesta:**

Representa el promedio aritmético de las edades de las observaciones incluidas en el análisis.

Permite obtener una medida general de la edad del conjunto, aunque puede verse afectada por valores extremos.

### Pregunta 13. ¿Qué diferencia existe entre la media y la mediana?

**Respuesta:**

La media considera todos los valores y puede modificarse considerablemente cuando existen valores extremos.

La mediana representa el valor central de los datos ordenados y suele ser menos sensible a esos valores.

### Pregunta 14. ¿Qué representa la desviación estándar?

**Respuesta:**

Representa la dispersión de las edades alrededor de la media.

Una desviación estándar pequeña indica que las edades se encuentran relativamente concentradas, mientras que una grande indica mayor variabilidad.

## 9.5.2. Frecuencias según sexo

Ahora analizaremos cómo se distribuyen las observaciones según la variable `SEXO`.

```{r frecuencias_sexo}
frecuencia_sexo <- table(datos_completos$SEXO)

frecuencia_sexo
```

```{r porcentajes_sexo}
porcentajes_sexo <- prop.table(frecuencia_sexo) * 100

round(porcentajes_sexo, 2)
```

### Pregunta 15. ¿Qué categoría de sexo presenta mayor frecuencia?

**Respuesta:**

La categoría que presente el mayor valor en la tabla de frecuencias será la que tenga más observaciones.

Debemos consultar el significado de cada código en el diccionario de datos del INEGI para interpretar correctamente el resultado.

## 9.5.3. Frecuencias según escolaridad

Realizaremos el mismo procedimiento con la variable `ESCOLARI`.

```{r frecuencias_escolaridad}
frecuencia_escolaridad <- table(
  datos_completos$ESCOLARI
)

frecuencia_escolaridad
```

```{r porcentajes_escolaridad}
porcentajes_escolaridad <- prop.table(
  frecuencia_escolaridad
) * 100

round(porcentajes_escolaridad, 2)
```

### Pregunta 16. ¿Qué categoría de escolaridad presenta mayor frecuencia?

**Respuesta:**

Será la categoría que tenga el mayor número de observaciones.

Para interpretar el resultado debemos identificar el significado de sus códigos mediante el diccionario de datos.

---

# 9.6. Comparación de edades según sexo y escolaridad

En esta sección combinaremos las variables para estudiar las diferencias entre grupos.

## 9.6.1. Edad promedio según sexo

Calcularemos la media de edad para cada categoría de sexo.

```{r edad_segun_sexo}
media_sexo <- datos_completos %>%
  group_by(SEXO) %>%
  summarise(
    Observaciones = n(),
    Edad_media = mean(EDAD),
    Edad_mediana = median(EDAD),
    Desviacion = sd(EDAD),
    .groups = "drop"
  )

kable(
  media_sexo,
  digits = 2,
  caption = "Estadísticas de edad según sexo"
)
```

### Pregunta 17. ¿Existen diferencias en la edad promedio según sexo?

**Respuesta:**

Para responder debemos comparar las medias obtenidas para cada categoría.

Si los valores son diferentes, podemos identificar una diferencia descriptiva entre los grupos analizados.

Esto no significa que el sexo sea la causa de las diferencias observadas.

## 9.6.2. Edad promedio según escolaridad

Ahora calcularemos las medidas estadísticas para cada categoría de escolaridad.

```{r edad_segun_escolaridad}
media_escolaridad <- datos_completos %>%
  group_by(ESCOLARI) %>%
  summarise(
    Observaciones = n(),
    Edad_media = mean(EDAD),
    Edad_mediana = median(EDAD),
    Desviacion = sd(EDAD),
    .groups = "drop"
  )

kable(
  media_escolaridad,
  digits = 2,
  caption = "Estadísticas de edad según escolaridad"
)
```

### Pregunta 18. ¿Qué categoría de escolaridad presenta la mayor edad promedio?

**Respuesta:**

Será la categoría que tenga el mayor valor de `Edad_media` en la tabla anterior.

La interpretación debe considerar también el número de observaciones de cada categoría.

## 9.6.3. Comparación conjunta de sexo y escolaridad

Finalmente, agruparemos los registros mediante ambas variables.

Esto permitirá identificar las diferencias entre los grupos formados por sexo y escolaridad.

```{r edad_sexo_escolaridad}
comparacion_grupos <- datos_completos %>%
  group_by(SEXO, ESCOLARI) %>%
  summarise(
    Observaciones = n(),
    Edad_media = mean(EDAD),
    Edad_mediana = median(EDAD),
    Desviacion = sd(EDAD),
    .groups = "drop"
  )

kable(
  comparacion_grupos,
  digits = 2,
  caption = "Edad según sexo y escolaridad"
)
```

### Pregunta 19. ¿Qué información adicional obtenemos al combinar sexo y escolaridad?

**Respuesta:**

Podemos identificar diferencias entre grupos más específicos y observar si las distribuciones de edad presentan comportamientos distintos según ambas características.

También podemos identificar grupos con pocas observaciones, lo cual debe considerarse al interpretar los resultados.

---

# 9.7. Visualización de los resultados

En esta sección utilizaremos `ggplot2` para representar gráficamente los resultados.

Construiremos únicamente dos visualizaciones, ambas relacionadas directamente con nuestra pregunta de investigación.

## 9.7.1. Histograma de edades según sexo

El histograma permitirá observar cómo se distribuyen las edades y comparar las frecuencias entre las categorías de sexo.

Para facilitar la comparación utilizaremos paneles independientes.

```{r histograma_edad_sexo}
ggplot(
  datos_completos,
  aes(x = EDAD)
) +
  geom_histogram(
    bins = 30,
    fill = "steelblue",
    color = "white"
  ) +
  facet_wrap(~ SEXO) +
  labs(
    title = "Distribución de edades según sexo",
    x = "Edad",
    y = "Frecuencia",
    caption = "Fuente: elaboración propia con datos del INEGI."
  ) +
  theme_minimal()
```

### Pregunta 20. ¿En qué intervalos de edad se concentra la mayor cantidad de observaciones?

**Respuesta:**

Los intervalos que presenten las barras más altas representan las edades con mayor frecuencia.

La respuesta se obtiene observando cada panel del histograma y comparando la distribución entre las categorías de sexo.

### Pregunta 21. ¿Qué diferencias podemos identificar entre las distribuciones de edad según sexo?

**Respuesta:**

Podemos comparar los intervalos donde se concentran las observaciones, la amplitud de las distribuciones y la presencia de concentraciones diferentes.

La interpretación debe basarse en las gráficas obtenidas, no únicamente en la altura de una barra aislada.

## 9.7.2. Diagrama de caja: edad según escolaridad y sexo

El diagrama de caja permite comparar la distribución de edades entre las diferentes categorías de escolaridad.

Utilizaremos el sexo como variable de agrupación visual para observar las diferencias entre ambos grupos.

```{r boxplot_escolaridad_sexo}
ggplot(
  datos_completos,
  aes(
    x = factor(ESCOLARI),
    y = EDAD,
    fill = factor(SEXO)
  )
) +
  geom_boxplot(
    position = position_dodge(width = 0.8),
    outlier.alpha = 0.4
  ) +
  labs(
    title = "Distribución de edades según escolaridad y sexo",
    x = "Escolaridad",
    y = "Edad",
    fill = "Sexo",
    caption = "Fuente: elaboración propia con datos del INEGI."
  ) +
  theme_minimal()
```

**Nota:** las categorías de escolaridad y sexo se representan mediante sus códigos originales. Para presentar una interpretación sustantiva debemos consultar el diccionario de datos y, si corresponde, sustituir los códigos por sus etiquetas descriptivas.

### Pregunta 22. ¿Qué representa la línea central de cada caja?

**Respuesta:**

Representa la mediana de edad del grupo correspondiente.

El 50 % de las observaciones se encuentra por debajo de la mediana y el otro 50 % por encima.

### Pregunta 23. ¿Qué representa el tamaño de las cajas?

**Respuesta:**

Representa el rango intercuartílico, es decir, la distancia entre el primer y el tercer cuartil.

Permite observar la dispersión del 50 % central de las observaciones.

### Pregunta 24. ¿Qué podemos identificar al comparar las cajas según escolaridad y sexo?

**Respuesta:**

Podemos comparar las medianas, la dispersión de las edades y la presencia de valores atípicos entre las diferentes combinaciones de escolaridad y sexo.

Esto permite identificar diferencias descriptivas entre los grupos.

---

# 9.8. Interpretación de resultados

Una vez obtenidas las tablas y visualizaciones debemos integrar los resultados para responder nuestra pregunta de investigación.

No basta con presentar los resultados de R. Necesitamos explicar qué significan.

## 9.8.1. Integración de los resultados

Nuestra pregunta central fue:

**¿Cómo se distribuyen las edades de las personas según su sexo y escolaridad?**

Para responderla debemos considerar:

1. La media y mediana general de edad.
2. La dispersión de las edades.
3. La distribución de observaciones según sexo.
4. La distribución según escolaridad.
5. Las diferencias de edad según sexo.
6. Las diferencias de edad según escolaridad.
7. La comparación conjunta de ambas variables.
8. Los patrones identificados en las visualizaciones.

### Pregunta 25. ¿Es suficiente conocer la edad promedio para responder la pregunta de investigación?

**Respuesta:**

No. La media únicamente proporciona información sobre el promedio de las edades.

Para comprender la distribución necesitamos considerar también la mediana, la desviación estándar, las frecuencias y las visualizaciones.

### Pregunta 26. ¿Por qué debemos considerar el tamaño de cada grupo?

**Respuesta:**

Porque las diferencias en el número de observaciones pueden afectar la interpretación de los resultados.

Un grupo con pocas observaciones puede presentar medidas estadísticas menos estables que un grupo con mayor cantidad de registros.

### Pregunta 27. ¿Podemos afirmar que la escolaridad determina la edad de las personas?

**Respuesta:**

No. Nuestro análisis es descriptivo y permite identificar diferencias en las distribuciones de edad según escolaridad.

No demuestra que la escolaridad sea la causa de esas diferencias.

## 9.8.2. Limitaciones del análisis

Es importante reconocer las limitaciones de la información utilizada.

Entre ellas debemos considerar:

- El periodo al que corresponden los datos.
- La población que representa la base.
- La metodología de recopilación.
- Los valores faltantes.
- Los registros excluidos.
- Los códigos de las variables.
- Las diferencias en el tamaño de los grupos.

### Pregunta 28. ¿Podemos afirmar que los resultados representan a toda la población mexicana?

**Respuesta:**

No necesariamente.

Para realizar esa afirmación debemos conocer el universo de estudio, la cobertura y el diseño estadístico de la información.

El análisis de los registros disponibles no garantiza por sí solo representatividad nacional.

### Pregunta 29. ¿Por qué es importante documentar las limitaciones?

**Respuesta:**

Porque permite establecer hasta dónde podemos interpretar los resultados y evita realizar afirmaciones que no están respaldadas por los datos.

---

# 9.9. Elaboración del reporte reproducible

Una de las ventajas de RMarkdown es que permite integrar explicaciones, código, tablas y gráficas en un solo documento.

El resultado será un reporte que permita comprender el procedimiento completo.

## 9.9.1. Estructura del reporte

El documento final deberá contener:

1. Título.
2. Objetivo.
3. Fuente de información.
4. Pregunta de investigación.
5. Descripción de la base.
6. Exploración inicial.
7. Revisión de calidad.
8. Preparación de los datos.
9. Análisis estadístico.
10. Visualizaciones.
11. Interpretación.
12. Limitaciones.
13. Conclusiones.

## 9.9.2. Encabezado del documento RMarkdown

El siguiente código corresponde al encabezado que debe colocarse al inicio del archivo `.Rmd`.

```yaml
---
title: "Análisis exploratorio de datos del INEGI"
author: "Nombre del estudiante"
date: "`r Sys.Date()`"
output:
  html_document:
    toc: true
    toc_depth: 3
    number_sections: true
---
```

Este encabezado no es un chunk de R. Es la configuración YAML del documento.

## 9.9.3. Configuración inicial

Después del encabezado agregaremos el bloque de configuración de `knitr`.

```{r configuracion_reporte}
knitr::opts_chunk$set(
  echo = TRUE,
  warning = FALSE,
  message = FALSE
)
```

**Importante:** el objeto `datosInegiConMunicipiosOrdenado` debe estar disponible cuando se ejecute el documento. La recuperación desde `.GlobalEnv` utilizada anteriormente funciona en una sesión de RStudio donde la base ya está cargada, pero para compartir el reporte de forma independiente se debe incorporar la importación del archivo original.

## 9.9.4. Organización del contenido

El estudiante deberá integrar los bloques de código desarrollados durante el módulo respetando el orden de las secciones.

Cada resultado deberá acompañarse de una interpretación.

Por ejemplo:

- Después de las estadísticas descriptivas, explicar qué representan la media y la mediana obtenidas.
- Después de las frecuencias, identificar las categorías más frecuentes.
- Después del histograma, describir dónde se concentran las edades.
- Después del diagrama de caja, comparar los grupos de escolaridad y sexo.

### Pregunta 30. ¿Qué significa que un análisis sea reproducible?

**Respuesta:**

Significa que otra persona puede ejecutar el documento y obtener los resultados siguiendo el mismo procedimiento, siempre que disponga de los datos, las bibliotecas y las condiciones necesarias.

La reproducibilidad permite verificar los resultados y facilita actualizar el análisis cuando se dispone de nueva información.

---

# 9.10. Actividad integradora

## Análisis exploratorio de datos demográficos y educativos del INEGI

### Objetivo

Integrar los conocimientos adquiridos durante el curso para desarrollar un análisis exploratorio de la base `datosInegiConMunicipiosOrdenado`.

### Pregunta central

¿Cómo se distribuyen las edades de las personas según su sexo y escolaridad?

### Actividades

**Parte 1. Exploración**

1. Identificar la fuente de información.
2. Revisar las dimensiones de la base.
3. Identificar las variables de interés.
4. Consultar el diccionario de datos.
5. Revisar los tipos de variables.

**Parte 2. Preparación**

6. Seleccionar `EDAD`, `SEXO` y `ESCOLARI`.
7. Identificar los valores faltantes.
8. Revisar los registros duplicados.
9. Examinar los rangos de edad.
10. Crear el conjunto de datos definitivo.

**Parte 3. Análisis estadístico**

11. Calcular las estadísticas descriptivas de edad.
12. Obtener las frecuencias según sexo.
13. Obtener las frecuencias según escolaridad.
14. Comparar las edades promedio según sexo.
15. Comparar las edades promedio según escolaridad.
16. Analizar conjuntamente sexo y escolaridad.

**Parte 4. Visualización**

17. Construir un histograma de edades según sexo.
18. Construir un diagrama de caja de edad según escolaridad y sexo.
19. Interpretar las diferencias observadas.

**Parte 5. Reporte**

20. Integrar el procedimiento en RMarkdown.
21. Presentar las tablas.
22. Incorporar las visualizaciones.
23. Redactar las interpretaciones.
24. Elaborar las conclusiones.

## Preguntas de cierre

### 1. ¿Qué características presenta la distribución general de edades?

**Respuesta:**

Se debe describir la media, mediana, dispersión y concentración de las observaciones, considerando las estadísticas y el histograma obtenidos.

### 2. ¿Existen diferencias en las edades según sexo?

**Respuesta:**

Se deben comparar las estadísticas descriptivas y los histogramas de cada categoría, identificando las diferencias observadas.

### 3. ¿Cómo se distribuyen las edades según escolaridad?

**Respuesta:**

Se deben comparar las medianas, los rangos intercuartílicos y las distribuciones de edad correspondientes a cada categoría educativa.

### 4. ¿Qué información adicional obtenemos al combinar sexo y escolaridad?

**Respuesta:**

Podemos identificar diferencias entre grupos más específicos y observar si las distribuciones de edad presentan comportamientos distintos según ambas variables.

### 5. ¿Cuáles son las principales limitaciones del análisis?

**Respuesta:**

Se deben considerar la cobertura de la base, la calidad de los registros, los valores faltantes, los códigos de las variables y el tamaño de los grupos.

## Producto final

Cada estudiante deberá entregar un documento `.Rmd` y su correspondiente reporte generado mediante Knit.

El documento deberá incluir el código utilizado, las tablas, las visualizaciones y las interpretaciones.

---

# 9.11. Conclusiones del módulo

En este módulo aplicamos los conocimientos adquiridos durante el curso al análisis de una base de datos real del INEGI.

Desarrollamos un procedimiento que comenzó con el planteamiento de una pregunta de investigación y continuó con la exploración, preparación y análisis de los datos.

Utilizamos medidas estadísticas descriptivas para estudiar la edad y comparar los grupos según sexo y escolaridad.

Posteriormente, construimos visualizaciones que facilitaron la identificación de diferencias y patrones en las distribuciones.

Finalmente, integramos los resultados en un reporte reproducible mediante RMarkdown.

### Pregunta 31. ¿Cuál es la principal diferencia entre trabajar con datos de ejemplo y trabajar con datos reales?

**Respuesta:**

Los datos de ejemplo generalmente están diseñados para explicar una función o procedimiento específico.

Los datos reales pueden presentar problemas de calidad, estructuras complejas, valores faltantes y categorías que requieren interpretación.

Por ello, su análisis exige no solamente conocimientos de programación, sino también capacidad para comprender el contexto de la información.

### Pregunta 32. ¿Cuál es la importancia de interpretar los resultados y no solamente ejecutar el código?

**Respuesta:**

Porque el código permite procesar la información y obtener resultados, pero la interpretación permite comprender qué significan esos resultados en relación con el fenómeno estudiado.

El objetivo del análisis de datos no es únicamente producir tablas y gráficas, sino generar conocimiento a partir de la información disponible.

---

## Cierre del curso

A lo largo del curso hemos trabajado con herramientas de R para importar, organizar, transformar, analizar y visualizar información.

También aprendimos a documentar los procedimientos mediante RMarkdown, lo que permite integrar código, resultados e interpretaciones en documentos reproducibles.

El análisis de una base real representa la integración de estos conocimientos y constituye un primer acercamiento al desarrollo de proyectos de análisis de datos aplicados a las ciencias sociales.

**La programación es una herramienta para procesar información; el análisis consiste en comprenderla, interpretarla y comunicar sus resultados.**
