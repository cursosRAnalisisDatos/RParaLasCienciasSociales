# Ejercicios en clase: introducción a `ggplot2`

Estos ejercicios utilizan el objeto `encuesta` creado durante el desarrollo del módulo. 

---

## Ejercicio 1. ¿Qué plataforma se reporta con mayor frecuencia?
Con la base `encuesta`, construye una gráfica de barras que muestre cuántas personas reportaron cada plataforma como la que utilizan principalmente.

Tu gráfica debe incluir:

1. Un título descriptivo.
2. Etiquetas para los ejes.
3. Un color para las barras.
4. Un tema visual distinto al predeterminado.

Después responde:

- ¿Qué plataforma aparece con mayor frecuencia?
- ¿Cuál aparece con menor frecuencia?
- ¿Qué tan grande es la diferencia entre ambas?

### Respuesta

```r
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "steelblue", color = "white") +
  labs(
    title = "Plataforma principal reportada",
    subtitle = "Número de personas por plataforma",
    x = "Plataforma",
    y = "Número de personas"
  ) +
  theme_minimal()
```

### Interpretación

Las frecuencias de la base son:

| Plataforma | Número de personas |
|---|---:|
| Instagram | 8 |
| TikTok | 7 |
| YouTube | 5 |
| **Total** | **20** |

Instagram es la plataforma que aparece con mayor frecuencia, con 8 personas. YouTube aparece con menor frecuencia, con 5. La diferencia entre ambas es de 3 personas.

Una interpretación adecuada sería:

> En esta muestra ficticia, Instagram es la plataforma principal más reportada, seguida de TikTok y YouTube. Instagram supera a YouTube por tres personas. Estos resultados describen únicamente los 20 registros de la base y no permiten afirmar que Instagram sea la plataforma más utilizada por toda la población juvenil.

### Probando otras opciones visuales
**1. Cambiar el tema**

```r
# Fondo blanco con cuadrícula
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "darkseagreen3") +
  labs(title = "Plataforma principal", x = "Plataforma", y = "Frecuencia") +
  theme_bw()

# Estilo clásico
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "salmon") +
  labs(title = "Plataforma principal", x = "Plataforma", y = "Frecuencia") +
  theme_classic()
```

**2. Cambiar la orientación de las barras**

```r
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "mediumpurple3") +
  coord_flip() +
  labs(title = "Plataforma principal", x = "Plataforma", y = "Frecuencia") +
  theme_minimal()
```

**3. Asignar un color diferente a cada plataforma**

```r
ggplot(encuesta, aes(x = plataforma, fill = plataforma)) +
  geom_bar() +
  scale_fill_brewer(palette = "Set2") +
  labs(
    title = "Plataforma principal",
    x = "Plataforma",
    y = "Número de personas",
    fill = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "none")
```

**Nota:** `fill = "steelblue"` establece un color fijo para todas las barras. En el tercer ejemplo, `fill = plataforma` se encuentra dentro de `aes()`: el color representa una variable y, por ello, ggplot2 genera una leyenda. Como las categorías ya están escritas en el eje horizontal, se oculta la leyenda para no repetir información.

---

## Ejercicio 2. ¿Cómo se distribuyen las edades?
Construye un histograma para la variable `edad`.

Tu gráfica debe incluir:

1. Un título descriptivo.
2. Etiquetas para los ejes.
3. Un color de relleno y un color para los bordes de las barras.
4. Prueba al menos dos valores distintos de `bins`.

Después responde:

- ¿Qué edades aparecen en la base?
- ¿En qué zona se concentran las observaciones?
- ¿Qué cambia cuando modificas `bins`?

### Respuesta

```r
ggplot(encuesta, aes(x = edad)) +
  geom_histogram(
    bins = 5,
    fill = "cornflowerblue",
    color = "white"
  ) +
  labs(
    title = "Distribución de las edades",
    subtitle = "Personas encuestadas",
    x = "Edad (años)",
    y = "Número de personas"
  ) +
  theme_minimal()
```

Para conocer el rango de edades y las frecuencias de cada edad, podemos ejecutar:

```r
range(encuesta$edad)
table(encuesta$edad)
```

### Interpretación

Las edades van de 19 a 28 años. En la base hay una mayor concentración de observaciones entre los 20 y los 26 años. Las edades 21 y 22 aparecen tres veces cada una; las edades 27 y 28 aparecen una vez cada una.

Un histograma agrupa los valores numéricos en intervalos. Por eso, las barras no representan categorías individuales, sino rangos de edades. La altura de cada barra indica cuántas observaciones caen dentro del intervalo correspondiente.

### ¿Qué ocurre al modificar `bins`?

Prueba estos dos ejemplos:

```r
# Menos intervalos: agrupación más general
ggplot(encuesta, aes(x = edad)) +
  geom_histogram(bins = 3, fill = "tomato", color = "white") +
  labs(title = "Edades: 3 intervalos", x = "Edad", y = "Frecuencia") +
  theme_classic()

# Más intervalos: mayor detalle
ggplot(encuesta, aes(x = edad)) +
  geom_histogram(bins = 8, fill = "seagreen3", color = "white") +
  labs(title = "Edades: 8 intervalos", x = "Edad", y = "Frecuencia") +
  theme_classic()
```

**Nota:** `bins` indica en cuántos intervalos se divide el rango de los datos. Con pocos intervalos, la distribución se resume y se pierde detalle. Con más intervalos, las barras se hacen más estrechas y pueden apreciarse diferencias más pequeñas, aunque también puede resultar más difícil identificar el patrón general. No existe un número de intervalos que sea siempre correcto: conviene probar alternativas y elegir una representación que permita leer la distribución sin ocultar ni exagerar patrones.

También puede modificarse el ancho de cada intervalo mediante `binwidth`. Por ejemplo:

```r
ggplot(encuesta, aes(x = edad)) +
  geom_histogram(
    binwidth = 2,
    fill = "goldenrod",
    color = "white"
  ) +
  labs(title = "Distribución de edades", x = "Edad (años)", y = "Frecuencia") +
  theme_light()
```

En este caso, cada intervalo tiene una amplitud de dos años.

---

# Diagramas de caja y de dispersión con `ggplot2`


Estos ejercicios utilizan el objeto `encuesta` creado durante el módulo. 

---

## Ejercicio 3. ¿El tiempo dedicado a las plataformas es diferente?

### Enunciado

Construye un diagrama de caja (`boxplot`) para comparar los minutos diarios dedicados a la plataforma principal (`minutos`) según la plataforma (`plataforma`).

La gráfica debe incluir:

1. Un título descriptivo.
2. Etiquetas para los ejes y la unidad de medida.
3. Un color diferente para cada plataforma.
4. Un tema visual de tu elección.

Después responde:

- ¿Qué plataforma presenta la mediana más alta?
- ¿En qué plataforma se encuentra más disperso el 50 % central de los tiempos?
- ¿Qué información aportan la caja, la línea central y los bigotes?
- ¿Qué precauciones debemos tener al comparar grupos pequeños?

### Respuesta

```r
ggplot(encuesta, aes(x = plataforma, y = minutos, fill = plataforma)) +
  geom_boxplot(width = 0.65, alpha = 0.8) +
  scale_fill_brewer(palette = "Set2") +
  labs(
    title = "Tiempo diario dedicado a la plataforma principal",
    subtitle = "Comparación de la distribución por plataforma",
    x = "Plataforma principal",
    y = "Minutos al día",
    fill = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "none")
```

La leyenda se oculta porque el nombre de cada plataforma ya aparece en el eje horizontal.

### Interpretación de los resultados

Los valores de la base permiten obtener el siguiente resumen:

| Plataforma | Casos | Mediana (minutos) | Primer cuartil | Tercer cuartil | RIC |
|---|---:|---:|---:|---:|---:|
| Instagram | 8 | 115 | 98.75 | 132.50 | 33.75 |
| TikTok | 7 | 190 | 175 | 205 | 30 |
| YouTube | 5 | 70 | 60 | 75 | 15 |

TikTok presenta la mediana más alta: 190 minutos diarios. Instagram tiene una mediana de 115 minutos y YouTube una de 70 minutos.

Instagram presenta el rango intercuartílico (RIC) más amplio: 33.75 minutos. Esto indica que, en esta base, el 50 % central de los tiempos de Instagram está más extendido que el de las otras plataformas. YouTube presenta el RIC más pequeño, de 15 minutos, por lo que sus valores centrales están más agrupados.

### ¿Cómo se lee un diagrama de caja?

- **Línea dentro de la caja:** representa la mediana; la mitad de las observaciones queda por debajo y la otra mitad por encima.
- **Borde inferior de la caja:** representa el primer cuartil (Q1); aproximadamente el 25 % de los datos queda por debajo.
- **Borde superior de la caja:** representa el tercer cuartil (Q3); aproximadamente el 75 % de los datos queda por debajo.
- **Caja:** contiene el 50 % central de las observaciones. Su altura representa el rango intercuartílico: RIC = Q3 - Q1.
- **Bigotes:** se extienden hasta los valores más extremos que no se consideran atípicos según la regla utilizada por el diagrama.
- **Puntos fuera de los bigotes:** pueden representar observaciones atípicas. No significa automáticamente que sean errores; conviene revisar su contexto.

En la interpretación, es importante distinguir entre la mediana y la dispersión. Una mediana más alta indica un valor central mayor; una caja más grande indica mayor dispersión del 50 % central. Son características diferentes.

### Experimenta con la apariencia

**1. Cambiar la orientación**

```r
ggplot(encuesta, aes(x = plataforma, y = minutos, fill = plataforma)) +
  geom_boxplot() +
  coord_flip() +
  scale_fill_brewer(palette = "Pastel1") +
  labs(title = "Tiempo diario por plataforma", x = "Plataforma", y = "Minutos") +
  theme_classic() +
  theme(legend.position = "none")
```

**2. Mostrar los puntos individuales junto con las cajas**

```r
ggplot(encuesta, aes(x = plataforma, y = minutos, fill = plataforma)) +
  geom_boxplot(alpha = 0.5, outlier.shape = NA) +
  geom_jitter(width = 0.08, alpha = 0.7, size = 2) +
  scale_fill_brewer(palette = "Set2") +
  labs(title = "Distribución y observaciones individuales",
       x = "Plataforma", y = "Minutos al día") +
  theme_light() +
  theme(legend.position = "none")
```

En este segundo ejemplo, `geom_jitter()` agrega los registros individuales con un pequeño desplazamiento horizontal para evitar que los puntos se encimen. `outlier.shape = NA` evita dibujar dos veces los valores atípicos: una vez como puntos del diagrama de caja y otra como observaciones individuales.

**Precaución para la interpretación:** los grupos son pequeños (Instagram tiene 8 casos, TikTok 7 y YouTube 5). Las conclusiones describen esta base ficticia y pueden cambiar si se modifica una sola observación. No deben generalizarse a toda la población juvenil.

---

## Ejercicio 4. ¿Existe una relación entre el tiempo y el número de publicaciones?

Construye un diagrama de dispersión para explorar la relación entre:

- `minutos`: minutos diarios dedicados a la plataforma principal.
- `publicaciones`: número de publicaciones realizadas al día en esa plataforma.

Después agrega una recta de regresión lineal con `geom_smooth(method = "lm")`.

Tu gráfica debe incluir:

1. Un título descriptivo.
2. Etiquetas para ambos ejes.
3. Puntos con un tamaño y una transparencia adecuados.
4. Una recta de tendencia que se distinga de los puntos.

Responde:

- ¿La asociación visual parece positiva o negativa?
- ¿Qué representa la recta?
- ¿Cómo se interpreta la pendiente?
- ¿Podemos afirmar que pasar más tiempo en la plataforma provoca publicar más?

### Respuesta

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "steelblue", size = 3, alpha = 0.8) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "firebrick",
    fill = "mistyrose"
  ) +
  labs(
    title = "Tiempo diario y número de publicaciones",
    subtitle = "Relación entre minutos y publicaciones en la plataforma principal",
    x = "Minutos al día",
    y = "Publicaciones al día"
  ) +
  theme_minimal()
```

### Interpretación de la gráfica

La nube de puntos muestra una asociación lineal positiva: en general, las personas que reportan más minutos también tienden a reportar un mayor número de publicaciones. La recta resume la tendencia promedio de los puntos.

La recta estimada para estos datos es aproximadamente:

$$
\widehat{publicaciones} = -1.30 + 0.0481 \times minutos
$$

La pendiente es positiva. Según el modelo, por cada minuto adicional se estiman aproximadamente 0.048 publicaciones más al día. Para comunicarlo de una manera más intuitiva, por cada 100 minutos adicionales, la recta estima alrededor de 4.8 publicaciones más al día.

El intercepto es aproximadamente -1.30. Matemáticamente representa el valor estimado de publicaciones cuando los minutos son cero. Sin embargo, cero está fuera del rango observado en esta base (de 50 a 220 minutos), por lo que no tiene una interpretación práctica útil en este contexto.

El coeficiente de determinación es aproximadamente R² = 0.967. Para estos datos ficticios, esto indica que el modelo lineal da cuenta de alrededor del 96.7 % de la variación observada en el número de publicaciones. No significa que el tiempo cause el 96.7 % de las publicaciones ni garantiza que el patrón se repita en otra población.

### ¿Qué representa `geom_smooth(method = "lm")`?

La recta no une los puntos ni representa el recorrido de una persona. Es un resumen matemático de la tendencia general de la nube. El método `lm` ajusta una recta mediante el procedimiento de mínimos cuadrados: selecciona la recta que minimiza la suma de los cuadrados de las distancias verticales entre los valores observados y los valores estimados por el modelo.

Cuando se utiliza `se = TRUE`, ggplot2 muestra una banda alrededor de la recta que representa el intervalo de confianza de la tendencia estimada. Si se utiliza `se = FALSE`, la banda se oculta y queda únicamente la recta.

### Personaliza la gráfica

**1. Cambiar color, forma y tamaño de los puntos**

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point(color = "darkorange", shape = 17, size = 3) +
  geom_smooth(method = "lm", se = FALSE, color = "navy") +
  labs(title = "Tiempo y publicaciones",
       x = "Minutos al día", y = "Publicaciones al día") +
  theme_classic()
```

**2. Diferenciar los puntos por plataforma**

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones, color = plataforma)) +
  geom_point(size = 3, alpha = 0.85) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_color_brewer(palette = "Set1") +
  labs(
    title = "Tiempo y publicaciones según plataforma",
    x = "Minutos al día",
    y = "Publicaciones al día",
    color = "Plataforma"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")
```

En este caso, el color se asigna mediante `aes(color = plataforma)`, porque representa una variable. Por eso aparece una leyenda. La recta se estima para cada plataforma, ya que `color` está mapeado dentro de `aes()` en la capa general.

**3. Cambiar la posición de la leyenda**

```r
# Debajo de la gráfica
+ theme(legend.position = "bottom")

# Arriba de la gráfica
+ theme(legend.position = "top")

# A la izquierda
+ theme(legend.position = "left")
```

Estos fragmentos se agregan al final de una gráfica completa, antes de ejecutarla.

### Interpretación y precaución

Una interpretación adecuada sería:

> En esta base ficticia se observa una asociación positiva entre los minutos dedicados a la plataforma principal y el número de publicaciones diarias. La recta de regresión resume esta tendencia. Sin embargo, no podemos concluir que pasar más tiempo en la plataforma provoque publicar más, porque la gráfica muestra una asociación y no demuestra causalidad. También podrían intervenir otros factores, como los hábitos de uso o el tipo de actividad de cada persona.

**Nota** pide al grupo que describa primero la nube de puntos sin la recta. Después agrega `geom_smooth(method = "lm")` y pregunta qué aporta la línea. Recalca que la recta resume el patrón general, pero no pasa necesariamente por todos los puntos y no es una predicción exacta para cada persona.

---

## Criterios de revisión.

| Criterio | Qué se espera |
|---|---|
| Elección de la gráfica | El diagrama de caja compara una variable numérica entre grupos; el de dispersión relaciona dos variables numéricas. |
| Código | Se utiliza correctamente `geom_boxplot()`, `geom_point()` y `geom_smooth(method = "lm")`. |
| Presentación | La gráfica tiene título, ejes identificados y opciones visuales legibles. |
| Interpretación | Se describen medianas y RIC en el boxplot; dirección de la asociación y sentido de la pendiente en la dispersión. |
| Cuidado analítico | No se confunde dispersión con asociación ni asociación con causalidad. Se reconocen las limitaciones de una base pequeña y ficticia. |


## Conclusiones

- ¿Qué tema facilita más la lectura?
- ¿Qué combinación de colores permite distinguir mejor los elementos?
- ¿La orientación horizontal ayuda cuando las etiquetas son largas?
- ¿Qué se gana y qué se pierde al aumentar el número de intervalos de un histograma?

La idea central es que la personalización debe ayudar a comunicar los datos. Una gráfica puede tener muchos colores y adornos, pero eso no significa que sea más clara.
