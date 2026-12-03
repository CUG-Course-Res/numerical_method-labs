function q3_runge()
out = output_dir();
f = @(x) 1./(1+12*x.^2);
x = linspace(-1,1,2001); q = 0.98;
assert(abs(f(q)-0.079841594276955)<5e-15);
h = figure('visible','off'); plot(x,f(x),'k','linewidth',2); hold on
for n = [5 9 13 17]
    z = linspace(-1,1,n); y = f(z); p = lagrange(z,y,x);
    assert(max(abs(lagrange(z,y,z)-y))<1e-13);
    v = lagrange(z,y,q);
    fprintf('Runge %2d nodes: P(.98)=% .12f, abs error %.6g, max grid error %.6g\n',...
        n,v,abs(v-f(q)),max(abs(p-f(x))));
    plot(x,p,'linewidth',1.2);
end
legend('exact','5 nodes','9 nodes','13 nodes','17 nodes','location','north');
xlabel('x'); ylabel('y'); title('Runge phenomenon: equally spaced nodes'); grid on
save_plot(h,out,'q3_runge');
end
