%% ========================================================================
%  INVESTIGACIÓN DE OPERACIONES (ISD41) - CUN - GRUPO G01
%  Modelo de Programación Lineal, Método Gráfico, Simplex, Gran M y
%  Análisis de Sensibilidad: Uchuva Orgánica y Café Especial en Subia,
%  Silvania (Cundinamarca).
%  ========================================================================
clear; clc; close all;

% Carpeta de salida para figuras
outDir = fullfile(fileparts(mfilename('fullpath')), '..', 'figuras');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

fprintf('==============================================================\n');
fprintf('  MODELO 1: PROGRAMACION LINEAL BASE (SIMPLEX ESTANDAR)\n');
fprintf('==============================================================\n');

% Variables de decision:
%   x1 = Cajas de 5 kg de Uchuva organica (venta directa semanal)
%   x2 = Lotes de 5 kg (10 lb) de Cafe especial de Subia (venta directa semanal)
%
% Funcion Objetivo (miles de COP):
%   Maximizar Z = 35*x1 + 100*x2
%
% Restricciones:
%   R1 (Mano de obra, horas/sem):       1.5*x1 +   3*x2 <= 120
%   R2 (Capital operativo, miles COP):   40*x1 + 260*x2 <= 6800
%   R3 (Capacidad camioneta, kg/viaje):   5*x1 +   5*x2 <= 450
%   No negatividad:                      x1 >= 0, x2 >= 0

f = [-35; -100]; % Negativo porque linprog minimiza
A = [1.5,   3;
     40,  260;
      5,    5];
b = [120; 6800; 450];
lb = [0; 0];

if exist('linprog', 'file') == 2 && exist('optimoptions', 'file') == 2
    opts = optimoptions('linprog', 'Algorithm', 'dual-simplex', 'Display', 'off');
    [x_opt, fval, exitflag, ~, lambda] = linprog(f, A, b, [], [], lb, [], opts);
    Z_opt = -fval;
    precios_sombra = lambda.ineqlin;
else
    fprintf('[Info] Optimization Toolbox no detectado: ejecutando motor Simplex nativo (MATLAB base).\n\n');
    [x_opt, Z_opt, precios_sombra, exitflag] = simplex_nativo_max(-f, A, b);
end

% Holguras (slacks)
holguras = b - A * x_opt;

fprintf('Estado de salida (exitflag): %d\n', exitflag);
fprintf('x1* (Cajas 5 kg Uchuva organica): %.4f\n', x_opt(1));
fprintf('x2* (Lotes 5 kg Cafe especial):   %.4f\n', x_opt(2));
fprintf('Utilidad optima Z* (miles COP):   %.4f  ($%.0f COP)\n', Z_opt, Z_opt*1000);
fprintf('\n--- Holguras y Precios Sombra ---\n');
nombres_R = {'R1: Mano de obra (h)', 'R2: Capital operativo (miles COP)', 'R3: Capacidad camioneta (kg)'};
for i = 1:3
    fprintf('%-34s | Uso: %7.2f / %7.2f | Holgura: %6.2f | Precio Sombra: %8.4f miles COP\n', ...
        nombres_R{i}, A(i,:)*x_opt, b(i), holguras(i), precios_sombra(i));
end

%% --- Verificacion de vertices por sistemas lineales (Gauss-Jordan / A\b) ---
fprintf('\n--- Verificacion de Vertices de la Region Factible ---\n');
V_O = [0; 0];
V_A = [0; 6800/260];
V_B = A(1:2,:) \ b(1:2); % Interseccion R1 y R2
V_C = [80; 0];
vertices = [V_O, V_A, V_B, V_C];
etiquetas_V = {'O (0, 0)', 'A (0, 26.15)', 'B (40, 20) [OPTIMO]', 'C (80, 0)'};
for k = 1:4
    Zk = 35*vertices(1,k) + 100*vertices(2,k);
    fprintf('Vertice %-20s -> x1 = %6.2f, x2 = %6.2f | Z = %8.2f miles COP\n', ...
        etiquetas_V{k}, vertices(1,k), vertices(2,k), Zk);
end

%% --- Analisis de Sensibilidad (Rangos permisibles de Cj y RHS) ---
% Base optima: B = columnas de [x1, x2, s3] en [R1, R2, R3]
B_mat = [1.5, 3, 0;
          40, 260, 0;
           5, 5, 1];
B_inv = inv(B_mat);

% Rangos de optimalidad para c1 (manteniendo c2 = 100):
% Pendiente R2 <= c1/c2 <= Pendiente R1  =>  (40/260)*100 <= c1 <= (1.5/3)*100
c1_min = (40/260)*100;
c1_max = (1.5/3)*100;
% Rangos de optimalidad para c2 (manteniendo c1 = 35):
% c1/(1.5/3) <= c2 <= c1/(40/260)
c2_min = 35 / (1.5/3);
c2_max = 35 / (40/260);

fprintf('\n--- Rangos de Optimalidad (Coeficientes de Z, miles COP) ---\n');
fprintf('c1 (Uchuva, actual=35):  [%.2f, %.2f]\n', c1_min, c1_max);
fprintf('c2 (Cafe,   actual=100): [%.2f, %.2f]\n', c2_min, c2_max);

% Rangos de factibilidad para RHS (B_inv * (b + delta*e_i) >= 0)
fprintf('\n--- Rangos Permisibles de Factibilidad (RHS) ---\n');
xB = B_inv * b;
for i = 1:3
    col = B_inv(:, i);
    d_min = -inf;
    d_max = inf;
    for r = 1:3
        if col(r) > 1e-12
            d_min = max(d_min, -xB(r)/col(r));
        elseif col(r) < -1e-12
            d_max = min(d_max, -xB(r)/col(r));
        end
    end
    fprintf('%-34s | Actual: %7.2f | Rango: [%8.2f, %8.2f]\n', ...
        nombres_R{i}, b(i), b(i)+d_min, b(i)+d_max);
end

%% ========================================================================
%  MODELO 2: ESCENARIO CON PEDIDO MINIMO (METODO DE LA GRAN M, x1 >= 50)
%  ========================================================================
fprintf('\n==============================================================\n');
fprintf('  MODELO 2: ESCENARIO CON PEDIDO MINIMO (GRAN M: x1 >= 50)\n');
fprintf('==============================================================\n');

% Restriccion adicional R4: x1 >= 50  =>  -x1 <= -50
A_m2 = [A; -1, 0];
b_m2 = [b; -50];
if exist('linprog', 'file') == 2 && exist('optimoptions', 'file') == 2
    [x_m2, fval_m2, exitflag_m2] = linprog(f, A_m2, b_m2, [], [], lb, [], opts);
    Z_m2 = -fval_m2;
else
    % Solucion nativa por Metodo de la Gran M (M = 10000)
    [x_m2, Z_m2, exitflag_m2] = gran_m_nativo_max(-f, A, b, [1, 0], 50, 10000);
end
fprintf('Estado de salida: %d\n', exitflag_m2);
fprintf('x1* (Uchuva): %.4f | x2* (Cafe): %.4f | Z* = %.4f miles COP ($%.0f COP)\n', ...
    x_m2(1), x_m2(2), Z_m2, Z_m2*1000);
fprintf('Costo de oportunidad del pedido minimo (x1 >= 50): %.2f miles COP ($%.0f COP)\n', ...
    Z_opt - Z_m2, (Z_opt - Z_m2)*1000);

%% ========================================================================
%  FIGURA 1: METODO GRAFICO Y REGION FACTIBLE (CON SOLUCION OPTIMA)
%  ========================================================================
fig1 = figure('Position', [100, 100, 900, 600], 'Color', 'w', 'Visible', 'off');
hold on; grid on; box on;

x1_vals = linspace(0, 100, 400);
r1_x2 = (120 - 1.5*x1_vals) / 3;
r2_x2 = (6800 - 40*x1_vals) / 260;
r3_x2 = (450 - 5*x1_vals) / 5;

% Sombreado de la region factible
vx = [0, 0, 40, 80];
vy = [0, 6800/260, 20, 0];
fill(vx, vy, [0.78, 0.90, 0.82], 'FaceAlpha', 0.55, 'EdgeColor', [0.15, 0.45, 0.25], 'LineWidth', 1.8, ...
    'DisplayName', 'Región Factible');

% Rectas de restricciones
plot(x1_vals, r1_x2, '-',  'Color', [0.10, 0.35, 0.70], 'LineWidth', 2.0, 'DisplayName', 'R1: Mano de obra (1.5x_1 + 3x_2 \leq 120)');
plot(x1_vals, r2_x2, '--', 'Color', [0.80, 0.25, 0.15], 'LineWidth', 2.0, 'DisplayName', 'R2: Capital operativo (40x_1 + 260x_2 \leq 6800)');
plot(x1_vals, r3_x2, '-.', 'Color', [0.55, 0.35, 0.65], 'LineWidth', 1.8, 'DisplayName', 'R3: Capacidad vehículo (5x_1 + 5x_2 \leq 450)');

% Linea de isoutilidad optima Z = 3400
z_opt_x2 = (3400 - 35*x1_vals) / 100;
plot(x1_vals, z_opt_x2, ':', 'Color', [0.10, 0.10, 0.10], 'LineWidth', 2.0, 'DisplayName', 'Isoutilidad Óptima Z* = 3.400 (miles COP)');

% Vertices y punto optimo
scatter(vx, vy, 65, [0.15, 0.45, 0.25], 'filled', 'HandleVisibility', 'off');
scatter(x_opt(1), x_opt(2), 140, [0.85, 0.10, 0.10], 'p', 'filled', 'DisplayName', 'Óptimo B(40, 20), Z* = $3.400.000');
scatter(x_m2(1), x_m2(2), 95, [0.90, 0.55, 0.05], 's', 'filled', 'DisplayName', 'Escenario Gran M (50, 15), Z = $3.250.000');

text(2, 2.5, 'O(0, 0)', 'FontSize', 10, 'FontWeight', 'bold');
text(2, 27.8, 'A(0, 26.15)', 'FontSize', 10, 'FontWeight', 'bold');
text(42, 21.8, 'B*(40, 20) | Z* = $3.400.000', 'FontSize', 10, 'FontWeight', 'bold', 'Color', [0.75, 0.05, 0.05]);
text(74, 2.5, 'C(80, 0)', 'FontSize', 10, 'FontWeight', 'bold');
text(52, 16.5, 'Gran M (50, 15)', 'FontSize', 9.5, 'FontWeight', 'bold', 'Color', [0.75, 0.40, 0.0]);

xlim([0, 95]); ylim([0, 48]);
xlabel('x_1: Cajas de 5 kg de Uchuva Orgánica (semanales)', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('x_2: Lotes de 5 kg de Café Especial (semanales)', 'FontSize', 11, 'FontWeight', 'bold');
title('Método Gráfico: Región Factible y Solución Óptima (Subia, Silvania)', 'FontSize', 13, 'FontWeight', 'bold');
legend('Location', 'northeast', 'FontSize', 9);
exportgraphics(fig1, fullfile(outDir, 'fig1_metodo_grafico_silvania.png'), 'Resolution', 300);

%% ========================================================================
%  FIGURA 2: EVOLUCION DE Z POR ITERACION DEL SIMPLEX + USO DE RECURSOS
%  ========================================================================
fig2 = figure('Position', [100, 100, 960, 440], 'Color', 'w', 'Visible', 'off');

subplot(1, 2, 1);
Z_iters = [0, 2615.38, 3400];
b1 = bar(Z_iters, 0.55, 'FaceColor', [0.22, 0.52, 0.72], 'EdgeColor', 'none');
grid on; box on;
set(gca, 'XTickLabel', {sprintf('Iter. 0\\n(0, 0)'), sprintf('Iter. 1\\n(0, 26.15)'), sprintf('Iter. 2 (Opt.)\\n(40, 20)')}, 'FontSize', 10);
ylabel('Utilidad Semanal Z (miles de COP)', 'FontSize', 10, 'FontWeight', 'bold');
title('Convergencia del Método Simplex', 'FontSize', 12, 'FontWeight', 'bold');
ylim([0, 3950]);
for i = 1:3
    text(i, Z_iters(i)+120, sprintf('$%.1f mil', Z_iters(i)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 9.5);
end

subplot(1, 2, 2);
pct_uso = (A * x_opt ./ b) * 100;
pct_holgura = 100 - pct_uso;
b2 = barh([pct_uso, pct_holgura], 'stacked', 'BarWidth', 0.55);
b2(1).FaceColor = [0.25, 0.62, 0.42];
b2(2).FaceColor = [0.86, 0.88, 0.90];
grid on; box on;
set(gca, 'YTickLabel', {sprintf('Mano de Obra\\n(120 h)'), sprintf('Capital Oper.\\n($6.800 mil)'), sprintf('Vehiculo\\n(450 kg)')}, 'FontSize', 9.5);
xlabel('Porcentaje de Uso del Recurso (%)', 'FontSize', 10, 'FontWeight', 'bold');
title('Uso vs. Holgura en el Óptimo (Cuellos de Botella)', 'FontSize', 12, 'FontWeight', 'bold');
legend({'Recurso Utilizado', 'Holgura (Ocioso)'}, 'Location', 'southoutside', 'Orientation', 'horizontal');
xlim([0, 112]);
for i = 1:3
    text(pct_uso(i)/2, i, sprintf('%.1f%%', pct_uso(i)), 'HorizontalAlignment', 'center', 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 9.5);
end

exportgraphics(fig2, fullfile(outDir, 'fig2_simplex_y_recursos.png'), 'Resolution', 300);
fprintf('\nFiguras 1 y 2 exportadas correctamente en: %s\n', outDir);

%% ========================================================================
%  FUNCIONES LOCALES NATIVAS (NO REQUIEREN OPTIMIZATION TOOLBOX)
%  ========================================================================
function [x_opt, Z_opt, y_sombra, exitflag] = simplex_nativo_max(c, A, b)
    % Resuelve Max c'*x s.a. A*x <= b, x >= 0 mediante Tabla Simplex
    [m, n] = size(A);
    T = [A, eye(m), b;
         -c(:)', zeros(1, m), 0];
    base = n + (1:m);

    for iter = 1:100
        [minVal, pivCol] = min(T(end, 1:end-1));
        if minVal >= -1e-10
            break;
        end
        col = T(1:m, pivCol);
        razones = inf(m, 1);
        pos = col > 1e-10;
        razones(pos) = T(pos, end) ./ col(pos);
        [~, pivRow] = min(razones);

        T(pivRow, :) = T(pivRow, :) / T(pivRow, pivCol);
        for r = 1:m+1
            if r ~= pivRow
                T(r, :) = T(r, :) - T(r, pivCol) * T(pivRow, :);
            end
        end
        base(pivRow) = pivCol;
    end

    x_full = zeros(n + m, 1);
    x_full(base) = T(1:m, end);
    x_opt = x_full(1:n);
    Z_opt = T(end, end);
    y_sombra = T(end, n+1:n+m)';
    exitflag = 1;
end

function [x_opt, Z_opt, exitflag] = gran_m_nativo_max(c, A_le, b_le, A_ge, b_ge, M)
    % Resuelve Max c'*x s.a. A_le*x <= b_le, A_ge*x >= b_ge, x >= 0 (Gran M)
    [m1, n] = size(A_le);
    m2 = size(A_ge, 1);
    m = m1 + m2;

    % Columnas: [x (n), s (m1), e (m2), A_art (m2), LD (1)]
    A_top = [A_le, eye(m1), zeros(m1, m2), zeros(m1, m2)];
    A_bot = [A_ge, zeros(m2, m1), -eye(m2), eye(m2)];
    T = [A_top, b_le;
         A_bot, b_ge;
         -c(:)', zeros(1, m1 + m2), M * ones(1, m2), 0];

    base = [n + (1:m1), n + m1 + m2 + (1:m2)];
    % Eliminar variables artificiales de la fila Z inicial
    for k = 1:m2
        T(end, :) = T(end, :) - M * T(m1 + k, :);
    end

    for iter = 1:100
        [minVal, pivCol] = min(T(end, 1:end-1));
        if minVal >= -1e-10
            break;
        end
        col = T(1:m, pivCol);
        razones = inf(m, 1);
        pos = col > 1e-10;
        razones(pos) = T(pos, end) ./ col(pos);
        [~, pivRow] = min(razones);

        T(pivRow, :) = T(pivRow, :) / T(pivRow, pivCol);
        for r = 1:m+1
            if r ~= pivRow
                T(r, :) = T(r, :) - T(r, pivCol) * T(pivRow, :);
            end
        end
        base(pivRow) = pivCol;
    end

    x_full = zeros(n + m1 + 2*m2, 1);
    x_full(base) = T(1:m, end);
    x_opt = x_full(1:n);
    Z_opt = T(end, end);
    exitflag = 1;
end
