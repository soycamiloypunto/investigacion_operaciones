# Anexos Técnicos y Evidencias Computacionales — Grupo `G01`

[← Volver al README principal](../README.md)

Esta carpeta reúne todos los **archivos medibles, scripts de validación computacional y gráficas en alta resolución** que respaldan el documento principal [ACA_G01_Investigacion_Operaciones_Subia_Silvania.docx](../ACA_G01_Investigacion_Operaciones_Subia_Silvania.docx).

---

## Inventario Rápido de `anexos/`

| Archivo | Tipo | Qué contiene y para qué sirve |
| :--- | :---: | :--- |
| [Anexos_Datos_y_Solver_G01.xlsx](./Anexos_Datos_y_Solver_G01.xlsx) | Excel (`.xlsx`) | 5 hojas con datos oficiales verificables (2024–2026), costos con fórmulas vivas, plantilla lista para **Excel Solver**, tabla de sensibilidad y matriz de grafos. |
| [matlab/modelo_pl_silvania.m](./matlab/modelo_pl_silvania.m) | MATLAB (`.m`) | Resuelve Programación Lineal Base (`linprog` o motor Simplex nativo), escenario Gran M, vértices, precios sombra, rangos permisibles y exporta las Figuras 1 y 2. |
| [matlab/gran_m_silvania.m](./matlab/gran_m_silvania.m) | MATLAB (`.m`) | **Script dedicado al Método de la Gran M paso a paso** ($x_1 \ge 50$, $M = 10.000$): imprime todas las tablas (Inicial ajustada, Iteración 1, Iteración 2 Óptima) y grafica la comparativa vs. Modelo Base. |
| [matlab/grafos_silvania.m](./matlab/grafos_silvania.m) | MATLAB (`.m`) | Modela la red vial real de 8 nodos (Veredas de Silvania → Subia → Bogotá), ejecuta **Dijkstra** y **Kruskal (AEM)** y exporta la Figura 3. |
| [figuras/fig1_metodo_grafico_silvania.png](./figuras/fig1_metodo_grafico_silvania.png) | Imagen (`.png`) | Gráfica de la región factible, restricciones, isoutilidad $Z^*$ y comparación Óptimo Base vs. Gran M. |
| [figuras/fig2_simplex_y_recursos.png](./figuras/fig2_simplex_y_recursos.png) | Imagen (`.png`) | Convergencia de $Z$ en las iteraciones del Simplex y barras de uso vs. holgura (cuellos de botella). |
| [figuras/fig3_grafos_dijkstra_kruskal.png](./figuras/fig3_grafos_dijkstra_kruskal.png) | Imagen (`.png`) | Panel comparativo de la ruta más corta de Dijkstra (62,0 km) y el Árbol de Expansión Mínima de Kruskal (36,0 km). |

---

## 1. Explicación Detallada del Libro de Excel (`Anexos_Datos_y_Solver_G01.xlsx`)

El archivo [Anexos_Datos_y_Solver_G01.xlsx](./Anexos_Datos_y_Solver_G01.xlsx) está organizado en **5 pestañas secuenciales** pensadas para auditar cada cifra del proyecto:

1. **`1_Fuentes_Verificables_24_26`**
   - Contiene los **11 registros oficiales (2024–2026)** con ID (`F01` a `F11`), valor verificado, unidad, año, entidad y **URL directa** (DANE–SIPSA, Corabastos, Agronet/UPRA, Federación Nacional de Cafeteros, SMLMV 2026 MinTrabajo, Peaje Chusacá Vía Sumapaz, Alcaldía de Silvania PDM 2024–2027, DANE ENA, MinTIC y Google Maps).
2. **`2_Costos_y_Margenes`**
   - Calcula de forma automática (mediante fórmulas `SUM` y restas) el costo operativo y la utilidad neta unitaria de cada lote estándar de **5 kg**:
     - **Uchuva orgánica ($x_1$, caja 5 kg):** Venta directa $\$75.000 - \text{Costo } \$40.000 =$ **$\$35.000$ COP** ($c_1 = 35$ miles COP).
     - **Café especial ($x_2$, lote 5 kg = 10 lb):** Venta directa $\$360.000 - \text{Costo } \$260.000 =$ **$\$100.000$ COP** ($c_2 = 100$ miles COP).
3. **`3_Modelo_Excel_Solver`**
   - Contiene las celdas listas para correr **Excel Solver (`Simplex LP`)** tanto para el **Modelo 1 (Base)** como para el **Modelo 2 (Escenario Gran M, $x_1 \ge 50$)** usando fórmulas `SUMPRODUCT` e `IF` para identificar automáticamente los cuellos de botella.
4. **`4_Sensibilidad_y_Decisiones`**
   - Resume los rangos de optimalidad de $c_1 \in [15{,}38;\; 50{,}00]$ y $c_2 \in [70{,}00;\; 227{,}50]$, los precios sombra ($y_1 = 18{,}89$, $y_2 = 0{,}1667$, $y_3 = 0$) y los rangos de factibilidad RHS ($b_1 \in [78{,}46;\; 156{,}82]\text{ h}$, $b_2 \in [3.200;\; 10.400]\text{ mil}$, $b_3 \in [300;\; +\infty)\text{ kg}$).
5. **`5_Grafos_Rutas_Silvania`**
   - Lista las 12 aristas con sus distancias reales en km, qué aristas entran en el **Árbol de Expansión Mínima de Kruskal** (6 aristas = 36,0 km) y las rutas óptimas de **Dijkstra** desde las 7 ubicaciones rurales hasta Bogotá.

### Guía Paso a Paso para Ejecutar Excel Solver (desde cero)
Si nunca has usado Solver en Excel, sigue exactamente estos 5 pasos:

1. **Activar el complemento Solver (solo la primera vez):**
   - Abre Excel → clic en **Archivo** → **Opciones** → **Complementos**.
   - Abajo, en *Administrar: Complementos de Excel*, haz clic en **Ir...**.
   - Marca la casilla **Solver** y pulsa **Aceptar** (aparecerá el botón *Solver* al final de la pestaña **Datos**).
2. **Abrir la plantilla:**
   - Abre [Anexos_Datos_y_Solver_G01.xlsx](./Anexos_Datos_y_Solver_G01.xlsx) y ve a la pestaña **`3_Modelo_Excel_Solver`**.
   - *(Opcional para probar que sí resuelve)*: escribe `0` en las celdas amarillas `C6` y `D6`.
3. **Configurar Solver (Modelo Base):**
   - Ve a **Datos → Solver** y llena los campos así:
     - **Establecer objetivo:** `$E$8` → selecciona **Máx**.
     - **Cambiando las celdas de variables:** `$C$6:$D$6`.
     - **Sujeto a las restricciones:** clic en *Agregar* → Referencia de celda `$E$11:$E$13`, signo `<=`, Restricción `$G$11:$G$13` → *Aceptar*.
     - Marca la casilla **"Convertir variables sin restricciones en no negativas"**.
     - En *Método de resolución* selecciona **`Simplex LP`**.
4. **Resolver y generar reportes oficiales:**
   - Haz clic en **Resolver**. Verás que `C6` cambia a **40**, `D6` a **20** y `E8` a **3.400** (`$3.400.000 COP`).
   - En la ventana de resultados de Solver, selecciona **Respuesta** y **Sensibilidad** (en el recuadro *Informes*) y pulsa **Aceptar**: Excel creará automáticamente dos pestañas con el informe oficial de sensibilidad para validar precios sombra y rangos.
5. **Probar el Escenario 2 (Gran M, $x_1 \ge 50$):**
   - En el segundo bloque de la misma hoja: Objetivo `$E$18` (Máx), Cambiando `$C$17:$D$17`, Restricciones `$E$19:$E$21 <= $G$19:$G$21` y `$E$22 >= $G$22`, método `Simplex LP`. Resultado: `x1 = 50`, `x2 = 15`, `Z = 3.250` (`$3.250.000 COP`).

---

## 2. Explicación Detallada de los Scripts de MATLAB (`anexos/matlab/`)

### Cómo abrir y ejecutar los scripts en MATLAB
1. Abre **MATLAB** en tu computador.
2. En la barra superior (*Current Folder*), navega hasta la carpeta `anexos/matlab/`.
3. Haz doble clic sobre `modelo_pl_silvania.m` (o `grafos_silvania.m`) y presiona el botón verde **Run** (o tecla `F5`).
4. El resultado numérico aparecerá en el **Command Window** y las gráficas se guardarán automáticamente en `anexos/figuras/`.

---

### Script 1: [modelo_pl_silvania.m](./matlab/modelo_pl_silvania.m)
* **Bloque 1 — Modelo Base (`linprog`):** Define `f = [-35; -100]` (negativo porque `linprog` minimiza por defecto), la matriz `A` de las 3 restricciones (`[1.5 3; 40 260; 5 5]`), el vector `b = [120; 6800; 450]` y cotas inferiores `lb = [0; 0]`. Ejecuta `linprog` con `'Algorithm', 'dual-simplex'` y calcula:
  - Óptimo: `x1* = 40.0000`, `x2* = 20.0000`, `Z* = 3400.0000` (`$3.400.000 COP`).
  - Holguras (`b - A*x_opt`): `s1 = 0`, `s2 = 0`, `s3 = 150 kg`.
  - Precios sombra (`lambda.ineqlin`): `y1 = 18.8889`, `y2 = 0.1667`, `y3 = 0.0000`.
* **Bloque 2 — Vértices y Sensibilidad:** Verifica el vértice interior resolviendo el sistema lineal `A(1:2,:) \ b(1:2)` (equivalente a Gauss-Jordan), invierte la matriz básica `B_inv = inv(B_mat)` y calcula automáticamente los rangos permisibles de $c_1, c_2$ y $b_1, b_2, b_3$.
* **Bloque 3 — Escenario Gran M (`x1 >= 50`):** Agrega la fila `[-1, 0]` en `A` y `-50` en `b` (forma equivalente de $x_1 \ge 50$), obteniendo `x1 = 50`, `x2 = 15`, `Z = 3250` y el costo de oportunidad de `$150.000 COP`.
* **Bloque 4 — Exportación de Figuras:** Genera `fig1_metodo_grafico_silvania.png` (región factible sombreada con `fill`) y `fig2_simplex_y_recursos.png` (convergencia con `bar` y uso de recursos con `barh`).

---

### Script 2: [gran_m_silvania.m](./matlab/gran_m_silvania.m) *(Dedicado al Método de la Gran M)*
* Funciona 100% en **MATLAB base** (sin Optimization Toolbox).
* Implementa el escenario de compromiso comercial mínimo $x_1 \ge 50$ con variable de exceso $-e_4$, variable artificial $+A_4$ y penalización $M = 10.000$.
* Imprime en consola exactamente las 3 tablas del documento: **Tabla Inicial Ajustada** (tras $Z - 10.000 \cdot R_4$), **Iteración 1** (entra $x_1$, sale $A_4$) e **Iteración 2 Óptima Final** (entra $x_2$, sale $s_1$, $x_1 = 50, x_2 = 15, Z = \$3.250.000$ COP).
* Cuantifica el costo de oportunidad ($\$150.000$/sem) y genera la gráfica comparativa `fig4_gran_m_comparativo.png`.

---

### Script 3: [grafos_silvania.m](./matlab/grafos_silvania.m)
* **Bloque 1 — Construcción del Grafo:** Crea el grafo no dirigido ponderado `G = graph(s, t, w, nodos)` con los **8 nodos reales** (Loma Alta, Yayatá, Santa Rita, Azafranal, Quebrada Honda, Silvania Casco, Subia Acopio y Bogotá Corabastos) y **12 aristas** ponderadas en kilómetros.
* **Bloque 2 — Algoritmo de Dijkstra (`shortestpath`):** Recorre los 7 nodos rurales y calcula la ruta de menor distancia hacia Bogotá, demostrando que salir por **Subia** ahorra entre 3,0 y 11,0 km (Loma Alta → Yayatá → Subia → Bogotá = **62,0 km**).
* **Bloque 3 — Algoritmo de Kruskal (`minspantree`):** Extrae el subgrafo rural de 7 nodos (`rmnode(G, 'Bogota (Corabastos)')`) y ejecuta `minspantree(G_rural, 'Method', 'sparse')`, obteniendo exactamente **6 aristas** con longitud total de **36,0 km** frente a los 73,0 km de la red rural completa (**50,7% de ahorro**).
* **Bloque 4 — Exportación de Figura:** Genera `fig3_grafos_dijkstra_kruskal.png` con ambos grafos resaltados mediante `highlight`.

---

## 3. Vista de las Figuras Exportadas (`anexos/figuras/`)

1. **[Figura 1 — Método Gráfico y Región Factible](./figuras/fig1_metodo_grafico_silvania.png):** Muestra el polígono factible `O(0,0) - A(0, 26.15) - B*(40,20) - C(80,0)`, la recta de isoutilidad óptima y el desplazamiento del escenario Gran M `(50, 15)`.
2. **[Figura 2 — Convergencia Simplex y Cuellos de Botella](./figuras/fig2_simplex_y_recursos.png):** Evidencia el salto de $Z$ en las 2 iteraciones del Simplex y el 33,3% de capacidad ociosa de la camioneta.
3. **[Figura 3 — Grafos Dijkstra y Kruskal](./figuras/fig3_grafos_dijkstra_kruskal.png):** Muestra en rojo la ruta más corta hacia Bogotá y en verde las 6 aristas del Árbol de Expansión Mínima rural.
