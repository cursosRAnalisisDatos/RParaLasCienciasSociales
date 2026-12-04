
# Ejercicios módulo 7. Actividad integradora y ejercicios propuestos

A partir de la base `encuesta`, realiza los siguientes ejercicios. En cada caso, construye la gráfica solicitada, agrega un título y etiquetas descriptivas, y escribe una interpretación breve.

## Ejercicio 1. Frecuencias de categorías

Construye una gráfica de barras para la variable `plataforma`.

- ¿Qué plataforma aparece con mayor frecuencia?
- ¿Cuál aparece con menor frecuencia?
- ¿Qué conclusión puedes comunicar a partir de la gráfica?

## Ejercicio 2. Distribución de una variable numérica

Construye un histograma para la variable `edad`.

- Modifica el argumento `bins` y compara los resultados.
- ¿En qué intervalos se concentran más observaciones?
- ¿Qué información aporta el histograma?

## Ejercicio 3. Comparación entre grupos

Utiliza un diagrama de caja para comparar el tiempo dedicado a redes sociales (`minutos`) según la plataforma.

- ¿En qué plataforma se observa una mediana mayor?
- ¿En cuál se aprecia mayor dispersión del 50 % central?
- ¿Qué precauciones deben considerarse al comparar grupos con pocas observaciones?

## Ejercicio 4. Relación entre variables

Construye un diagrama de dispersión para explorar la relación entre `minutos` y `publicaciones`. Después agrega una línea de tendencia con `geom_smooth(method = "lm", se = FALSE)`.

- Describe el patrón que observas.
- ¿La pendiente es positiva o negativa?
- ¿La gráfica permite afirmar que pasar más tiempo en redes sociales provoca publicar más? Justifica tu respuesta.

## Ejercicio 5. Actividad integradora

Elige una pregunta que pueda responderse con las variables de la base de datos. Algunas posibilidades son:

- ¿Cuál es la preocupación más frecuente entre las personas encuestadas?
- ¿Cómo se distribuye el tiempo dedicado a la plataforma principal?
- ¿Existen diferencias en el tiempo reportado según la plataforma?
- ¿Se observa alguna relación entre el tiempo en redes y el número de publicaciones?

Presenta:

1. La pregunta de análisis.
2. La gráfica que consideres más adecuada.
3. Un título y etiquetas descriptivas.
4. Una interpretación breve de los resultados.

---

# 7.7. Soluciones y notas de interpretación para el profesor

Las siguientes soluciones son una guía de referencia. En el ejercicio integrador pueden existir distintas respuestas correctas, siempre que la gráfica elegida corresponda a la pregunta y la interpretación sea consistente con los datos.

## Solución del ejercicio 1. Frecuencias de plataformas

```r
ggplot(encuesta, aes(x = plataforma)) +
  geom_bar(fill = "steelblue") +
  labs(
    title = "Frecuencia de la plataforma principal",
    x = "Plataforma",
    y = "Número de personas"
  ) +
  theme_minimal()
```

**Resultado esperado:** Instagram aparece 8 veces, TikTok 7 veces y YouTube 5 veces. Instagram es la categoría más frecuente y YouTube la menos frecuente.

**Interpretación sugerida:** En esta muestra ficticia, Instagram es la plataforma principal más reportada, seguida de TikTok y YouTube. La diferencia entre Instagram y TikTok es de una persona. No debe afirmarse que Instagram es la plataforma más utilizada por toda la población juvenil, porque la base es pequeña y ficticia.

## Solución del ejercicio 2. Histograma de edades

```r
ggplot(encuesta, aes(x = edad)) +
  geom_histogram(bins = 5, fill = "steelblue", color = "white") +
  labs(
    title = "Distribución de las edades",
    x = "Edad (años)",
    y = "Frecuencia"
  ) +
  theme_minimal()
```

**Resultado esperado:** Las edades van de 19 a 28 años. La mayor parte de las observaciones se concentra en los primeros años de la veintena; la distribución debe describirse a partir de los intervalos que genere el número de `bins` seleccionado.

**Explicación:** `bins = 5` divide el rango de edades en cinco intervalos. Si se aumenta el número de intervalos, las barras se vuelven más estrechas y se muestra mayor detalle; si se reduce, se agrupan más edades y la distribución se ve más resumida. La apariencia y los conteos por barra pueden cambiar al modificar `bins`, por lo que conviene comparar y no interpretar cada barra como una categoría independiente.

Una comprobación sencilla de los valores es:

```r
range(encuesta$edad)
table(encuesta$edad)
```

Las frecuencias por edad son: 19 (2), 20 (2), 21 (3), 22 (3), 23 (2), 24 (2), 25 (2), 26 (2), 27 (1) y 28 (1).

## Solución del ejercicio 3. Diagrama de caja por plataforma

```r
ggplot(encuesta, aes(x = plataforma, y = minutos)) +
  geom_boxplot() +
  labs(
    title = "Tiempo diario según plataforma principal",
    x = "Plataforma",
    y = "Minutos al día"
  ) +
  theme_minimal()
```

**Resultado esperado e interpretación:**

- TikTok presenta la mediana más alta: 190 minutos al día.
- Instagram tiene una mediana de 115 minutos.
- YouTube presenta la mediana más baja: 70 minutos.
- Instagram tiene el RIC más amplio (33.75 minutos), ligeramente mayor que el de TikTok (30). YouTube tiene el RIC menor (15 minutos).

**Explicación detallada:** La mediana permite comparar el valor central de cada grupo sin que unos pocos valores extremos tengan tanta influencia como podrían tener sobre el promedio. El RIC compara la amplitud del 50 % central. En estos datos, el tiempo central de Instagram está algo más disperso; los tiempos centrales de YouTube están más agrupados. No debe decirse que Instagram tiene necesariamente la mayor variabilidad en todos los sentidos: aquí la comparación se refiere específicamente al RIC.

Los tamaños de grupo son pequeños: Instagram tiene 8 casos, TikTok 7 y YouTube 5. Por ello, los resultados son descriptivos y sensibles a cada observación. No se debe generalizar a toda la población.

## Solución del ejercicio 4. Dispersión y modelo lineal

```r
ggplot(encuesta, aes(x = minutos, y = publicaciones)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Tiempo diario y publicaciones",
    x = "Minutos al día",
    y = "Publicaciones al día"
  ) +
  theme_minimal()

modelo <- lm(publicaciones ~ minutos, data = encuesta)
summary(modelo)
```

**Resultado esperado:** Se observa una asociación lineal positiva: los casos con más minutos tienden también a presentar un mayor número de publicaciones. La pendiente estimada es aproximadamente 0.0481 publicaciones por cada minuto adicional, o alrededor de 4.8 publicaciones por cada 100 minutos adicionales. El $R^2$ es aproximadamente 0.967 para estos datos ficticios.

**Interpretación sugerida:** La recta resume una tendencia positiva entre el tiempo diario dedicado a la plataforma principal y el número de publicaciones. Sin embargo, no se puede concluir que aumentar el tiempo provoque un aumento en las publicaciones. El análisis es observacional y no controla otras variables; además, los datos fueron construidos con fines didácticos.

## Solución del ejercicio 5. Actividad integradora

No existe una única solución. Se presentan ejemplos de correspondencia entre pregunta, gráfica e interpretación:

| Pregunta | Gráfica adecuada | Aspecto que debe mencionarse |
|---|---|---|
| ¿Cuál es la preocupación más frecuente? | Barras | Comparar frecuencias de las categorías. |
| ¿Cómo se distribuye la edad o el tiempo? | Histograma | Describir concentración, dispersión y forma de la distribución. |
| ¿Difiere el tiempo según plataforma? | Caja y bigotes | Comparar medianas y RIC, considerando el tamaño de cada grupo. |
| ¿Se relacionan minutos y publicaciones? | Dispersión | Describir dirección y fuerza visual de la asociación, sin afirmar causalidad. |

**Criterio para valorar la respuesta:** la pregunta debe poder responderse con las variables disponibles; la gráfica debe corresponder al tipo de variables; los ejes deben estar identificados con nombre y unidades cuando corresponda; y la interpretación debe describir lo que efectivamente muestran los datos, sin generalizaciones ni afirmaciones causales injustificadas.

---

## Criterios para elegir una gráfica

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
| `lm()` | Ajusta un modelo lineal. |
| `labs()` | Agrega título y etiquetas. |
| `theme_minimal()` | Aplica un tema visual sencillo. |
| `theme_classic()`, `theme_bw()`, `theme_light()` | Cambian el estilo general de la gráfica. |
| `scale_fill_brewer()` / `scale_color_brewer()` | Aplican paletas de colores a variables representadas con relleno o color. |
| `scale_fill_manual()` / `scale_color_manual()` | Permiten elegir colores específicos para las categorías. |
| `coord_flip()` | Intercambia la orientación de los ejes. |
| `theme(legend.position = ...)` | Cambia la posición o visibilidad de la leyenda. |

## Conclusión

Las gráficas permiten explorar los datos, identificar patrones y comunicar resultados de manera visual. La elección de una representación depende del tipo de variables y de la pregunta que se desea responder. Más allá de construir una gráfica, es importante interpretar lo que muestra y considerar las limitaciones de los datos.





