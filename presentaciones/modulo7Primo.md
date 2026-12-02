# Módulo 7. Graficando datos estadísticos con R (ggplot2)

**Duración total: 3 horas**

## Propósito

Construir e interpretar gráficas básicas con `ggplot2` para explorar datos de interés social y comunicar hallazgos.

## Aprendizajes esperados

Al finalizar, el estudiante podrá:

1. Reconocer la estructura básica de una gráfica en `ggplot2`.
2. Elegir una gráfica sencilla según el tipo de variable.
3. Construir gráficas de barras, histogramas, diagramas de caja y dispersión.
4. Agregar títulos y etiquetas e interpretar los patrones observados.

---

## Distribución del tiempo

| Sección | Contenido | Tiempo |
|---|---|---:|
| 7.1 | Introducción a ggplot2 y estructura de una gráfica | 25 min |
| 7.2 | Gráfica de barras para variables categóricas | 35 min |
| 7.3 | Histogramas para variables numéricas | 35 min |
| 7.4 | Diagramas de caja para comparar grupos | 30 min |
| 7.5 | Diagramas de dispersión para explorar relaciones | 30 min |
| 7.6 | Actividad integradora y cierre | 25 min |
| | **Total** | **180 min** |

---

# 7.1. Introducción a ggplot2 (25 minutos)

`ggplot2` permite construir gráficas mediante capas. La estructura básica incluye los datos, las variables que se representarán y el tipo de gráfica.

### Preparación

```r
install.packages("ggplot2") # Solo la primera vez
library(ggplot2)
```

### Estructura general

```r
ggplot(datos, aes(x = variable)) +
  geom_bar()
```

- `ggplot()`: indica el conjunto de datos.
- `aes()`: relaciona las variables con elementos visuales, como los ejes.
- `geom_*()`: define el tipo de gráfica.
- `+`: agrega capas o elementos a la gráfica.

### Base de datos para los ejercicios

Usaremos una encuesta ficticia sobre preocupaciones juveniles y uso de redes sociales.

```r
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
  minutos = c(120, 180, 150, 90, 60, 210, 130, 75, 200, 100,
              80, 190, 140, 50, 160, 220, 110, 70, 170, 95),
  publicaciones = c(4, 8, 6, 3, 2, 9, 5, 2, 7, 4,
                    3, 8, 5, 1, 6, 10, 4, 2, 7, 3)
)

head(encuesta)
```

**Exploración breve:**

```r
str(encuesta)
summary(encuesta)
```

Identifica cuáles variables son categóricas y cuáles numéricas.

---

# 7.2. Gráfica de barras: variables categóricas (35 minutos)

Una gráfica de barras permite comparar la frecuencia de las categorías. `geom_bar()` cuenta automáticamente las observaciones.

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar()
```

**Resultado esperado:** cuatro barras. Economía y Seguridad tienen 6 observaciones cada una; Medio ambiente y Educación tienen 4.

### Personalización básica

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Principales preocupaciones de las personas encuestadas",
    x = "Tipo de preocupación",
    y = "Número de personas"
  ) +
  theme_minimal()
```

### Ejercicio práctico

Construye una gráfica de barras para la variable `plataforma`. Agrega un título y nombres descriptivos a los ejes.

**Preguntas de interpretación:**

1. ¿Qué plataforma aparece con mayor frecuencia?
2. ¿Cuál aparece con menor frecuencia?
3. ¿Qué conclusión puedes comunicar a partir de la gráfica?

---

# 7.3. Histograma: variables numéricas (35 minutos)

El histograma permite observar cómo se distribuyen los valores de una variable numérica mediante intervalos.

```r
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(bins = 6, fill = "steelblue", color = "white") +
  labs(
    title = "Tiempo diario dedicado a redes sociales",
    x = "Minutos al día",
    y = "Frecuencia"
  ) +
  theme_minimal()
```

**Resultado esperado:** una gráfica que agrupa a las personas según el tiempo diario que reportaron dedicar a las redes sociales.

El argumento `bins` permite modificar el número de intervalos.

### Ejercicio práctico

Construye un histograma para la variable `edad`. Cambia el valor de `bins` y observa cómo cambia la representación.

**Preguntas de interpretación:**

1. ¿En qué intervalos se concentran más observaciones?
2. ¿Qué sucede cuando aumentas o disminuyes el número de intervalos?
3. ¿Qué información aporta el histograma que no se observa directamente en una tabla?

---

# 7.4. Diagrama de caja: comparar grupos (30 minutos)

El diagrama de caja (`geom_boxplot()`) resume la distribución de una variable numérica y permite comparar sus valores entre categorías.

```r
ggplot(encuesta, aes(x = plataforma, y = minutos)) +
  geom_boxplot() +
  labs(
    title = "Tiempo en redes sociales según plataforma",
    x = "Plataforma",
    y = "Minutos al día"
  ) +
  theme_minimal()
```

**Resultado esperado:** una caja por plataforma. La gráfica permite comparar medianas, dispersión y posibles valores atípicos.

### Ejercicio práctico

Interpreta la gráfica anterior:

1. ¿En qué plataforma se observa una mediana mayor?
2. ¿En cuál hay mayor dispersión?
3. ¿Qué precauciones tendrías al comparar grupos con pocas observaciones?

---

# 7.5. Diagrama de dispersión: relación entre variables (30 minutos)

El diagrama de dispersión (`geom_point()`) permite explorar la relación entre dos variables numéricas.

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  labs(
    title = "Tiempo en redes sociales y número de publicaciones",
    x = "Minutos al día",
    y = "Número de publicaciones"
  ) +
  theme_minimal()
```

**Resultado esperado:** cada punto representa una persona. La distribución de los puntos permite explorar si existe una tendencia entre el tiempo dedicado a redes sociales y el número de publicaciones.

Se puede agregar una línea de tendencia para facilitar la observación:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Relación entre tiempo y publicaciones",
    x = "Minutos al día",
    y = "Número de publicaciones"
  ) +
  theme_minimal()
```

**Idea clave:** una asociación entre variables no demuestra que una cause la otra.

### Ejercicio breve

Describe la relación que observas entre ambas variables. ¿La gráfica permite afirmar que pasar más tiempo en redes sociales provoca publicar más? Justifica tu respuesta.

---

# 7.6. Actividad integradora y cierre (25 minutos)

A partir de la base `encuesta`, cada estudiante elegirá una pregunta que pueda responder mediante una gráfica.

Ejemplos:

- ¿Cuál es la principal preocupación entre las personas encuestadas?
- ¿Cómo se distribuye el tiempo dedicado a redes sociales?
- ¿Existen diferencias en el tiempo reportado según la plataforma?
- ¿Se observa alguna relación entre el tiempo en redes y el número de publicaciones?

### Entregable

El estudiante deberá presentar:

1. Una pregunta de análisis.
2. Una gráfica adecuada para responderla.
3. Un título y etiquetas descriptivas.
4. Una interpretación breve de los resultados.

### Cierre: criterios para elegir una gráfica

| Tipo de variable o pregunta | Gráfica sugerida |
|---|---|
| Frecuencias de categorías | Barras |
| Distribución de una variable numérica | Histograma |
| Comparación de una variable numérica entre grupos | Caja y bigotes |
| Relación entre dos variables numéricas | Dispersión |

## Funciones utilizadas

| Función | Uso |
|---|---|
| `ggplot()` | Inicia la construcción de una gráfica. |
| `aes()` | Asocia variables con elementos visuales. |
| `geom_bar()` | Construye gráficas de barras a partir de frecuencias. |
| `geom_histogram()` | Construye histogramas. |
| `geom_boxplot()` | Construye diagramas de caja y bigotes. |
| `geom_point()` | Construye diagramas de dispersión. |
| `geom_smooth()` | Agrega una curva o línea de tendencia. |
| `labs()` | Agrega título y etiquetas. |
| `theme_minimal()` | Aplica un tema visual sencillo. |
