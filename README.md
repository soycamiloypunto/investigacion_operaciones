# Proyecto Final (ACA) — Investigación de Operaciones (`ISD41`) | Grupo `G01`

**Repositorio remoto:** https://github.com/soycamiloypunto/investigacion_operaciones  
**Título:** *Optimización de la Comercialización Directa y Red Logística de Uchuva Orgánica y Café Especial en Subia, Silvania (Cundinamarca), mediante Programación Lineal, Análisis de Sensibilidad y Teoría de Grafos*  
**Institución:** Corporación Unificada Nacional de Educación Superior (CUN) — Ingeniería de Sistemas  
**Docente:** Yeferson Alexis Salamanca Ramírez  
**Periodo:** Diciembre de 2026

---

## Integrantes del Grupo `G01`

| Código | Rol | Nombre Completo | Correo Institucional |
| :--- | :--- | :--- | :--- |
| **G01** | **Integrante 1 (Líder)** | JUAN FERNANDO BUSTAMANTE ACEVEDO | `juan.bustamantea@cun.edu.co` |
| **G01** | Integrante 2 | JORGE ELIECER GAMBIN ZABALETA | `jorge.gambin@cun.edu.co` |
| **G01** | Integrante 3 | CRISTIAN CAMILO TABARES VILLANUEVA | `cristian.tabaresv@cun.edu.co` |
| **G01** | Integrante 4 | ALFONSO GALEANO CONDE | `alfonso.galeano@cun.edu.co` |

---

## Estructura del Repositorio e Hipervínculos Directos

```text
investigacion_operaciones/
├── ACA_G01_Investigacion_Operaciones_Subia_Silvania.docx   <-- Documento principal APA 7 (editable base)
├── README.md                                               <-- Este archivo (índice principal)
├── anexos/                                                 <-- Datos verificables, Excel Solver, MATLAB y gráficas
│   ├── README.md                                           <-- Guía detallada de Excel Solver y scripts MATLAB
│   ├── Anexos_Datos_y_Solver_G01.xlsx                      <-- 5 hojas: fuentes 2024-2026, costos, Solver, sensibilidad, grafos
│   ├── matlab/
│   │   ├── modelo_pl_silvania.m                            <-- Programación Lineal y Sensibilidad (linprog / nativo)
│   │   ├── gran_m_silvania.m                               <-- Script dedicado: Método de la Gran M paso a paso (x1 >= 50)
│   │   └── grafos_silvania.m                               <-- Red vial Silvania -> Subia -> Bogotá (Dijkstra y Kruskal)
│   └── figuras/
│       ├── fig1_metodo_grafico_silvania.png                <-- Región factible y solución óptima
│       ├── fig2_simplex_y_recursos.png                     <-- Convergencia Simplex y cuellos de botella
│       └── fig3_grafos_dijkstra_kruskal.png                <-- Grafos Dijkstra y Árbol de Expansión Mínima Kruskal
├── presentacion/                                           <-- Sustentación final (4:20 min)
│   ├── index.html                                          <-- Presentación interactiva HTML (paleta pastel café/uchuva/Silvania)
│   └── guion_sustentacion.md                               <-- Guion detallado cronometrado para los 4 integrantes
└── docs/                                                   <-- Insumos base del curso, transcripciones y planeación
    ├── README.md                                           <-- Índice completo de guías G1-G7, talleres y sesiones
    ├── ACA.pdf                                             <-- Rúbrica oficial y tabla de penalizaciones
    ├── plan.md                                             <-- Plan maestro y checklist de control de G01
    ├── resumen_materiales.md                               <-- Resumen consolidado de todas las semanas
    ├── G1.pdf ... G7 (1).pdf                               <-- Guías y presentaciones institucionales (Unidades 1 a 7)
    ├── 1 TEMA 1 ... / 2 El Método Simplex ... / 3 ...      <-- Guías y talleres del docente
    └── Investigación de operaciones ... Transcript.txt     <-- Transcripciones de las 3 sesiones sincrónicas
```

---

## Accesos Rápidos para Validación

### 1. Entregable Principal (Normas APA 7.ª Edición)
* **Documento editable base (`.docx` — Times New Roman 12 pt, interlineado 1,5):** [ACA_G01_Investigacion_Operaciones_Subia_Silvania.docx](./ACA_G01_Investigacion_Operaciones_Subia_Silvania.docx)
* **Versión definitiva para entrega en plataforma (`.pdf`):** *(Pendiente de exportar tras revisión grupal y redacción propia de Conclusiones)*

### 2. Anexos Técnicos (Excel Solver, MATLAB y Figuras)
* **Guía detallada de uso y explicación paso a paso:** [anexos/README.md](./anexos/README.md)
* **Libro de Excel (datos 2024–2026 + plantilla Solver):** [anexos/Anexos_Datos_y_Solver_G01.xlsx](./anexos/Anexos_Datos_y_Solver_G01.xlsx)
* **Script MATLAB — Programación Lineal y Sensibilidad:** [anexos/matlab/modelo_pl_silvania.m](./anexos/matlab/modelo_pl_silvania.m)
* **Script MATLAB — Método de la Gran M paso a paso:** [anexos/matlab/gran_m_silvania.m](./anexos/matlab/gran_m_silvania.m)
* **Script MATLAB — Teoría de Grafos (Dijkstra y Kruskal):** [anexos/matlab/grafos_silvania.m](./anexos/matlab/grafos_silvania.m)
* **Gráficas en alta resolución:** [Figura 1 (Gráfico)](./anexos/figuras/fig1_metodo_grafico_silvania.png) · [Figura 2 (Simplex y Recursos)](./anexos/figuras/fig2_simplex_y_recursos.png) · [Figura 3 (Grafos)](./anexos/figuras/fig3_grafos_dijkstra_kruskal.png)

### 3. Insumos del Curso y Planeación (`docs/`)
* **Índice completo de insumos base y transcripciones:** [docs/README.md](./docs/README.md)
* **Guía oficial del ACA y Tabla de Penalizaciones:** [docs/ACA.pdf](./docs/ACA.pdf)
* **Plan maestro y checklist del equipo `G01`:** [docs/plan.md](./docs/plan.md)
* **Resumen de todas las semanas (`G1`–`G7` + sesiones):** [docs/resumen_materiales.md](./docs/resumen_materiales.md)

### 4. Sustentación (Listo para Grabación — 4:20 min)
* **Presentación interactiva HTML (paleta pastel café, uchuva y Silvania):** [presentacion/index.html](./presentacion/index.html)
* **Guion detallado de sustentación (repartición exacta de 4:20 min entre los 4 integrantes):** [presentacion/guion_sustentacion.md](./presentacion/guion_sustentacion.md)
* **Enlace al video de sustentación (3–5 min):** *(Pendiente de grabación y publicación)*

---

## Resumen Ejecutivo de Resultados Matemáticos

| Módulo / Técnica | Hallazgo Principal | Impacto en la Toma de Decisiones |
| :--- | :--- | :--- |
| **Programación Lineal Base** (Gráfico + Gauss-Jordan + Cramer + Simplex Estándar) | $x_1^* = 40$ cajas de uchuva (5 kg)<br>$x_2^* = 20$ lotes de café especial (5 kg)<br>**$Z^* = \$3.400.000$ COP / semana** | Plan semanal óptimo que maximiza la utilidad neta directa en Bogotá usando 120 h de mano de obra y \$6.800.000 COP de capital operativo. |
| **Escenario Ampliado (Gran M)** ($x_1 \ge 50$ cajas) | $x_1 = 50$, $x_2 = 15$<br>$Z = \$3.250.000$ COP / semana | Cuantifica el **costo de oportunidad de \$150.000 COP/semana** (\$600.000/mes) por aceptar un compromiso rígido de 50 cajas mínimas de uchuva. |
| **Análisis de Sensibilidad** (Precios Sombra y Holguras) | **Mano de obra:** $s_1 = 0$, $y_1 = \$18.889/\text{h}$<br>**Capital:** $s_2 = 0$, $y_2 = \$0{,}1667$<br>**Vehículo:** $s_3 = 150\text{ kg}$, $y_3 = \$0$ | **Prioridad #1:** contratar hasta 36,8 h extra al valor SMLMV (\$8.338/h) deja ganancia neta de +\$10.551/h. **No invertir** en un camión más grande (sobra 33,3% de carga). |
| **Teoría de Grafos (U7)** (Dijkstra y Kruskal) | **Dijkstra:** Loma Alta $\to$ Yayatá $\to$ Subia $\to$ Bogotá = **62,0 km** (ahorro 3–11 km según vereda).<br>**Kruskal (AEM):** **36,0 km** en 6 aristas (vs. 73,0 km totales). | Centralizar el acopio en Subia recorta distancias hacia Bogotá y el árbol mínimo reduce en **50,7%** el kilometraje de red rural cubierto. |

---

## Fuentes Oficiales Verificables (2024–2026)

* **Alcaldía Municipal de Silvania (2024):** [PDM 2024–2027](https://www.silvania-cundinamarca.gov.co/Transparencia/PlaneacionGestionyControl/PDM-2024-2027.pdf)
* **DANE – SIPSA (2025):** [Precios Mayoristas Corabastos](https://www.dane.gov.co/index.php/estadisticas-por-tema/agropecuario/sistema-de-informacion-de-precios-sipsa)
* **DANE – ENA (2024):** [Encuesta Nacional Agropecuaria](https://www.dane.gov.co/index.php/estadisticas-por-tema/agropecuario/encuesta-nacional-agropecuaria-ena)
* **Corabastos (2026):** [Boletín de Precios](https://www.corabastos.com.co/)
* **Federación Nacional de Cafeteros (dic. 2026):** [Precio Interno de Referencia](https://federaciondecafeteros.org/)
* **Agronet / UPRA (2024):** [Costos de Producción Agrícola](https://www.agronet.gov.co/)
* **Ministerio del Trabajo (2026):** [SMLMV y Jornada Laboral 2026](https://www.mintrabajo.gov.co/)
* **Vía Sumapaz / ANI (dic. 2026):** [Tarifas Peaje Chusacá](https://viasumapaz.com/)
* **MinTIC (2024):** [Boletín de Conectividad Rural](https://www.mintic.gov.co/)
