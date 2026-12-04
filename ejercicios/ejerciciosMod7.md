# Ejercicios en clase: introducción a `ggplot2`

Estos ejercicios utilizan el objeto `encuesta` creado durante el desarrollo del módulo. Cada ejercicio aparece seguido de su solución y de una explicación para interpretar el resultado.

---

## Ejercicio 1. ¿Qué plataforma se reporta con mayor frecuencia?

### Enunciado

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

### Probemos otras opciones visuales

Las siguientes instrucciones producen variaciones de la misma gráfica. No modifican las frecuencias; cambian la presentación.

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

**Explicación para el profesor:** en los primeros ejemplos, `fill = "steelblue"` establece un color fijo para todas las barras. En el tercer ejemplo, `fill = plataforma` se encuentra dentro de `aes()`: el color representa una variable y, por ello, ggplot2 genera una leyenda. Como las categorías ya están escritas en el eje horizontal, se oculta la leyenda para no repetir información.

---

## Ejercicio 2. ¿Cómo se distribuyen las edades?

### Enunciado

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

**Explicación para el profesor:** `bins` indica en cuántos intervalos se divide el rango de los datos. Con pocos intervalos, la distribución se resume y se pierde detalle. Con más intervalos, las barras se hacen más estrechas y pueden apreciarse diferencias más pequeñas, aunque también puede resultar más difícil identificar el patrón general. No existe un número de intervalos que sea siempre correcto: conviene probar alternativas y elegir una representación que permita leer la distribución sin ocultar ni exagerar patrones.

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

## Cierre breve

- ¿Qué tema facilita más la lectura?
- ¿Qué combinación de colores permite distinguir mejor los elementos?
- ¿La orientación horizontal ayuda cuando las etiquetas son largas?
- ¿Qué se gana y qué se pierde al aumentar el número de intervalos de un histograma?

La idea central es que la personalización debe ayudar a comunicar los datos. Una gráfica puede tener muchos colores y adornos, pero eso no significa que sea más clara.
