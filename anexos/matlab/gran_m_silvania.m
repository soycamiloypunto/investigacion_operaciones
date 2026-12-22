%% ========================================================================
%  INVESTIGACIÓN DE OPERACIONES (ISD41) - CUN - GRUPO G01
%  Script Dedicado: Método de la Gran M Paso a Paso (Escenario 2: x1 >= 50)
%  Caso: Uchuva Orgánica (x1) y Café Especial (x2) en Subia, Silvania
%  Funciona en MATLAB base (sin requerir Optimization Toolbox).
%  ========================================================================
clear; clc; close all;

outDir = fullfile(fileparts(mfilename('fullpath')), '..', 'figuras');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

fprintf('======================================================================\n');
fprintf('  METODO DE LA GRAN M PASO A PASO — ESCENARIO PEDIDO MINIMO (x1 >= 50)\n');
fprintf('======================================================================\n');

% Modelo:
%   Maximizar Z = 35*x1 + 100*x2 - M*A4   (M = 10000, regla practica 100*max(cj))
%   Sujeto a:
%     R1 (Mano de obra, h):       1.5*x1 +   3*x2 + s1               = 120
%     R2 (Capital, miles COP):     40*x1 + 260*x2      + s2          = 6800
%     R3 (Vehiculo, kg):            5*x1 +   5*x2           + s3     = 450
%     R4 (Pedido minimo uchuva):    1*x1                     - e4+A4 = 50
%     Todas las variables >= 0

M = 10000;
cols = {'x1', 'x2', 's1', 's2', 's3', 'e4', 'A4', 'LD'};

% Construccion de Tabla Inicial (antes de eliminar A4 de la fila Z)
% Columnas: [x1, x2, s1, s2, s3, e4, A4, LD]
T = [ 1.5,   3, 1, 0, 0,  0, 0,   120;
       40, 260, 0, 1, 0,  0, 0,  6800;
        5,   5, 0, 0, 1,  0, 0,   450;
        1,   0, 0, 0, 0, -1, 1,    50;
      -35,-100, 0, 0, 0,  0, M,     0];

base = {'s1', 's2', 's3', 'A4'};

% Paso previo obligatorio: eliminar A4 de la fila Z (Z_nueva = Z - M*R4)
T(5, :) = T(5, :) - M * T(4, :);

fprintf('\n--- TABLA INICIAL AJUSTADA (A4 eliminada de la fila Z) ---\n');
imprimir_tabla(T, base, cols);

% Iteraciones del Metodo Simplex (Gran M)
iter = 0;
while true
    [minVal, pivCol] = min(T(5, 1:7));
    if minVal >= -1e-9
        break;
    end
    iter = iter + 1;
    colVec = T(1:4, pivCol);
    razones = inf(4, 1);
    pos = colVec > 1e-9;
    razones(pos) = T(pos, 8) ./ colVec(pos);
    [minRaz, pivRow] = min(razones);

    fprintf('\n>>> ITERACION %d: Entra %s (coef Z = %.2f) | Sale %s (razon = %.2f, pivote = %.4f)\n', ...
        iter, cols{pivCol}, minVal, base{pivRow}, minRaz, T(pivRow, pivCol));

    % Pivoteo de Gauss-Jordan
    T(pivRow, :) = T(pivRow, :) / T(pivRow, pivCol);
    for r = 1:5
        if r ~= pivRow
            T(r, :) = T(r, :) - T(r, pivCol) * T(pivRow, :);
        end
    end
    base{pivRow} = cols{pivCol};

    fprintf('--- TABLA RESULTANTE DE LA ITERACION %d ---\n', iter);
    imprimir_tabla(T, base, cols);
end

% Lectura de solucion optima Gran M
vals = zeros(1, 7);
for r = 1:4
    idx = find(strcmp(cols(1:7), base{r}));
    vals(idx) = T(r, 8);
end
x1_gm = vals(1); x2_gm = vals(2);
s1_gm = vals(3); s2_gm = vals(4); s3_gm = vals(5);
e4_gm = vals(6); A4_gm = vals(7);
Z_gm  = T(5, 8);

Z_base = 3400; % Solucion optima del Modelo Base: (40, 20)
costo_oport = Z_base - Z_gm;

fprintf('\n======================================================================\n');
fprintf('  RESUMEN FINAL GRAN M (x1 >= 50) vs. MODELO BASE\n');
fprintf('======================================================================\n');
fprintf('x1* (Uchuva):        %.2f cajas/semana\n', x1_gm);
fprintf('x2* (Cafe especial): %.2f lotes/semana\n', x2_gm);
fprintf('Utilidad Z* Gran M:  %.2f miles COP ($%.0f COP/semana)\n', Z_gm, Z_gm*1000);
fprintf('Holguras / Exceso:   s1=%.2f h | s2=%.2f mil COP | s3=%.2f kg | e4=%.2f | A4=%.2f\n', ...
    s1_gm, s2_gm, s3_gm, e4_gm, A4_gm);
fprintf('Costo de oportunidad frente al Modelo Base ($3.400.000): $%.0f COP/sem ($%.0f COP/mes)\n', ...
    costo_oport*1000, costo_oport*4000);

%% --- Grafica Comparativa: Modelo Base vs. Escenario Gran M ---
fig4 = figure('Position', [100, 100, 960, 440], 'Color', 'w', 'Theme', 'light', 'Visible', 'on');

subplot(1, 2, 1);
b1 = bar([Z_base, Z_gm], 0.5, 'FaceColor', 'flat');
b1.CData(1, :) = [0.22, 0.55, 0.36];
b1.CData(2, :) = [0.85, 0.55, 0.15];
grid on; box on;
set(gca, 'XTickLabel', {'Modelo Base (40, 20)', 'Gran M: x1>=50 (50, 15)'}, 'FontSize', 9.5);
ylabel('Utilidad Neta Semanal (miles COP)', 'FontSize', 10, 'FontWeight', 'bold');
title('Impacto del Pedido Mínimo en Utilidad (Z)', 'FontSize', 11.5, 'FontWeight', 'bold', 'Color', 'k');
ylim([0, 4000]);
text(1, Z_base+120, '$3.400 mil', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', 'k');
text(2, Z_gm+120, '$3.250 mil (-$150 mil)', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', [0.75, 0.25, 0.05]);

subplot(1, 2, 2);
datos_comp = [40, 50; 20, 15];
b2 = bar(datos_comp, 'grouped');
b2(1).FaceColor = [0.22, 0.55, 0.36];
b2(2).FaceColor = [0.85, 0.55, 0.15];
grid on; box on;
set(gca, 'XTickLabel', {'Uchuva Orgánica (x1)', 'Café Especial (x2)'}, 'FontSize', 9.5);
ylabel('Cantidad Semanal (lotes de 5 kg)', 'FontSize', 10, 'FontWeight', 'bold');
title('Desplazamiento de la Mezcla Óptima', 'FontSize', 11.5, 'FontWeight', 'bold', 'Color', 'k');
legend({'Modelo Base', 'Escenario Gran M (x1>=50)'}, 'Location', 'northeast');
ylim([0, 60]);

exportgraphics(fig4, fullfile(outDir, 'fig4_gran_m_comparativo.png'), 'Resolution', 300, 'BackgroundColor', 'w');
fprintf('\nFigura comparativa exportada en: %s\n', fullfile(outDir, 'fig4_gran_m_comparativo.png'));

%% Funcion auxiliar de impresion de tablas Simplex
function imprimir_tabla(T, base, cols)
    fprintf('%-6s | %8s %8s %8s %8s %8s %8s %8s | %10s\n', 'Base', cols{:});
    fprintf('%s\n', repmat('-', 1, 88));
    for r = 1:4
        fprintf('%-6s | %8.2f %8.2f %8.2f %8.2f %8.2f %8.2f %8.2f | %10.2f\n', base{r}, T(r, :));
    end
    fprintf('%s\n', repmat('-', 1, 88));
    fprintf('%-6s | %8.2f %8.2f %8.2f %8.2f %8.2f %8.2f %8.2f | %10.2f\n', 'Z', T(5, :));
end
