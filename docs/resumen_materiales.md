# Resumen Completo de Materiales — Investigación de Operaciones (CUN - ISD41)

**Docente:** Yeferson Alexis Salamanca Ramírez  
**Propósito:** Consolidar los puntos principales de todas las guías semanales (`G1`–`G7`), presentaciones, talleres temáticos y sesiones sincrónicas para seleccionar y aplicar los temas pertinentes en la solución del **ACA (Proyecto Final)**.

---

## 1. Mapa General de Archivos en la Carpeta

> [!IMPORTANT]
> Los archivos `G*.pdf` y `G* (1).pdf` **NO son duplicados**: cada unidad tiene una **Guía formal de lectura** y una **Presentación en diapositivas**. Además, **`G4 (1).pdf` corresponde en realidad a la presentación de la Unidad 3** (Sistemas de Ecuaciones Lineales), no a la Unidad 4.

| Semana / Unidad | Archivo(s) Institucionales (`G*`) | Archivo(s) del Docente / Talleres | Tema Principal |
| :--- | :--- | :--- | :--- |
| **Unidad 1** | `G1.pdf` (Presentación, 10 p.)<br>`G1 (1).pdf` (Guía formal, 2 p.) | `Programación Lineal - Guía Taller 1.pdf` (20 diap.)<br>`1 TEMA 1 INTRODUCCIÓN.pdf` (Taller 1, 3 p.) | Conceptos básicos de IO y formulación de modelos de Programación Lineal (PL) |
| **Unidad 2** | `G2.pdf` (Presentación, 11 p.)<br>`G2 (1).pdf` (Guía formal, 4 p.) | `2 El Método Simplex I - Guía Tema 2.pdf` (17 diap.)<br>`2) TALLER TEMA 2,3  METODO SIMPLEX.pdf` (4 p.) | Programación Lineal, Método Gráfico y Método Simplex I (estándar $\le$) |
| **Unidad 3** | `G3.pdf` (Guía formal, 5 p.)<br>`G4 (1).pdf` (Presentación U3, 11 p.) | `3 El Método Simplex II - Guía Tema 3.pdf` (22 diap.) | Sistemas de ecuaciones lineales (Gauss-Jordan, Cramer), Método Gráfico, Gran M ($\ge$) y MATLAB `linprog` |
| **Unidad 4** | `G4.pdf` (Guía formal, 6 p.) | *(Integrado en Guías Tema 2 y 3 del docente)* | Método Simplex Estándar y Método de Penalización (Gran M) |
| **Unidad 5** | `G5.pdf` (Guía formal, 4 p.)<br>`G5 (1).pdf` (Presentación, 11 p.) | — | Análisis de Sensibilidad (precios duales/sombra, costos reducidos, rangos permisibles) |
| **Unidad 6** | `G6.pdf` (Guía formal, 3 p.)<br>`G6 (1).pdf` (Presentación, 11 p.) | — | Herramientas informáticas de IO (Excel Solver, PHPSimplex, LINDO, CPLEX, Gurobi, AMPL/GAMS) |
| **Unidad 7** | `G7.pdf` (Guía formal, 3 p.)<br>`G7 (1).pdf` (Presentación, 11 p.) | — | Conceptos de Grafos, Redes, Camino Más Corto (Dijkstra), Flujo Máximo, AEM (Prim/Kruskal) y Flujos de Procesos |
| **Sesiones** | — | `2026_11_27 ... Transcript.txt`<br>`2026_12_04 ... Transcript.txt`<br>`2026_12_11 ... Transcript.txt` | Clases sincrónicas 1, 2 y 3: reglas del ACA, inscripción de grupos, PL, Simplex, Gráfico, Gran M y MATLAB |

---

## 2. Resumen por Semana / Unidad (Guías `G1` a `G7`)

### Unidad 1: Conceptos Básicos de Investigación de Operaciones (`G1.pdf` y `G1 (1).pdf`)
* **`G1.pdf`** (Presentación, 10 p.) y **`G1 (1).pdf`** (Guía formal, 2 p.).
* **Conceptos clave:**
  * **Investigación de Operaciones (IO):** Disciplina que aplica métodos científicos y matemáticos para la toma de decisiones óptimas bajo recursos limitados.
  * **Modelado matemático:** Representación de un sistema real mediante variables de decisión, función objetivo (maximizar beneficios o minimizar costos) y restricciones (recursos, capacidad, demanda).
  * **Áreas de aplicación:** Planificación de producción, cadena de suministro, asignación de personal/turnos, diseño de redes (transporte/comunicación) y finanzas.
* **Ejemplos clave:**
  * *Fábrica de muebles* (`G1 (1).pdf` incluye la formulación explícita): $\max Z = 50x + 80y$ sujeto a $2x + 3y \le 100$ (mano de obra), $x + 2y \le 60$ (madera), $x, y \ge 0$.
  * *Planificación de rutas:* Nodos y arcos, Problema del Viajante (TSP) y Ruteo de Vehículos (VRP).
* **Uso en el ACA:** Base para el **Marco Teórico** y la **formulación inicial** del problema real (definir claramente variables de decisión, función objetivo y restricciones con no negatividad).

### Unidad 2: Programación Lineal (`G2.pdf` y `G2 (1).pdf`)
* **`G2.pdf`** (Presentación, 11 p.) y **`G2 (1).pdf`** (Guía formal, 4 p.).
* **Conceptos clave:**
  * **Modelo general de PL:**
    $$Z = c_1x_1 + c_2x_2 + \dots + c_nx_n \quad \text{sujeto a } \sum a_{ij}x_j \;(\le, \ge, =)\; b_i, \quad x_j \ge 0$$
  * **Región factible:** Conjunto de soluciones que cumplen todas las restricciones simultáneamente. **Propiedad fundamental:** el óptimo siempre se encuentra en uno de los vértices de la región factible.
  * **Procedimiento del Método Gráfico (para 2 variables):** (1) Identificar variables y no negatividad; (2) escribir $Z$; (3) formular restricciones; (4) hallar interceptos con ejes, determinar semiplanos ($\le$ hacia el origen, $\ge$ hacia afuera), encontrar vértices por intersección de rectas y evaluar $Z$ en cada vértice.
* **Ejemplos clave:**
  * *Maximización (Artesanías):* $\max Z = 15x + 10y$ s.a. $2x + y \le 10$, $x + y \le 6 \Rightarrow$ óptimo en $(4, 2)$ con $Z = \$80$.
  * *Minimización (Transporte):* $\min C = 5x + 4y$ s.a. $x + y \ge 80$, $x \ge 30 \Rightarrow$ óptimo en $(30, 50)$ con $C = \$350$.
* **Uso en el ACA:** Ideal si el proyecto modela 2 variables de decisión (o como verificación visual complementaria al Simplex), permitiendo mostrar gráficas de región factible, interceptos y evaluación de vértices.

### Unidad 3: Solución a Sistemas de Ecuaciones Lineales (`G3.pdf` y `G4 (1).pdf`)
* **`G3.pdf`** (Guía formal, 5 p.) y **`G4 (1).pdf`** (Presentación de Unidad 3, 11 p.).
* **Conceptos clave:**
  * **Tipos de solución:** Única solución (intersección en un punto), infinitas soluciones (coincidentes) o sin solución (paralelas).
  * **Eliminación de Gauss-Jordan:** Construir la matriz aumentada $[A \mid b]$ y aplicar operaciones elementales por filas hasta obtener la matriz identidad a la izquierda y leer las soluciones directamente en la última columna.
  * **Regla de Cramer (Determinantes):** Para sistemas cuadrados con determinante $D \neq 0$:
    $$x = \frac{D_x}{D}, \qquad y = \frac{D_y}{D}, \qquad z = \frac{D_z}{D}$$
* **Ejemplo clave:** Sistema $3 \times 3$ resuelto por ambos métodos ($D = -6$, $x = 0$, $y = 7/3$, $z = 5/3$).
* **Uso en el ACA:** Motor algebraico para calcular exactamente los vértices (intersecciones de restricciones) y sustento matemático de las operaciones de fila del Método Simplex.

### Unidad 4: Método Simplex (`G4.pdf`)
* **`G4.pdf`** (Guía formal, 6 p.).
* **Conceptos clave:**
  * Algoritmo iterativo (Dantzig, 1947) que recorre Soluciones Básicas Factibles (vértices) para resolver modelos de PL con **2 o más variables**.
  * **Tipos de variables auxiliares:**
    * *Holgura ($S_i \ge 0$):* Se **suma** en restricciones $\le$ (representa recurso sobrante/ocioso).
    * *Exceso ($E_i \ge 0$):* Se **resta** en restricciones $\ge$ (excedente sobre el mínimo).
    * *Artificiales ($A_i \ge 0$):* Se **suma** en restricciones $\ge$ o $=$ para construir la base inicial; deben salir de la base.
  * **Simplex Estándar (Max con $\le$):** Igualar $Z$ a cero ($Z - c_1x_1 - c_2x_2 = 0$), elegir columna pivote (más negativo en fila $Z$), fila pivote (menor cociente positivo $\text{RHS} / a_{ij}$), pivotear por Gauss-Jordan hasta que toda la fila $Z$ sea $\ge 0$.
  * **Método de la Gran M (para $\ge$ o $=$):** Penalizar las variables artificiales en $Z$ ($+MA_i$ en minimización, $-MA_i$ en maximización).
* **Ejemplos clave:**
  * *Maximización de producción:* $\max Z = 3X_1 + 4X_2$ s.a. $X_1 + 2X_2 \le 80$, $2X_1 + X_2 \le 60 \Rightarrow X_1 = 40/3$, $X_2 = 100/3$, $Z = 520/3$.
  * *Minimización de costos nutricionales (Gran M):* $\min C = 2X_1 + 3X_2$ s.a. $X_1 + X_2 \ge 100$, $2X_1 + X_2 \ge 50$, $X_1 \le 80$. *(Nota: la guía omite iteraciones intermedias y sugiere $(50, 50)$ con $C=250$, pero el óptimo real del modelo es $(80, 20)$ con $C=220$).*
* **Uso en el ACA:** Método central para resolver problemas reales con 2, 3 o más variables y restricciones mixtas, permitiendo además analizar **cuellos de botella** ($S_i = 0$) y **capacidad ociosa** ($S_i > 0$).

### Unidad 5: Análisis de Sensibilidad (`G5.pdf` y `G5 (1).pdf`)
* **`G5.pdf`** (Guía formal, 4 p.) y **`G5 (1).pdf`** (Presentación, 11 p.).
* **Conceptos clave:**
  * **Definición:** Análisis post-óptimo que evalúa qué tan robusta es la solución óptima ante cambios en los parámetros del modelo: coeficientes de $Z$ ($C_j$), lados derechos (RHS, $b_i$) y coeficientes tecnológicos ($a_{ij}$).
  * **Costo Reducido (Reduced Cost):** En una variable no básica (VNB), indica cuánto debería mejorar su ganancia (o bajar su costo) para que convenga incluirla en la solución óptima.
  * **Precio Dual / Precio Sombra:** Coeficiente de la variable de holgura en la fila $Z$ óptima; mide cuánto mejora $Z$ por cada unidad adicional de un recurso (dentro de su rango permisible).
  * **Condiciones matemáticas:**
    * *Optimalidad ante cambios en $C_j$:* $C_j - (C_B B^{-1})P_j \ge 0$ (maximización).
    * *Factibilidad ante cambios en RHS ($b'$):* $B^{-1}b' \ge 0$.
* **Ejemplo clave:** Retoma $\max Z = 3X_1 + 4X_2$: precio dual de mano de obra $= \$5/3$ por hora (rentable pagar hasta $\$1{,}67$/h extra) y materia prima $= \$2/3$ por unidad.
* **Uso en el ACA:** **Diferenciador de alto nivel** para el apartado de *Análisis de Resultados y Toma de Decisiones*: permite justificar en qué recurso cuello de botella invertir primero, cuánto máximo pagar por unidad adicional y qué margen de variación soportan los precios/costos antes de cambiar el plan óptimo.

### Unidad 6: Herramientas Informáticas Aplicadas a la IO (`G6.pdf` y `G6 (1).pdf`)
* **`G6.pdf`** (Guía formal, 3 p.) y **`G6 (1).pdf`** (Presentación, 11 p.).
* **Conceptos clave:**
  * **Categorías:** Software de optimización (Excel Solver, LINDO, CPLEX, Gurobi), Lenguajes de Modelado Algebraico / AML (AMPL, GAMS), Resolutor (Solver), Interfaz (GUI) y Reportes de Solución y Sensibilidad.
  * **Excel Solver (`Simplex LP`):** Flujo en 5 pasos (celdas de variables → fórmula objetivo → fórmulas de restricciones → `Datos > Solver` con método `Simplex LP` → generar informes de *Respuesta*, *Sensibilidad* y *Límites*).
  * **PHPSimplex:** Herramienta web gratuita didáctica que muestra las tablas e iteraciones paso a paso (Simplex estándar, Gran M y Dos Fases).
  * **LINDO:** Software comercial escalable para PL, programación entera, cuadrática y no lineal.
  * **Dominios de aplicación (`G6 (1).pdf`, diap. 10):** Logística (rutas, inventarios, turnos), Manufactura (mezcla de productos, máquinas), Finanzas (portafolios, presupuestos) y Tecnología (proyectos, redes, servidores).
* **Uso en el ACA:** Permite **verificar computacionalmente** los cálculos manuales y generar los **Informes de Respuesta y Sensibilidad** en Excel Solver (y/o tablas paso a paso en PHPSimplex) sin errores aritméticos.

### Unidad 7: Conceptos de Grafos (`G7.pdf` y `G7 (1).pdf`)
* **`G7.pdf`** (Guía formal, 3 p.) y **`G7 (1).pdf`** (Presentación, 11 p.).
* **Conceptos clave:**
  * **Elementos:** Vértices (nodos), aristas (enlaces), digrafos (dirigidos), grafos no dirigidos, pesos/costos, caminos, ciclos, conectividad, árboles ($n-1$ aristas sin ciclos) y redes (con capacidades, nodo fuente y sumidero).
  * **Problemas clásicos y algoritmos:**
    * *Camino Más Corto:* Algoritmo de **Dijkstra** (ej. rutas GPS, logística).
    * *Flujo Máximo:* Maximizar el flujo fuente $\to$ sumidero respetando capacidades (ej. redes de agua, datos, distribución).
    * *Árbol de Expansión Mínima (AEM):* Conectar todos los nodos al mínimo costo sin ciclos mediante **Prim** o **Kruskal** (en `G7 (1).pdf`, diap. 8, se detalla Kruskal en 3 pasos: ordenar aristas por costo → añadir si no forma ciclo → parar en $n-1$ aristas).
    * *Flujos de Procesos:* Actividades como nodos y dependencias como aristas; base de **PERT/CPM** (ruta crítica). En `G7 (1).pdf`, diap. 10, se incluye un ejemplo completo de proyecto de software con duraciones y recursos por fase.
* **Uso en el ACA:** Alternativa excelente (o complemento) si el equipo elige un problema de **redes, transporte, cableado/infraestructura o gestión de procesos/proyectos tecnológicos**.

---

## 3. Resumen de Guías Temáticas y Talleres del Docente

Estos 5 documentos fueron elaborados directamente por el docente **Yeferson Salamanca** y reflejan el estilo exacto, la notación y las herramientas que más valora en el curso:

1. **`Programación Lineal - Guía Taller 1.pdf`** (20 diap.) y **`1 TEMA 1 INTRODUCCIÓN.pdf`** (Taller 1, 3 p.):
   * **Ruta de 5 niveles:** Elementos del modelo $\to$ Traducción de restricciones ($\le$: *"como máximo / no superar / disponible"*; $\ge$: *"al menos / como mínimo"*) $\to$ Verificación de factibilidad (si falla una restricción, se descarta) $\to$ **Truco de tabla** (parametrizar recursos por filas para construir restricciones) $\to$ Introducción a **MATLAB** (`disp`, `plot`, `grid on`).
   * **Errores frecuentes a evitar en el ACA:** Confundir $\le$ con $\ge$, evaluar $Z$ en puntos no factibles, omitir $x_1, x_2 \ge 0$, o no indicar explícitamente *Maximizar* / *Minimizar*.
2. **`2 El Método Simplex I - Guía Tema 2.pdf`** (17 diap.) y **`2) TALLER TEMA 2,3  METODO SIMPLEX.pdf`** (4 p.):
   * Forma estándar con variables de holgura ($s_i$), tabla inicial, pivoteo por Gauss-Jordan y criterio de parada en maximización (fila $Z \ge 0$).
   * **Lectura gerencial de la tabla óptima:** Distinguir variables básicas vs. no básicas e interpretar $s_i = 0$ (recurso agotado / cuello de botella) vs. $s_i > 0$ (recurso sobrante).
   * **MATLAB:** Actualización vectorial de filas y gráfica de barras (`bar`) de la evolución de $Z$ por iteración.
3. **`3 El Método Simplex II - Guía Tema 3.pdf`** (22 diap.):
   * **Método Gráfico completo:** Método de los dos puntos (interceptos), punto de prueba para sombreado, vértices y caso aplicado *Startup AeroLab* (drones).
   * **Método de la Gran M para Minimización con $\ge$:** Restar exceso ($-e_i$) y sumar artificial ($+A_i$), penalizar con $+MA_i$ (regla práctica del docente: $M = 100$ o 100 veces el mayor coeficiente), evaluar fila $Z_j - C_j$ (entra el **más positivo**, para cuando todos son $\le 0$).
   * **MATLAB profesional (`linprog`):** Código listo para sombrear región factible (`fill`) y resolver PL con `linprog(f, A, b, [], [], lb, [], opts)` usando `'dual-simplex'` (recordando pasar `-f` y leer `-fval` al maximizar).

---

## 4. Puntos Clave de las 3 Sesiones Sincrónicas

### Sesión 1 (27 de noviembre de 2026)
* **Peso del ACA:** Representa aproximadamente el **60% de la asignatura**. El docente enfatizó: *"lo que está escrito, escrito está y yo me rijo por lo que está escrito"*.
* **Datos reales y verificables:** El profesor verificará directamente las fuentes. **Usar datos inventados implica 0.0** en el criterio de planteamiento, metodología y datos (1.5 pts).
* **Parametrización en tablas:** Alfonso Galeano consultó si conviene parametrizar los datos del proyecto en una tabla como la de clase y el docente confirmó que **sí**.
* **Conclusiones sin IA:** El docente revisará especialmente que las conclusiones sean 100% redactadas por los estudiantes.
* **Formato y video:** Entrega estrictamente en **PDF** (Word penaliza -2.0), normas **APA 7.ª edición**, video de **3 a 5 minutos** con todos los rostros visibles y **sin leer**.

### Sesión 2 (4 de diciembre de 2026)
* **Misma ficha obligatoria:** Todos los integrantes del equipo deben pertenecer a la **misma ficha**.
* **Eliminación de "Grupos ACA" en Moodle:** Se eliminó el módulo de grupos de Moodle por problemas logísticos; los equipos se organizan directamente y se inscriben en la hoja en la nube.
* **Temas técnicos:** Desarrollo completo de Simplex I y primeros pasos en scripts `.m` de MATLAB.

### Sesión 3 (11 de diciembre de 2026)
* **Inscripción oficial de grupos (Tema 7):**
  * Tamaño flexibilizado a **mínimo 3, máximo 4 estudiantes** (G01 tiene 4 integrantes, cumple tanto el PDF como la sesión).
  * **Solo el líder** llena la hoja en la nube con nombres completos y correos institucionales exactos sin espacios, verificando que pase a estado **Completo**.
  * **Fecha límite de inscripción:** **16 de diciembre** (pasada la fecha queda solo lectura y los no inscritos se asumen individuales con techo de 3.5).
  * **Guardar el código de grupo (`G01`):** El docente indicó que lo usarán más adelante.
* **Paso a paso manual suma puntos:** El profesor insistió en **no mostrar solo el resultado final**. Mostrar puntos de corte, gráfica manual/verificada en GeoGebra, tablas Simplex/Gran M e interpretación gerencial demuestra dominio real del tema.
* **Herramientas mencionadas en clase:** MATLAB, GeoGebra Online y Excel (anunciado para la Sesión 4).

---

## 5. Matriz de Selección de Temas para el ACA

No es obligatorio aplicar *todos* los temas del curso, sino los pertinentes al caso real elegido. La siguiente matriz ayuda a decidir el paquete metodológico óptimo para **G01**:

| Enfoque del Problema Real | Unidades que Aplica | Métodos y Herramientas Recomendadas | Valor Agregado para Nota 5.0 |
| :--- | :--- | :--- | :--- |
| **Opción A (Más sólida y alineada con el docente): Optimización de Producción, Costos o Asignación de Recursos** | U1, U2, U3, U4, U5, U6 | Parametrización en tabla + Modelo PL + Método Gráfico (si 2 vars) + **Simplex Estándar o Gran M paso a paso** + **Análisis de Sensibilidad** (precios sombra/holguras) + Validación en **Excel Solver / MATLAB (`linprog`) / GeoGebra** | Cubre 6 de las 7 unidades, demuestra procedimiento manual paso a paso (muy valorado por el docente) y entrega recomendaciones gerenciales cuantitativas. |
| **Opción B: Optimización de Rutas, Red o Proyecto Tecnológico** | U1, U6, U7 | Modelado de Grafo/Red con datos reales (distancias/tiempos/costos reales de Google Maps o cotizaciones) + **Dijkstra** (camino más corto) o **Kruskal/Prim** (AEM) o **Flujo Máximo** + verificación computacional | Muy visual para el video de sustentación (mapas/grafos); excelente si el caso real es logístico, de telecomunicaciones o de infraestructura. |
