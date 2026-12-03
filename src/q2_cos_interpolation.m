function q2_cos_interpolation()
out = output_dir();
x = linspace(0,pi,1001);
h = figure('visible','off');
plot(x,cos(x),'k','linewidth',2); hold on
nodes = {pi*[0 1/3 1],linspace(0,pi,4),linspace(0,pi,6)};
styles = {'--','-.',':'};
for i = 1:3
    z = nodes{i};
    p = lagrange(z,cos(z),x);
    assert(max(abs(lagrange(z,cos(z),z)-cos(z)))<1e-13);
    fprintf('Cos degree %d: max grid error %.6g\n',numel(z)-1,max(abs(p-cos(x))));
    plot(x,p,styles{i},'linewidth',1.6);
end
legend('cos(x)','degree 2','degree 3','degree 5','location','southwest');
xlabel('x (rad)'); ylabel('y'); title('Lagrange interpolation of cos(x)'); xlim([0 pi]); grid on
save_plot(h,out,'q2_cos');
end
