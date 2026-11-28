# Tarea: análisis estadístico de los tiempos de traslado

## Parte I. Especificación de la tarea

### Objetivo

Analizar un conjunto de datos ficticios sobre los traslados de un grupo de estudiantes, utilizando las funciones de estadística descriptiva y probabilidad estudiadas en el módulo.

### Indicaciones generales

1. Realiza todos los cálculos en R.
2. Escribe el código utilizado para responder cada pregunta.
3. Presenta los resultados e interpreta brevemente qué significan en el contexto del problema.
4. Para los cálculos que involucren simulaciones, utiliza `set.seed(123)` para que los resultados puedan reproducirse.
5. No es necesario instalar paquetes adicionales.

## 1. Datos

Una encuesta ficticia registra información de 12 estudiantes sobre su edad, medio de transporte habitual, tiempo de traslado, nivel de satisfacción con el traslado y gasto diario en transporte.

Crea el siguiente conjunto de datos en R:

```r
estudiantes <- data.frame(
  edad = c(19, 21, 22, 20, 24, 23, 26, 21, 25, 22, 27, 20),

  transporte = c(
    "Público", "Público", "Bicicleta", "Público",
    "Automóvil", "Público", "Público", "Bicicleta",
    "Automóvil", "Público", "Público", "Automóvil"
  ),

  minutos = c(45, 35, 20, 50, 25, 40, 25, 18, 30, 42, 60, 28),

  satisfaccion = c(
    "Media", "Alta", "Alta", "Baja",
    "Media", "Media", "Baja", "Alta",
    "Media", "Baja", "Media", "Alta"
  ),

  gasto = c(18, 25, 0, 22, 45, 20, 30, 0, 50, 24, 28, 40)
)
```

Las variables representan:

- `edad`: edad del estudiante, en años.
- `transporte`: medio de transporte habitual.
- `minutos`: duración del traslado de ida, en minutos.
- `satisfaccion`: nivel de satisfacción con el traslado.
- `gasto`: gasto diario en transporte, en pesos.

## 2. Exploración y clasificación de variables

**1.** Utiliza `str()` y `summary()` para explorar el conjunto de datos. ¿Cuántas observaciones y variables contiene? Describe brevemente qué información proporciona cada variable.

**2.** Identifica la población, la muestra y la unidad de observación del estudio.

**3.** Clasifica las cinco variables según su naturaleza (cualitativa o cuantitativa), su tipo cuando corresponda (discreta o continua) y su escala de medición (nominal, ordinal o razón).

## 3. Distribuciones de frecuencias

**4.** Construye una tabla de frecuencias absolutas para la variable `transporte` utilizando `table()`. Calcula también las frecuencias relativas y los porcentajes con `prop.table()`.

**5.** Convierte `satisfaccion` en un factor ordenado con los niveles `Baja`, `Media` y `Alta`. Obtén sus frecuencias y calcula la frecuencia acumulada con `cumsum()`. Explica por qué tiene sentido acumular las categorías en este caso.

## 4. Medidas de tendencia central, dispersión y posición

Trabaja con la variable `minutos`.

**6.** Calcula la media y la mediana del tiempo de traslado. Interpreta ambos resultados.

**7.** Identifica el tiempo de traslado que aparece con mayor frecuencia. Puedes utilizar `table()` y `which.max()`.

**8.** Calcula el mínimo y el máximo con `range()`, el rango, la varianza con `var()` y la desviación estándar con `sd()`.

**9.** Obtén los cuartiles con `quantile()` y calcula el rango intercuartílico con `IQR()`. Interpreta el intervalo comprendido entre el primer y el tercer cuartil.

**10.** Utiliza `summary()` para obtener un resumen de los tiempos de traslado. Compara sus resultados con los cálculos anteriores.

## 5. Probabilidad y eventos

Considera que se selecciona al azar a una persona de las 12 registradas.

Define los eventos:

- **A:** la persona utiliza transporte público.
- **B:** la persona tarda más de 30 minutos en llegar.

**11.** Define los eventos A y B en R como vectores lógicos. Calcula `P(A)` y `P(B)`.

**12.** Calcula la probabilidad de que una persona utilice transporte público y tarde más de 30 minutos. Utiliza la intersección de eventos (`&`).

**13.** Calcula la probabilidad de que una persona utilice transporte público o tarde más de 30 minutos. Utiliza la unión de eventos (`|`).

**14.** Calcula la probabilidad de que una persona no utilice transporte público. Utiliza el complemento (`!`).

**15.** Determina si A y B son independientes. Comprueba si se cumple la igualdad:

$$
P(A \cap B) = P(A) \times P(B)
$$

Explica tu conclusión en el contexto de los datos.

## 6. Distribución binomial

Supongamos que, en una encuesta más amplia, la probabilidad de que un estudiante utilice transporte público es de 0.4. Se seleccionan seis estudiantes de manera independiente.

**16.** Calcula la probabilidad de que exactamente dos de los seis estudiantes utilicen transporte público. Utiliza `dbinom()`.

**17.** Calcula la probabilidad de que como máximo dos de los seis estudiantes utilicen transporte público. Utiliza `pbinom()`.

**18.** Simula 100 grupos de seis estudiantes y registra cuántos utilizan transporte público en cada grupo. Utiliza `rbinom()` y `set.seed(123)`. Presenta una tabla de frecuencias de los resultados e interpreta qué representa cada valor.

## 7. Distribución normal

Para este apartado, supongamos que los tiempos de traslado de una población de estudiantes pueden modelarse mediante una distribución normal con media de 35 minutos y desviación estándar de 10 minutos.

**19.** Calcula la probabilidad de que un estudiante tarde 45 minutos o menos en llegar. Utiliza `pnorm()`.

**20.** Calcula la probabilidad de que el tiempo de traslado se encuentre entre 25 y 45 minutos. Utiliza `pnorm()`.

**21.** Calcula el tiempo de traslado que corresponde al percentil 90. Utiliza `qnorm()`.

**22.** Genera 100 tiempos de traslado simulados con `rnorm()`, utilizando una media de 35 y una desviación estándar de 10. Establece la semilla con `set.seed(123)`. Calcula la media y la desviación estándar de los datos simulados y compáralas con los parámetros utilizados.

## 8. Conclusión

**23.** Redacta una conclusión breve en la que resumas tres hallazgos del análisis. Distingue entre los resultados obtenidos a partir de los 12 registros y los ejercicios que se realizaron suponiendo distribuciones teóricas.

---

# Parte II. Respuestas y solución de referencia

> Esta sección está destinada a la revisión docente. Los resultados numéricos se obtienen con las funciones de R indicadas. Las simulaciones son reproducibles al utilizar la semilla especificada.

## 1. Exploración y clasificación de variables

### Respuesta 1

```r
str(estudiantes)
summary(estudiantes)
```

La base contiene **12 observaciones y 5 variables**:

- `edad`: edad de cada estudiante.
- `transporte`: medio de transporte habitual.
- `minutos`: duración del traslado.
- `satisfaccion`: nivel de satisfacción.
- `gasto`: gasto diario en transporte.

`str()` muestra la estructura, el tipo de almacenamiento y los valores de las variables. `summary()` presenta un resumen descriptivo; para variables numéricas incluye mínimo, cuartiles, mediana, media y máximo, y para variables categóricas muestra sus frecuencias.

### Respuesta 2

- **Población:** estudiantes cuyas características de traslado se desean estudiar.
- **Muestra:** los 12 estudiantes incluidos en la base de datos.
- **Unidad de observación:** cada estudiante.

### Respuesta 3

| Variable | Naturaleza | Tipo | Escala |
|---|---|---|---|
| Edad | Cuantitativa | Discreta en los datos registrados | Razón |
| Transporte | Cualitativa | No aplica | Nominal |
| Minutos | Cuantitativa | Continua | Razón |
| Satisfacción | Cualitativa | No aplica | Ordinal |
| Gasto | Cuantitativa | Discreta en los valores registrados | Razón |

La clasificación de edad y gasto como discretas se refiere a la forma en que aparecen registrados en esta base. Conceptualmente, el gasto monetario puede medirse con mayor precisión decimal.

## 2. Distribuciones de frecuencias

### Respuesta 4

```r
frecuencias_transporte <- table(estudiantes$transporte)

frecuencias_transporte
prop.table(frecuencias_transporte)
prop.table(frecuencias_transporte) * 100
```

Resultados:

| Transporte | Frecuencia | Frecuencia relativa | Porcentaje |
|---|---:|---:|---:|
| Automóvil | 3 | 0.2500 | 25.00 % |
| Bicicleta | 2 | 0.1667 | 16.67 % |
| Público | 7 | 0.5833 | 58.33 % |
| **Total** | **12** | **1.0000** | **100.00 %** |

El medio de transporte más frecuente es el transporte público, utilizado por 7 de los 12 estudiantes.

### Respuesta 5

```r
estudiantes$satisfaccion <- factor(
  estudiantes$satisfaccion,
  levels = c("Baja", "Media", "Alta"),
  ordered = TRUE
)

frecuencias_satisfaccion <- table(estudiantes$satisfaccion)

frecuencias_satisfaccion
cumsum(frecuencias_satisfaccion)
```

Resultados:

| Satisfacción | Frecuencia | Frecuencia acumulada |
|---|---:|---:|
| Baja | 3 | 3 |
| Media | 5 | 8 |
| Alta | 4 | 12 |
| **Total** | **12** | **12** |

Tiene sentido calcular la frecuencia acumulada porque las categorías de satisfacción tienen un orden: Baja, Media y Alta. Por ejemplo, 8 estudiantes presentan satisfacción baja o media.

## 3. Medidas de tendencia central, dispersión y posición

### Respuesta 6

```r
mean(estudiantes$minutos)
median(estudiantes$minutos)
```

Resultados:

- **Media:** 34.83 minutos, aproximadamente.
- **Mediana:** 32.5 minutos.

En promedio, los estudiantes tardan aproximadamente 34.83 minutos en trasladarse. La mitad de los tiempos registrados es menor o igual a 32.5 minutos y la otra mitad es mayor o igual a ese valor.

### Respuesta 7

```r
frecuencias_minutos <- table(estudiantes$minutos)

frecuencias_minutos
names(frecuencias_minutos)[which.max(frecuencias_minutos)]
```

El valor que aparece con mayor frecuencia es **25 minutos**, que se registra dos veces. Por tanto, la moda es 25 minutos.

### Respuesta 8

```r
range(estudiantes$minutos)

diff(range(estudiantes$minutos))

var(estudiantes$minutos)

sd(estudiantes$minutos)
```

Resultados:

| Medida | Resultado |
|---|---:|
| Mínimo | 18 |
| Máximo | 60 |
| Rango | 42 |
| Varianza muestral | 164.70 |
| Desviación estándar muestral | 12.83 |

Los tiempos presentan una desviación estándar aproximada de 12.83 minutos respecto a la media. La función `var()` y la función `sd()` calculan medidas muestrales en R.

### Respuesta 9

```r
quantile(estudiantes$minutos)

IQR(estudiantes$minutos)
```

Resultados:

| Medida | Resultado |
|---|---:|
| Mínimo | 18 |
| Q1 (25 %) | 25 |
| Q2 (50 %) | 32.5 |
| Q3 (75 %) | 42.75 |
| Máximo | 60 |
| Rango intercuartílico | 17.75 |

El 50 % central de los tiempos de traslado se encuentra entre 25 y 42.75 minutos. La amplitud de ese intervalo es de 17.75 minutos.

### Respuesta 10

```r
summary(estudiantes$minutos)
```

Resultado:

| Estadístico | Valor |
|---|---:|
| Mínimo | 18 |
| Primer cuartil | 25 |
| Mediana | 32.5 |
| Media | 34.83 |
| Tercer cuartil | 42.75 |
| Máximo | 60 |

`summary()` reúne varias de las medidas calculadas anteriormente: mínimo, cuartiles, mediana, media y máximo.

## 4. Probabilidad y eventos

### Respuesta 11

```r
A <- estudiantes$transporte == "Público"
B <- estudiantes$minutos > 30

mean(A)
mean(B)
```

Resultados:

- `$P(A) = \frac{7}{12} \approx 0.5833$`.
- `$P(B) = \frac{6}{12} = 0.5$`.

La probabilidad de seleccionar a una persona que utiliza transporte público es aproximadamente 58.33 %. La probabilidad de seleccionar a una persona cuyo traslado dura más de 30 minutos es 50 %.

### Respuesta 12

```r
mean(A & B)
```

Resultado:

$$
P(A \cap B) = \frac{6}{12} = 0.5
$$

La probabilidad de que una persona utilice transporte público y tarde más de 30 minutos es 50 %.

### Respuesta 13

```r
mean(A | B)
```

Resultado:

$$
P(A \cup B) = \frac{7}{12} \approx 0.5833
$$

La probabilidad de que una persona utilice transporte público o tarde más de 30 minutos es aproximadamente 58.33 %.

### Respuesta 14

```r
mean(!A)
```

Resultado:

$$
P(A^c) = \frac{5}{12} \approx 0.4167
$$

La probabilidad de seleccionar a una persona que no utiliza transporte público es aproximadamente 41.67 %.

### Respuesta 15

Para que los eventos sean independientes debe cumplirse:

$$
P(A \cap B) = P(A) \times P(B)
$$

Sustituimos:

$$
0.5 \neq 0.5833 \times 0.5
$$

$$
0.5 \neq 0.2917
$$

Por lo tanto, **los eventos no son independientes en estos datos**.

## 5. Distribución binomial

Se considera una distribución binomial con:

- Número de ensayos: $n = 6$.
- Probabilidad de éxito: $p = 0.4$.

### Respuesta 16

```r
dbinom(2, size = 6, prob = 0.4)
```

Resultado:

$$
P(X=2) = 0.31104
$$

La probabilidad de que exactamente dos estudiantes utilicen transporte público es **31.104 %**.

### Respuesta 17

```r
pbinom(2, size = 6, prob = 0.4)
```

Resultado:

$$
P(X \leq 2) = 0.54432
$$

La probabilidad de que como máximo dos estudiantes utilicen transporte público es **54.432 %**.

### Respuesta 18

```r
set.seed(123)

simulacion <- rbinom(
  n = 100,
  size = 6,
  prob = 0.4
)

table(simulacion)
```

Cada valor simulado representa el número de estudiantes que utilizan transporte público en un grupo de seis. La tabla indica cuántos de los 100 grupos simulados obtuvieron cada cantidad de usuarios.

Para calcular la proporción simulada de éxitos por estudiante:

```r
mean(simulacion) / 6
```

Este valor permite comparar la proporción observada en la simulación con la probabilidad teórica de 0.4. La simulación puede presentar variaciones respecto a ese valor.

## 6. Distribución normal

Se considera una distribución normal con media de 35 minutos y desviación estándar de 10 minutos.

### Respuesta 19

```r
pnorm(45, mean = 35, sd = 10)
```

Resultado aproximado:

$$
P(X \leq 45) = 0.8413
$$

La probabilidad de que un estudiante tarde 45 minutos o menos es aproximadamente **84.13 %**.

### Respuesta 20

```r
pnorm(45, mean = 35, sd = 10) -
  pnorm(25, mean = 35, sd = 10)
```

Resultado aproximado:

$$
P(25 \leq X \leq 45) = 0.6827
$$

La probabilidad de que el traslado dure entre 25 y 45 minutos es aproximadamente **68.27 %**.

### Respuesta 21

```r
qnorm(0.90, mean = 35, sd = 10)
```

Resultado aproximado:

$$
X_{0.90} = 47.82
$$

El percentil 90 corresponde aproximadamente a 47.82 minutos. Esto significa que el 90 % de los tiempos de la distribución se encuentra por debajo de ese valor.

### Respuesta 22

```r
set.seed(123)

tiempos_simulados <- rnorm(
  n = 100,
  mean = 35,
  sd = 10
)

mean(tiempos_simulados)
sd(tiempos_simulados)
```

La media de los datos simulados será cercana a 35 y su desviación estándar será cercana a 10, aunque no necesariamente coincidirán exactamente con esos parámetros. Esto ocurre porque se generó una muestra aleatoria de 100 observaciones.

## 7. Conclusión

### Respuesta 23

Una posible conclusión es:

En los 12 registros analizados, el transporte público es el medio más utilizado, con 58.33 % de las observaciones. El tiempo promedio de traslado es de aproximadamente 34.83 minutos, mientras que la mediana es de 32.5 minutos. Además, la mitad de los estudiantes tarda más de 30 minutos en llegar.

En el análisis de eventos, la probabilidad observada de utilizar transporte público y tardar más de 30 minutos es de 50 %. Los ejercicios de distribución binomial y normal, por su parte, se realizaron bajo supuestos teóricos específicos y permiten calcular probabilidades y realizar simulaciones, pero no describen directamente los 12 registros de la encuesta.

---

## Nota para revisión docente

- Las respuestas numéricas de estadística descriptiva corresponden a los 12 registros incluidos en la base.
- `var()` y `sd()` calculan varianza y desviación estándar muestrales.
- `quantile()` utiliza por defecto el método tipo 7 de R.
- Los ejercicios binomial y normal son escenarios teóricos independientes de la muestra de 12 estudiantes.
- En los ejercicios de simulación, los resultados deben reproducirse al ejecutar el código con `set.seed(123)`.
