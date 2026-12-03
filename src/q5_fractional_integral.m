function q5_fractional_integral()
out = output_dir();
t = (0:120)/20; beta = (0:10)'/10;
Z = zeros(11,numel(t));
for k = 0:9
    m = 10-k;
    coarse = simpson_row(t,m,2048);
    Z(k+1,:) = simpson_row(t,m,4096);
    % Independent check: integrate the cosine Taylor series term by term.
    a = m/10; term = -t.^a/a; ref = term;
    for j = 1:32
        term = -term.*t.^2/((a+2*j-1)*(a+2*j));
        ref = ref+term;
    end
    fprintf('beta=%.1f: max refinement change %.3g, max series error %.3g\n',...
        beta(k+1),max(abs(Z(k+1,:)-coarse)),max(abs(Z(k+1,:)-ref)));
    assert(max(abs(Z(k+1,:)-ref))<1e-8);
end
assert(max(abs(Z(1,:)+sin(t)))<1e-8);
% At beta=1 all positive samples on this grid have cos(t) ~= 0.
Z(11,2:end) = -sign(cos(t(2:end)))*Inf;
dlmwrite(fullfile(out,'q5_values.csv'),[NaN,t; beta,Z],'precision','%.16g');
h = figure('visible','off'); mesh(t,beta(1:10),Z(1:10,:));
xlabel('t'); ylabel('beta'); zlabel('integral');
title('Finite values (beta = 1 diverges for generic t > 0)');
view(-35,25); grid on
save_plot(h,out,'q5_integral');
end

function row = simpson_row(t,m,n)
% t-s=t*u^10 changes the kernel times ds to 10*t^(m/10)*u^(m-1) du.
u = (0:n)'/n;
w = 2*ones(n+1,1); w(2:2:n) = 4; w([1 end]) = 1;
row = -10*t.^(m/10).*((w.*u.^(m-1))'*cos((1-u.^10)*t))/(3*n);
end
