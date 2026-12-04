# Módulo 7. Graficando datos estadísticos con R (ggplot2)

**Duración: 3 horas**

## Objetivo

Construir e interpretar gráficas estadísticas básicas con `ggplot2` para explorar datos de interés social y comunicar hallazgos.

## Aprendizajes esperados

Al finalizar el módulo, el estudiante podrá:

- Reconocer la estructura básica de una gráfica en `ggplot2`.
- Elegir una gráfica sencilla según el tipo de variable y la pregunta de análisis.
- Construir gráficas de barras, histogramas, diagramas de caja y diagramas de dispersión.
- Incorporar títulos, etiquetas, colores, temas y ajustes de presentación; e interpretar los patrones observados.

# 7.1. Introducción a ggplot2

`ggplot2` es un paquete de R que permite construir gráficas estadísticas a partir de capas. Una gráfica se construye indicando el conjunto de datos, las variables que se desean representar y el tipo de elemento gráfico que se utilizará.

La estructura general de una gráfica es:

```r
ggplot(datos, aes(x = variable)) +
  geom_bar()
```

En esta estructura, `ggplot()` indica el conjunto de datos que se utilizará; `aes()` establece la correspondencia entre las variables y los elementos visuales, como los ejes; y `geom_*()` define el tipo de gráfica. El operador `+` permite agregar capas y elementos a la representación.

Una vez que la gráfica comunica correctamente la información, podemos personalizar su presentación. Algunas opciones son los colores, los temas, la orientación, el tamaño de los elementos y la posición de las leyendas. Es importante distinguir entre **mapear** una variable a una característica visual (por ejemplo, `aes(color = plataforma)`) y **fijar** una característica para todos los elementos (por ejemplo, `color = "blue"`). El primer caso representa información y normalmente produce una leyenda; el segundo solo cambia la apariencia.

Para comenzar, instalamos el paquete (esta instrucción solo es necesaria una vez) y lo cargamos en la sesión:

```r
install.packages("ggplot2")
library(ggplot2)
```

## Datos de trabajo

A lo largo del módulo utilizaremos una pequeña base de datos ficticia, construida a partir de una encuesta hipotética sobre preocupaciones juveniles y uso de redes sociales. Cada fila representa a una persona encuestada.

Las variables tienen la siguiente interpretación:

- `edad`: edad de la persona, expresada en años.
- `preocupacion`: principal problema o tema que la persona señaló como preocupación.
- `plataforma`: plataforma que la persona reportó como la que utiliza principalmente.
- `minutos`: minutos al día que dedica a esa plataforma.
- `publicaciones`: número de publicaciones que realiza al día en esa plataforma.

Los datos son ficticios y se utilizan únicamente con fines didácticos. Para interpretar conjuntamente `plataforma`, `minutos` y `publicaciones`, asumiremos que el tiempo y las publicaciones corresponden a la plataforma principal reportada por cada persona.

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

Podemos revisar la estructura y obtener un resumen general de las variables:

```r
str(encuesta)
summary(encuesta)
```

En esta base encontramos variables categóricas, como `preocupacion` y `plataforma`, y variables numéricas, como `edad`, `minutos` y `publicaciones`. El tipo de variable y la pregunta que queremos responder orientan la elección de la gráfica.

---

# 7.2. Gráficas de barras para variables categóricas

Las gráficas de barras permiten comparar la frecuencia de las categorías de una variable. En `ggplot2`, `geom_bar()` cuenta automáticamente cuántas observaciones corresponden a cada categoría.

Por ejemplo, para conocer cuántas personas mencionaron cada preocupación, utilizamos:

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar()
```

El resultado muestra una barra por cada categoría. En este conjunto de datos, Economía y Seguridad aparecen seis veces cada una, mientras que Medio ambiente y Educación aparecen cuatro veces.

Podemos mejorar la presentación agregando un título, etiquetas para los ejes y un tema visual:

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

La función `labs()` permite establecer el título y las etiquetas de los ejes. `theme_minimal()` aplica un formato visual sencillo, mientras que el argumento `fill` modifica el relleno de las barras.

## Explorar opciones visuales en las gráficas de barras

Una vez construida la gráfica básica, podemos modificar su apariencia.

### Cambiar colores

Podemos asignar un color uniforme a todas las barras con `fill`:

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "tomato") +
  theme_minimal()
```

También podemos utilizar colores distintos para cada categoría. Para ello, `fill` se coloca dentro de `aes()`, porque ahora representa una variable:

```r
ggplot(encuesta, aes(x = preocupacion, fill = preocupacion)) +
  geom_bar() +
  scale_fill_brewer(palette = "Set2") +
  labs(
    title = "Preocupaciones principales",
    x = "Preocupación",
    y = "Número de personas",
    fill = "Tema"
  ) +
  theme_minimal() +
  theme(legend.position = "none")
```

La diferencia es importante: `fill = "tomato"` fija un solo color; `aes(fill = preocupacion)` asigna un color según la categoría y crea una leyenda. Como las categorías ya aparecen en el eje X, en este ejemplo podemos ocultar la leyenda para evitar información repetida.

También se puede elegir manualmente un color para cada categoría:

```r
scale_fill_manual(values = c(
  "Economía" = "goldenrod",
  "Seguridad" = "tomato",
  "Medio ambiente" = "seagreen3",
  "Educación" = "skyblue3"
))
```

Esta escala se agrega con `+` a la gráfica. Los nombres deben coincidir exactamente con los valores de la variable.

### Cambiar el tema y la orientación

`ggplot2` incluye varios temas. Prueba reemplazar `theme_minimal()` por `theme_classic()`, `theme_bw()`, `theme_light()` o `theme_gray()` (tema predeterminado):

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "cornflowerblue") +
  labs(title = "Preocupaciones principales", x = "Tema", y = "Frecuencia") +
  theme_classic()
```

Si las etiquetas son largas, una opción útil es colocar las barras en horizontal mediante `coord_flip()`:

```r
ggplot(encuesta, aes(x = preocupacion)) +
  geom_bar(fill = "cornflowerblue") +
  coord_flip() +
  labs(title = "Preocupaciones principales", x = "Tema", y = "Frecuencia") +
  theme_minimal()
```

### Posición de barras y leyendas

Cuando queremos comparar una categoría entre subgrupos, podemos mapear una segunda variable a `fill`. Por ejemplo, las barras muestran el número de personas por preocupación y se distinguen por plataforma:

```r
ggplot(encuesta, aes(x = preocupacion, fill = plataforma)) +
  geom_bar(position = "dodge") +
  scale_fill_brewer(palette = "Set2") +
  labs(
    title = "Preocupaciones según plataforma principal",
    x = "Preocupación", y = "Número de personas", fill = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")
```

En este caso, `position = "dodge"` coloca las barras de los subgrupos una junto a otra. Podemos probar otras dos posiciones:

```r
# Barras apiladas: los subgrupos se colocan uno encima del otro
ggplot(encuesta, aes(x = preocupacion, fill = plataforma)) +
  geom_bar(position = "stack")

# Barras apiladas al 100 %: compara proporciones dentro de cada preocupación
ggplot(encuesta, aes(x = preocupacion, fill = plataforma)) +
  geom_bar(position = "fill")
```

`stack` es la posición predeterminada: las frecuencias de los subgrupos se suman en una sola barra. `fill` transforma cada barra a una altura de 100 %, lo que facilita comparar proporciones, pero ya no permite comparar directamente los totales. La leyenda se puede mover con `theme(legend.position = "bottom")`, `"top"`, `"left"` o `"right"`; también se puede ocultar con `"none"`.

> **Para experimentar:** cambia `fill`, prueba dos temas distintos, coloca las barras en horizontal y mueve la leyenda. Pregunta al grupo qué cambios mejoran la lectura y cuáles son solamente decorativos.

**Salida de referencia:**

![Gráfica de barras de las preocupaciones](modulo_7_graficas/01_barras_preocupacion.png)

El mismo procedimiento permite comparar las plataformas utilizadas por las personas encuestadas:

```r
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Plataforma principal reportada por las personas encuestadas",
    x = "Plataforma",
    y = "Número de personas"
  ) +
  theme_minimal()
```

**Salida de referencia:**

![Gráfica de barras de plataformas](modulo_7_graficas/02_barras_plataforma.png)

---

# 7.3. Histogramas para variables numéricas

Cuando queremos observar cómo se distribuyen los valores de una variable numérica, podemos utilizar un histograma. A diferencia de la gráfica de barras, que compara categorías, el histograma agrupa los valores numéricos en intervalos y muestra cuántas observaciones se encuentran en cada uno.

Para representar la distribución del tiempo diario dedicado a redes sociales:

```r
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(bins = 6, fill = "steelblue", color = "white") +
  labs(
    title = "Tiempo diario dedicado a la plataforma principal",
    x = "Minutos al día",
    y = "Frecuencia"
  ) +
  theme_minimal()
```

El argumento `bins` establece el número de intervalos en los que se agrupan los datos. Modificar este valor cambia el nivel de detalle del histograma: pocos intervalos ofrecen una visión más general, mientras que un número mayor permite observar variaciones más específicas.

**Salida de referencia:**

![Histograma del tiempo diario](modulo_7_graficas/03_histograma_minutos.png)

Los histogramas permiten identificar en qué rangos se concentran las observaciones, si la distribución es aproximadamente simétrica o presenta asimetrías y si existen valores alejados del resto. Su interpretación depende del ancho y número de intervalos seleccionados.

## Explorar opciones visuales en los histogramas

Además de `bins`, podemos controlar el color interior de las barras con `fill`, el color de sus bordes con `color` y la transparencia con `alpha` (valores entre 0 y 1):

```r
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(
    bins = 8,
    fill = "darkseagreen3",
    color = "white",
    alpha = 0.85
  ) +
  labs(title = "Distribución del tiempo diario", x = "Minutos al día", y = "Frecuencia") +
  theme_classic()
```

Otra posibilidad es definir el ancho de cada intervalo con `binwidth`. Por ejemplo, `binwidth = 30` agrupa los tiempos en intervalos de 30 minutos. En general, conviene elegir entre `bins` y `binwidth` según lo que se quiera controlar: número aproximado de intervalos o amplitud de cada intervalo.

```r
ggplot(encuesta, aes(x = minutos)) +
  geom_histogram(binwidth = 30, fill = "orchid", color = "white") +
  labs(title = "Tiempo diario en intervalos de 30 minutos", x = "Minutos al día", y = "Frecuencia") +
  theme_bw()
```

También podemos comparar la distribución por plataforma asignando `fill` a esa variable:

```r
ggplot(encuesta, aes(x = minutos, fill = plataforma)) +
  geom_histogram(bins = 8, position = "identity", alpha = 0.4) +
  scale_fill_brewer(palette = "Set2") +
  labs(
    title = "Distribución del tiempo según plataforma",
    x = "Minutos al día", y = "Frecuencia", fill = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")
```

Con `position = "identity"` los histogramas se dibujan superpuestos; por eso se utiliza transparencia (`alpha`) para que puedan distinguirse. Si se utiliza `position = "dodge"`, los intervalos de cada grupo se colocan lado a lado, aunque la gráfica puede volverse más difícil de leer. Para una primera exploración, compara los grupos con cautela: sus tamaños son distintos.

Los temas `theme_minimal()`, `theme_classic()`, `theme_bw()` y `theme_light()` cambian el fondo, las líneas de referencia y otros elementos, pero no modifican la distribución de los datos.

---

# 7.4. Diagramas de caja para comparar grupos

El diagrama de caja y bigotes permite resumir la distribución de una variable numérica y compararla entre distintos grupos. En `ggplot2` se construye mediante `geom_boxplot()`.

Por ejemplo, podemos comparar el tiempo dedicado a la plataforma principal según cuál sea esa plataforma:

```r
ggplot(encuesta, aes(x = plataforma, y = minutos)) +
  geom_boxplot() +
  labs(
    title = "Tiempo diario en la plataforma principal, según plataforma",
    x = "Plataforma",
    y = "Minutos al día"
  ) +
  theme_minimal()
```

**Salida de referencia:**

![Diagrama de caja por plataforma](modulo_7_graficas/04_caja_plataforma.png)

## Cómo leer un diagrama de caja

Un diagrama de caja resume la distribución de una variable numérica mediante la mediana, los cuartiles y los valores extremos no considerados atípicos. Es especialmente útil para comparar grupos porque permite observar, en una sola gráfica, tanto la posición central como la dispersión de los datos.

- **Mediana (Q2):** es la línea que aparece dentro de la caja. Divide los datos ordenados en dos mitades: aproximadamente la mitad de las observaciones queda por debajo y la otra mitad por encima. No es necesariamente el promedio.
- **Primer cuartil (Q1):** corresponde al valor por debajo del cual se encuentra aproximadamente el 25 % de las observaciones.
- **Tercer cuartil (Q3):** corresponde al valor por debajo del cual se encuentra aproximadamente el 75 % de las observaciones.
- **Caja:** se extiende desde Q1 hasta Q3. Contiene el 50 % central de los datos.
- **Rango intercuartílico (RIC o IQR):** es la distancia entre Q3 y Q1. Se calcula como `Q3 - Q1` y mide la dispersión del 50 % central de las observaciones. Una caja más alta (o más larga, según la orientación) indica mayor dispersión en ese tramo central.
- **Bigotes:** se extienden desde la caja hasta los valores más alejados que todavía se encuentran dentro de los límites establecidos por el criterio de Tukey. Por eso, no necesariamente llegan al mínimo y al máximo de todos los datos.
- **Puntos fuera de los bigotes:** se representan individualmente y se consideran posibles valores atípicos según ese criterio. No significa automáticamente que sean errores; deben revisarse en el contexto de la investigación.

En el criterio habitual de Tukey, se consideran como límites:

$$
Límite\ inferior = Q1 - 1.5 \times RIC
$$

$$
Límite\ superior = Q3 + 1.5 \times RIC
$$

Los bigotes llegan hasta las observaciones más extremas que permanecen dentro de esos límites. Las observaciones que quedan fuera se dibujan como puntos. En `geom_boxplot()`, este es el criterio predeterminado.

## Interpretación de la gráfica de este ejemplo

En nuestros datos, los valores se distribuyen de la siguiente manera:

| Plataforma | Número de personas | Mediana (minutos) | Q1 | Q3 | RIC |
|---|---:|---:|---:|---:|---:|
| Instagram | 8 | 115 | 98.75 | 132.5 | 33.75 |
| TikTok | 7 | 190 | 175 | 205 | 30 |
| YouTube | 5 | 70 | 60 | 75 | 15 |

La mediana más alta corresponde a TikTok (190 minutos), seguida de Instagram (115) y YouTube (70). Esto indica que, en esta muestra ficticia, el valor central del tiempo diario reportado es mayor entre quienes señalaron TikTok como su plataforma principal.

La caja de Instagram es ligeramente más amplia que la de TikTok (RIC de 33.75 frente a 30 minutos), por lo que el 50 % central de los tiempos presenta una dispersión algo mayor en Instagram. YouTube tiene el RIC más pequeño (15 minutos), es decir, sus valores centrales están más concentrados. No debemos confundir el tamaño de la caja con el rango total: la caja representa solamente el 50 % central de los datos.

## Explorar opciones visuales en los diagramas de caja

Podemos colorear las cajas según el grupo. En este ejemplo, cada plataforma recibe un color diferente:

```r
ggplot(encuesta, aes(x = plataforma, y = minutos, fill = plataforma)) +
  geom_boxplot() +
  scale_fill_brewer(palette = "Pastel1") +
  labs(
    title = "Tiempo diario por plataforma",
    x = "Plataforma", y = "Minutos al día", fill = "Plataforma"
  ) +
  theme_classic() +
  theme(legend.position = "none")
```

La leyenda se oculta porque el nombre de cada plataforma ya aparece en el eje X. Para experimentar con colores específicos, podemos sustituir `scale_fill_brewer()` por `scale_fill_manual(values = c("Instagram" = "plum", "TikTok" = "turquoise3", "YouTube" = "tomato"))`.

Algunos argumentos de `geom_boxplot()` permiten modificar elementos de la caja:

```r
geom_boxplot(
  width = 0.6,
  outlier.color = "red",
  outlier.shape = 21,
  outlier.size = 3
)
```

- `width` controla el ancho de las cajas.
- `outlier.color`, `outlier.shape` y `outlier.size` cambian el aspecto de los puntos que el criterio identifica como posibles valores atípicos.
- `varwidth = TRUE` hace que el ancho de cada caja sea proporcional a la raíz cuadrada del tamaño del grupo. Es una opción visual adicional, no una medida de dispersión; debe explicarse para evitar interpretar el ancho como variabilidad.

También podemos cambiar la orientación con `coord_flip()` o probar distintos temas:

```r
ggplot(encuesta, aes(x = plataforma, y = minutos, fill = plataforma)) +
  geom_boxplot(outlier.color = "red", width = 0.55) +
  coord_flip() +
  labs(title = "Tiempo diario por plataforma", x = "Plataforma", y = "Minutos al día") +
  theme_bw() +
  theme(legend.position = "none")
```

Si se asigna `fill` a una variable, `ggplot2` genera una leyenda. Su posición se controla con `theme(legend.position = "bottom")`, `"top"`, `"left"` o `"right"`. Para este ejemplo, como el eje ya identifica los grupos, normalmente conviene ocultarla.

> **Explicación detallada del diagrama de caja**
>
> Una manera didáctica de explicar la caja es ordenar mentalmente los datos de menor a mayor. Después, mostrar que la mediana divide el conjunto en dos partes; los cuartiles dividen la distribución en cuatro partes. La caja va del primer al tercer cuartil y, por tanto, contiene la mitad central de las observaciones. Los bigotes no son necesariamente el mínimo y el máximo: llegan hasta el dato más extremo que no rebasa 1.5 veces el rango intercuartílico desde los cuartiles.
>
> Conviene insistir en tres distinciones:
>
> 1. **Centro no es lo mismo que dispersión.** La mediana indica dónde está el centro de la distribución; el RIC indica qué tan extendida está la mitad central.
> 2. **La caja no muestra todos los datos.** Resume la distribución. Dos grupos pueden tener cajas parecidas y, aun así, diferir en otros aspectos de sus distribuciones.
> 3. **Un valor atípico no es necesariamente un dato incorrecto.** Es una observación alejada de la mayor parte de los datos según una regla estadística. Antes de eliminarlo, hay que verificar si es un error de captura o un valor real.
>
> Para leer esta gráfica concreta, puede preguntarse al grupo: ¿qué plataforma tiene la mediana más alta?, ¿cuál tiene la caja más amplia?, ¿qué significa que la caja de YouTube sea más pequeña? Es importante que respondan usando la variable y sus unidades: minutos al día.
>
> También hay que advertir que los grupos son pequeños (8, 7 y 5 personas). Con tan pocas observaciones, cada dato puede modificar notablemente la mediana y los cuartiles. La gráfica permite describir esta muestra ficticia, pero no sustenta por sí sola conclusiones sobre todas las personas jóvenes.

---

# 7.5. Diagramas de dispersión para explorar relaciones

Cuando queremos estudiar la relación entre dos variables numéricas, podemos utilizar un diagrama de dispersión. Cada punto representa una observación y su posición depende de los valores de las dos variables.

En nuestro ejemplo, podemos explorar si existe alguna relación entre el tiempo dedicado a la plataforma principal y el número de publicaciones realizadas en ella:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  labs(
    title = "Tiempo en la plataforma principal y número de publicaciones",
    x = "Minutos al día",
    y = "Número de publicaciones al día"
  ) +
  theme_minimal()
```

**Salida de referencia:**

![Diagrama de dispersión](modulo_7_graficas/05_dispersion.png)

La posición de los puntos permite observar si existe una tendencia positiva, negativa o si no se aprecia una relación clara entre las variables. Una tendencia positiva significa que, en general, los valores mayores de una variable aparecen junto con valores mayores de la otra. Una tendencia negativa significa que, en general, los valores mayores de una variable aparecen junto con valores menores de la otra.

## Agregar una línea de tendencia con `geom_smooth()`

También podemos agregar una línea de tendencia para facilitar la identificación del patrón general:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Relación entre tiempo y publicaciones",
    x = "Minutos al día",
    y = "Número de publicaciones al día"
  ) +
  theme_minimal()
```

**Salida de referencia:**

![Diagrama de dispersión con línea de tendencia](modulo_7_graficas/06_dispersion_tendencia.png)

El argumento `method = "lm"` indica que se ajuste un modelo lineal (*linear model*). La línea resume la tendencia lineal promedio entre las dos variables. `se = FALSE` indica que no se dibuje la banda de incertidumbre alrededor de la línea; si se omite ese argumento, `geom_smooth()` muestra por defecto una banda de confianza.

## Explorar opciones visuales en los diagramas de dispersión

En un diagrama de dispersión podemos modificar el tamaño, la forma, el color y la transparencia de los puntos. Esto ayuda a distinguir observaciones y grupos, especialmente cuando se superponen:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "steelblue", size = 3, alpha = 0.7) +
  labs(title = "Tiempo y publicaciones", x = "Minutos al día", y = "Publicaciones al día") +
  theme_classic()
```

- `size` cambia el tamaño de los puntos.
- `alpha` controla la transparencia: un valor menor permite ver mejor las zonas donde se acumulan observaciones.
- `shape` cambia el símbolo utilizado para representar los puntos.

También podemos distinguir las plataformas mediante colores y formas:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones, color = plataforma, shape = plataforma)) +
  geom_point(size = 3, alpha = 0.8) +
  scale_color_brewer(palette = "Dark2") +
  labs(
    title = "Tiempo y publicaciones según plataforma",
    x = "Minutos al día", y = "Publicaciones al día",
    color = "Plataforma", shape = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")
```

Cuando el color o la forma se asignan dentro de `aes()`, representan una variable y generan una leyenda. En cambio, `color = "steelblue"` fuera de `aes()` aplica el mismo color a todos los puntos y no genera leyenda.

La recta de tendencia también admite opciones visuales. Podemos elegir su color, grosor y tipo de línea:

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "gray35", size = 2.5) +
  geom_smooth(method = "lm", se = TRUE, color = "firebrick", linewidth = 1) +
  labs(title = "Relación entre tiempo y publicaciones", x = "Minutos al día", y = "Publicaciones al día") +
  theme_light()
```

En este ejemplo, `se = TRUE` muestra la banda de confianza alrededor de la recta; `se = FALSE` la oculta. La banda no es un conjunto de datos ni un intervalo que contenga todos los puntos: representa incertidumbre asociada con la estimación de la tendencia media. En versiones recientes de `ggplot2`, `linewidth` controla el grosor de la línea.

Puedes probar `theme_minimal()`, `theme_classic()`, `theme_bw()` y `theme_light()`. Para colocar la leyenda abajo, arriba o a los lados utiliza `theme(legend.position = "bottom")`, `"top"`, `"left"` o `"right"`.

### ¿Qué representa la recta `lm`?

La recta de regresión lineal busca representar la tendencia general de los puntos mediante una línea recta. Su ecuación tiene la forma:

$$
\hat{y} = b_0 + b_1 x
$$

Donde:

- $x$ es la variable explicativa, que en nuestro ejemplo corresponde a los minutos al día.
- $\hat{y}$ es el valor estimado de la variable respuesta, es decir, el número de publicaciones al día.
- $b_0$ es el intercepto: el valor estimado de $y$ cuando $x$ vale cero.
- $b_1$ es la pendiente: cuánto cambia, en promedio, el valor estimado de $y$ cuando $x$ aumenta una unidad.

La pendiente es especialmente importante para interpretar la dirección de la relación. Si es positiva, la recta sube de izquierda a derecha; si es negativa, baja; si es cercana a cero, la recta es casi horizontal y la tendencia lineal es débil.

### Interpretación de la recta en nuestros datos

Podemos ajustar el modelo directamente en R:

```r
modelo <- lm(publicaciones ~ minutos, data = encuesta)
summary(modelo)
```

La fórmula `publicaciones ~ minutos` se lee como: explicar o modelar `publicaciones` a partir de `minutos`. Para estos datos ficticios, la recta estimada es aproximadamente:

$$
\widehat{publicaciones} = -1.30 + 0.0481 \times minutos
$$

La pendiente es positiva. En términos prácticos, el modelo estima que por cada minuto adicional, el número esperado de publicaciones aumenta aproximadamente 0.048. Una forma más intuitiva de expresarlo es que por cada 100 minutos adicionales, el modelo estima alrededor de 4.8 publicaciones más al día. Se trata de una tendencia promedio estimada por la recta, no de una regla que se cumpla exactamente para cada persona.

El intercepto es aproximadamente -1.30. Matemáticamente representa el valor estimado de publicaciones cuando los minutos son cero. Sin embargo, en este ejemplo no tiene una interpretación práctica útil: los datos observados van de 50 a 220 minutos, de modo que cero está fuera del rango estudiado. Además, no tendría sentido interpretar un número negativo de publicaciones como una cantidad real.

En este conjunto ficticio, la relación lineal es muy marcada. El coeficiente de determinación ($R^2$) es aproximadamente 0.967. Esto significa que, dentro de este modelo y para estos datos, alrededor del 96.7 % de la variación observada en el número de publicaciones queda asociada con la relación lineal con los minutos. No significa que el tiempo cause el 96.7 % de las publicaciones ni que el modelo sea válido para cualquier población.

> **Explicación detallada de `lm`**
>
> Primero conviene pedir al grupo que observe únicamente la nube de puntos, antes de mostrar la recta. La pregunta inicial puede ser: si avanzamos hacia la derecha (más minutos), ¿los puntos tienden a ubicarse más arriba (más publicaciones) o más abajo? Así identifican visualmente la dirección de la asociación.
>
> Después se agrega `geom_smooth(method = "lm", se = FALSE)`. Explique que la recta no une los puntos ni representa la trayectoria de una persona. Es una línea que resume el patrón general de la nube. El procedimiento de mínimos cuadrados elige la recta que minimiza la suma de los cuadrados de las diferencias verticales entre los valores observados y los valores que la recta estima.
>
> La pendiente se interpreta siempre considerando las unidades. Aquí $x$ está medido en minutos y $y$ en publicaciones por día; por eso, la pendiente 0.0481 representa el cambio estimado en publicaciones por día por cada minuto adicional. Para facilitar la comunicación, se puede multiplicar por 100 y decir: 100 minutos adicionales se asocian con unas 4.8 publicaciones más, según la recta ajustada.
>
> El intercepto no siempre tiene una interpretación sustantiva. Aunque la ecuación lo necesita para ubicar la recta, si $x=0$ está muy lejos de los valores observados, no conviene darle una lectura real. Este ejemplo permite mostrar que no todos los parámetros de una ecuación tienen necesariamente un significado práctico en el contexto estudiado.
>
> El $R^2$ describe qué proporción de la variabilidad de la variable respuesta queda explicada estadísticamente por el modelo lineal en estos datos. No mide causalidad, no indica que las predicciones sean correctas en todos los casos y no demuestra que la relación se mantenga en otra población. En una introducción basta con presentar su interpretación general, sin convertirlo en el centro de la clase.
>
> **Precaución fundamental:** una asociación no demuestra causalidad. No podemos concluir que pasar más tiempo en una plataforma provoque publicar más. Podrían intervenir otras variables (por ejemplo, edad, hábitos, tipo de uso o actividad de cada persona), y estos datos son ficticios. La recta describe una asociación construida en este conjunto de datos; no demuestra un mecanismo causal.

### Colores predefinidos en R

scale_fill_manual(values = c("#8795E8", "#FF6AD5"))

Existen diferentes formas de especificar un color en R:

    Usando números del 1 al 8, e.g. col = 1
    Especificando el nombre del color, e.g. col = "blue"
    El valor HEX del color, e.g. col = "#0000FF"
    El valor RGB, haciendo uso de la función rgb, e.g. col = rgb(0, 0, 1). Esta última función también te permitirá cambiar la transparencia del color en caso de ser necesario, con el argumento alpha, que toma valores desde 0 (completamente transparente) hasta 1.

https://r-charts.com/es/colores/
