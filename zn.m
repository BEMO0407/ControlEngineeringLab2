S = load('Pi_controll_traj.mat');
for r = [3, 7]
    ds = S.data{r};
    disp(ds.Name);
    disp(ds.getElementNames);
end

ds = S.data{3};   % ggf. 3 testen
T  = ds.get('Temperature').Values;   % Signalnamen ggf. anpassen
figure; grid on; hold on;
plot(T.Time(:), squeeze(T.Data), '-', 'LineWidth', 1.3, 'DisplayName', 'Measured temperature (ZN)');
yline(35, '--', 'Color', [0.3 0.3 0.3], 'LineWidth', 1.2, 'DisplayName', 'Setpoint (35 °C)');
xlabel('Time / s'); ylabel('Temperature / °C');
legend('Location', 'best');

set(gcf, 'Units', 'centimeters', 'Position', [2 2 16 11]);  % 16x11 cm (für 1 Subplot z.B. [2 2 16 8])
set(findall(gcf, '-property', 'FontSize'), 'FontSize', 11);
exportgraphics(gcf, 'img/zn_fail.png', 'Resolution', 300);