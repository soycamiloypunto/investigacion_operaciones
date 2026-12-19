%% ========================================================================
%  INVESTIGACIÓN DE OPERACIONES (ISD41) - CUN - GRUPO G01
%  Modelo de Teoría de Grafos (Unidad 7): Red Vial Real de Veredas de
%  Silvania -> Subia -> Bogotá.
%  Algoritmos: Camino Más Corto (Dijkstra) y Árbol de Expansión Mínima
%  (Kruskal) para diseño de la red de acopio veredal.
%  ========================================================================
clear; clc; close all;

outDir = fullfile(fileparts(mfilename('fullpath')), '..', 'figuras');
if ~exist(outDir, 'dir')
    mkdir(outDir);
end

% Definicion de nodos (8 nodos reales del corredor Silvania - Subia - Bogota)
nodos = {'Loma Alta', 'Yayata', 'Santa Rita', 'Azafranal', ...
         'Quebrada Honda', 'Silvania (Casco)', 'Subia (Acopio)', 'Bogota (Corabastos)'};

% Aristas (origen, destino) y pesos (distancias reales aproximadas en km)
s = [1, 1, 2, 2, 3, 3, 4, 4, 5, 6, 6, 7];
t = [2, 6, 7, 6, 6, 4, 5, 7, 7, 7, 8, 8];
w = [6.5, 9.0, 7.5, 8.0, 6.0, 5.5, 4.5, 8.5, 6.0, 11.5, 56.0, 48.0];

G = graph(s, t, w, nodos);

fprintf('==============================================================\n');
fprintf('  MODELO DE GRAFOS: RED VIAL VEREDAS DE SILVANIA -> BOGOTA\n');
fprintf('==============================================================\n');

% 1. Camino mas corto (Dijkstra) desde las veredas principales hacia Bogota
origenes = {'Loma Alta', 'Yayata', 'Santa Rita', 'Azafranal', 'Quebrada Honda', 'Silvania (Casco)', 'Subia (Acopio)'};
fprintf('\n--- Algoritmo de Dijkstra: Rutas mas cortas hacia Bogota (Corabastos) ---\n');
for i = 1:length(origenes)
    [path_i, dist_i] = shortestpath(G, origenes{i}, 'Bogota (Corabastos)', 'Method', 'positive');
    fprintf('%-18s -> Distancia minima: %5.1f km | Ruta: %s\n', ...
        origenes{i}, dist_i, strjoin(path_i, ' -> '));
end

% Ruta critica demostrativa: Loma Alta -> Bogota
[ruta_dijk, dist_dijk] = shortestpath(G, 'Loma Alta', 'Bogota (Corabastos)', 'Method', 'positive');

% 2. Arbol de Expansion Minima (Kruskal) para la red rural de acopio (7 nodos locales)
G_rural = rmnode(G, 'Bogota (Corabastos)');
[T_mst, ~] = minspantree(G_rural, 'Method', 'sparse'); % Kruskal en grafos dispersos
dist_mst = sum(T_mst.Edges.Weight);

fprintf('\n--- Algoritmo de Kruskal: Arbol de Expansion Minima (Red Rural de Acopio) ---\n');
disp(T_mst.Edges);
fprintf('Longitud total minima de la red de acopio (6 aristas): %.1f km\n', dist_mst);
fprintf('Longitud total de todas las vias rurales (10 aristas): %.1f km\n', sum(G_rural.Edges.Weight));
fprintf('Ahorro en kilometraje cubierto: %.1f km (%.1f%%)\n', ...
    sum(G_rural.Edges.Weight) - dist_mst, (1 - dist_mst/sum(G_rural.Edges.Weight))*100);

%% ========================================================================
%  FIGURA 3: GRAFO COMPLETO + DIJKSTRA (IZQ) Y KRUSKAL AEM (DER)
%  ========================================================================
% Coordenadas geograficas esquematicas (Este-Oeste / Sur-Norte)
X_coord = [1.0, 2.2, 1.2, 2.6, 3.4, 2.0, 4.2, 6.2];
Y_coord = [3.6, 3.0, 1.4, 1.1, 1.8, 2.2, 2.6, 3.8];

fig3 = figure('Position', [80, 80, 1150, 500], 'Color', 'w', 'Theme', 'light', 'Visible', 'on');

% Panel 1: Dijkstra (Loma Alta -> Bogota)
subplot(1, 2, 1);
p1 = plot(G, 'XData', X_coord, 'YData', Y_coord, 'EdgeLabel', G.Edges.Weight, ...
    'NodeColor', [0.22, 0.48, 0.72], 'MarkerSize', 9, 'EdgeColor', [0.55, 0.58, 0.62], ...
    'LineWidth', 1.6, 'NodeFontSize', 9.5, 'EdgeFontSize', 9, ...
    'NodeLabelColor', 'k', 'EdgeLabelColor', 'k');
highlight(p1, ruta_dijk, 'EdgeColor', [0.85, 0.15, 0.15], 'LineWidth', 3.0, 'NodeColor', [0.85, 0.15, 0.15]);
title(sprintf('Camino Más Corto (Dijkstra): Loma Alta \\rightarrow Bogotá (%.1f km)', dist_dijk), ...
    'FontSize', 11, 'FontWeight', 'bold', 'Color', 'k');
axis off;

% Panel 2: Kruskal (AEM Red Rural de Acopio)
subplot(1, 2, 2);
p2 = plot(G_rural, 'XData', X_coord(1:7), 'YData', Y_coord(1:7), 'EdgeLabel', G_rural.Edges.Weight, ...
    'NodeColor', [0.22, 0.48, 0.72], 'MarkerSize', 9, 'EdgeColor', [0.68, 0.70, 0.74], ...
    'LineWidth', 1.3, 'LineStyle', '--', 'NodeFontSize', 9.5, 'EdgeFontSize', 9, ...
    'NodeLabelColor', 'k', 'EdgeLabelColor', 'k');
highlight(p2, T_mst, 'EdgeColor', [0.15, 0.60, 0.30], 'LineWidth', 3.0, 'LineStyle', '-', 'NodeColor', [0.15, 0.60, 0.30]);
title(sprintf('Árbol de Expansión Mínima (Kruskal): Red de Acopio (%.1f km)', dist_mst), ...
    'FontSize', 11, 'FontWeight', 'bold', 'Color', 'k');
axis off;

exportgraphics(fig3, fullfile(outDir, 'fig3_grafos_dijkstra_kruskal.png'), 'Resolution', 300, 'BackgroundColor', 'w');
fprintf('\nFigura 3 exportada correctamente en: %s\n', outDir);
