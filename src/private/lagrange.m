function p = lagrange(nodes,values,x)
p = zeros(size(x));
for i = 1:numel(nodes)
    L = ones(size(x));
    for j = 1:numel(nodes)
        if j ~= i, L = L.*((x-nodes(j))/(nodes(i)-nodes(j))); end
    end
    p = p+values(i)*L;
end
end
