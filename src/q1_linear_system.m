function q1_linear_system()
A = 4*eye(5)-diag(ones(4,1),1)-diag(ones(4,1),-1);
b = [100;0;0;0;200];
names = {'Jacobi','Gauss-Seidel'};
for method = 1:2
    x = zeros(5,1);
    for k = 1:200
        old = x;
        for i = 1:5
            rhs = old;
            if method == 2, rhs(1:i-1) = x(1:i-1); end
            rhs(i) = 0;
            x(i) = (b(i)-A(i,:)*rhs)/A(i,i);
        end
        if norm(b-A*x,inf) < 1e-10, break; end
    end
    assert(norm(b-A*x,inf)<1e-10 && norm(x-(A\b),inf)<1e-10);
    fprintf('%s (%d iterations, residual %.3g):',names{method},k,norm(b-A*x,inf));
    fprintf(' %.6g',x); fprintf('\n');
end
end
