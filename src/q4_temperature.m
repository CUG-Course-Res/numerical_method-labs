function q4_temperature()
out = output_dir();
t = (0:24)'; y = [14 13 13 13 13 14 15 17 19 21 22 24 27 30 31 30 28 26 24 23 21 19 17 16 14]';
u = (t-12)/12; tq = linspace(0,24,481);
h = figure('visible','off'); plot(t,y,'ko','markerfacecolor','k'); hold on
for d = [3 5]
    A = bsxfun(@power,u,0:d);
    a = (A'*A)\(A'*y);
    r = A*a-y;
    assert(norm(A'*r,inf)<1e-10 && norm(A*a-A*(A\y),inf)<1e-10);
    fprintf('Temperature degree %d: SSE %.8f, ascending coefficients in u:',d,r'*r);
    fprintf(' %.10g',a); fprintf('\n');
    plot(tq,polyval(flipud(a),(tq-12)/12),'linewidth',1.6);
end
legend('observations','degree 3','degree 5','location','northwest');
xlabel('time (h)'); ylabel('temperature'); title('Least-squares temperature fits'); grid on
save_plot(h,out,'q4_temperature');
end
