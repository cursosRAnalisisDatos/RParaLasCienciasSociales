# Rmarkdown. Ejercicios.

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
