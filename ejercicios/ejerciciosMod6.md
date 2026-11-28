  # Actividad integradora: análisis estadístico de condiciones educativas y laborales
  
  ## Objetivo
  
  Analizar un conjunto de datos ficticios sobre las condiciones educativas
  y laborales de un grupo de personas, utilizando las funciones
  estadísticas de R estudiadas en el módulo.
  
  ## 1. Datos
  
  Creamos una base de datos con información de diez personas:
  
  ``` r
  personas <- data.frame(
    edad = c(19, 22, 25, 21, 28, 32, 24, 26, 35, 23),
  
    escolaridad = c(
      "Bachillerato", "Universidad", "Universidad",
      "Bachillerato", "Posgrado", "Universidad",
      "Universidad", "Bachillerato", "Posgrado",
      "Universidad"
    ),
  
    empleo = c(
      "No", "Si", "Si", "No", "Si",
      "Si", "No", "Si", "Si", "No"
    ),
  
    ingreso = c(
      5000, 12000, 15000, 6000, 25000,
      18000, 7000, 14000, 30000, 8000
    )
  )
  ```
  
  ------------------------------------------------------------------------
  
  ## 2. Exploración de los datos
  
  ### Pregunta 1. ¿Cuál es la estructura de la base de datos y qué información contiene?
  
  **Respuesta:**
  
  Utilizamos `str()` para conocer la estructura y `summary()` para obtener
  un resumen de las variables.
  
  ``` r
  str(personas)
  summary(personas)
  ```
  
  La base contiene diez observaciones y cuatro variables:
  
  -   `edad`: edad de las personas.
  -   `escolaridad`: último nivel educativo.
  -   `empleo`: indica si la persona tiene empleo.
  -   `ingreso`: ingreso mensual en pesos.
  
  ### Pregunta 2. ¿Cuál es la población, la muestra y la unidad de observación?
  
  **Respuesta:**
  
  -   **Población:** conjunto de personas cuyas condiciones educativas y
      laborales se desean estudiar.
  -   **Muestra:** las diez personas registradas en la base de datos.
  -   **Unidad de observación:** cada persona.
  
  ### Pregunta 3. ¿Cómo se clasifican las variables según su naturaleza y escala de medición?
  
  **Respuesta:**
  
  | Variable    | Naturaleza   | Escala |
  |-------------|--------------|--------|
  | Edad        | Cuantitativa | Razón  |
  | Escolaridad | Cualitativa  | Ordinal |
  | Empleo      | Cualitativa  | Nominal |
  | Ingreso     | Cuantitativa | Razón  |
  
  ------------------------------------------------------------------------
  
  ## 3. Distribuciones de frecuencias
  
  ### Pregunta 4. ¿Cuál es la distribución de escolaridad de las personas?
  
  **Respuesta:**
  
  Utilizamos `table()` para obtener las frecuencias absolutas y
  `prop.table()` para calcular las frecuencias relativas.
  
  ``` r
  table(personas$escolaridad)
  
  prop.table(table(personas$escolaridad))
  
  prop.table(table(personas$escolaridad)) * 100
  ```
  
  Resultados:
  
  | Escolaridad    | Frecuencia | Porcentaje |
  |----------------|-----------:|-----------:|
  | Bachillerato   | 3          | 30 %       |
  | Universidad    | 5          | 50 %       |
  | Posgrado       | 2          | 20 %       |
  | **Total**      | **10**     | **100 %**  |
  
  La escolaridad más frecuente es Universidad, con el 50 % de las
  observaciones.
  
  ### Pregunta 5. ¿Qué porcentaje de las personas tiene empleo?
  
  **Respuesta:**
  
  ``` r
  table(personas$empleo)
  
  prop.table(table(personas$empleo)) * 100
  ```
  
  Resultados:
  
  | Empleo | Frecuencia | Porcentaje |
  |--------|-----------:|-----------:|
  | Sí     | 6          | 60 %       |
  | No     | 4          | 40 %       |
  
  El 60 % de las personas registradas tiene empleo.
  
  ------------------------------------------------------------------------
  
  ## 4. Medidas estadísticas
  
  ### Pregunta 6. ¿Cuál es la edad promedio y cuál es la edad mediana?
  
  **Respuesta:**
  
  ``` r
  mean(personas$edad)
  median(personas$edad)
  ```
  
  Resultados:
  
  -   Media: 25.5 años.
  -   Mediana: 24.5 años.
  
  La edad promedio es de 25.5 años. La mitad de las personas tiene una
  edad menor o igual a 24.5 años y la otra mitad tiene una edad mayor o
  igual a ese valor.
  
  ### Pregunta 7. ¿Cuál es el ingreso promedio y cuál es el ingreso mediano?
  
  **Respuesta:**
  
  ``` r
  mean(personas$ingreso)
  median(personas$ingreso)
  ```
  
  Resultados:
  
  -   Media: \$14,000.
  -   Mediana: \$13,000.
  
  El ingreso promedio es de \$14,000, mientras que el ingreso mediano es
  de \$13,000.
  
  ### Pregunta 8. ¿Qué tanta variabilidad existe en los ingresos?
  
  **Respuesta:**
  
  Calculamos la desviación estándar:
  
  ``` r
  sd(personas$ingreso)
  ```
  
  Resultado aproximado:
  
  ``` text
  8353.31
  ```
  
  La desviación estándar indica que los ingresos presentan una dispersión
  considerable respecto a su media.
  
  ### Pregunta 9. ¿Cómo se distribuyen los ingresos según sus cuartiles?
  
  **Respuesta:**
  
  ``` r
  quantile(personas$ingreso)
  IQR(personas$ingreso)
  ```
  
  Resultados:
  
  | Cuartil | Ingreso |
  |---------|--------:|
  | Q1      | $7,250  |
  | Q2      | $13,000 |
  | Q3      | $17,250 |
  
  El rango intercuartílico es de \$10,000.
  
  Esto significa que el 50 % central de los ingresos se encuentra entre
  \$7,250 y \$17,250.
  
  ------------------------------------------------------------------------
  
  ## 5. Probabilidad
  
  Consideramos los siguientes eventos:
  
  -   A: seleccionar una persona que tiene empleo.
  -   B: seleccionar una persona con estudios universitarios.
  
  Definimos los eventos en R:
  
  ``` r
  A <- personas$empleo == "Si"
  B <- personas$escolaridad == "Universidad"
  ```
  
  ### Pregunta 10. ¿Cuál es la probabilidad de seleccionar una persona que tiene empleo y cuál es la probabilidad de seleccionar una persona con estudios universitarios?
  
  **Respuesta:**
  
  ``` r
  mean(A)
  mean(B)
  ```
  
  Resultados:
  
  -   P(A) = 0.6
  -   P(B) = 0.5
  
  La probabilidad de seleccionar una persona con empleo es del 60 %,
  mientras que la probabilidad de seleccionar una persona con estudios
  universitarios es del 50 %.
  
  ### Pregunta 11. ¿Cuál es la probabilidad de que una persona tenga empleo y estudios universitarios simultáneamente?
  
  **Respuesta:**
  
  ``` r
  mean(A & B)
  ```
  
  Resultado:
  
  ``` text
  0.3
  ```
  
  La probabilidad es del 30 %.
  
  ### Pregunta 12. ¿Cuál es la probabilidad de que una persona tenga empleo o estudios universitarios?
  
  **Respuesta:**
  
  ``` r
  mean(A | B)
  ```
  
  Resultado:
  
  ``` text
  0.8
  ```
  
  La probabilidad es del 80 %.
  
  ### Pregunta 13. ¿Cuál es la probabilidad de seleccionar una persona que no tiene empleo?
  
  **Respuesta:**
  
  ``` r
  mean(!A)
  ```
  
  Resultado:
  
  ``` text
  0.4
  ```
  
  La probabilidad de seleccionar una persona sin empleo es del 40 %.
  
  ### Pregunta 14. ¿Los eventos A y B son independientes?
  
  **Respuesta:**
  
  Para que dos eventos sean independientes debe cumplirse:
  
  P(A ∩ B) = P(A) × P(B)
  
  Sustituimos los valores obtenidos:
  
  0.3 = 0.6 × 0.5
  
  La igualdad se cumple. Por lo tanto, los eventos son independientes en
  esta muestra.
  
  ------------------------------------------------------------------------
  
  ## 6. Distribución binomial
  
  Supongamos que la probabilidad de que una persona responda
  afirmativamente a una pregunta es de 0.6.
  
  Consideramos una encuesta aplicada a cinco personas.
  
  ### Pregunta 15. ¿Cuál es la probabilidad de obtener exactamente tres respuestas afirmativas?
  
  **Respuesta:**
  
  Utilizamos `dbinom()`:
  
  ``` r
  dbinom(3, size = 5, prob = 0.6)
  ```
  
  Resultado:
  
  ``` text
  0.3456
  ```
  
  La probabilidad de obtener exactamente tres respuestas afirmativas es
  del 34.56 %.
  
  ### Pregunta 16. ¿Cuál es la probabilidad de obtener como máximo tres respuestas afirmativas?
  
  **Respuesta:**
  
  Utilizamos `pbinom()`:
  
  ``` r
  pbinom(3, size = 5, prob = 0.6)
  ```
  
  Resultado:
  
  ``` text
  0.68256
  ```
  
  La probabilidad de obtener tres o menos respuestas afirmativas es del
  68.256 %.
  
  ### Pregunta 17. ¿Qué resultados podemos obtener al simular 100 grupos de cinco personas?
  
  **Respuesta:**
  
  Utilizamos `rbinom()` para generar la simulación:
  
  ``` r
  set.seed(123)
  
  simulacion <- rbinom(
    n = 100,
    size = 5,
    prob = 0.6
  )
  
  table(simulacion)
  ```
  
  Cada observación representa el número de respuestas afirmativas en un
  grupo de cinco personas.
  
  La tabla permite conocer cuántos grupos obtuvieron cero, una, dos, tres,
  cuatro o cinco respuestas afirmativas.
  
  Los resultados pueden variar si se modifica la semilla aleatoria.
  
  ------------------------------------------------------------------------
  
  ## 7. Conclusión
  
  A partir del análisis podemos describir las características educativas y
  laborales del grupo estudiado, resumir sus ingresos y edades mediante
  medidas estadísticas y calcular probabilidades asociadas con los eventos
  definidos.
  
  También podemos utilizar la distribución binomial para modelar
  situaciones en las que se presentan dos resultados posibles y realizar
  simulaciones para observar su comportamiento.
