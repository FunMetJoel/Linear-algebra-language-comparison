A = rand(100);
B = rand(100);
f = @() A*B;

for n = 1:1000
    A = rand(10 * n);
    B = rand(10 * n);
    t = 0;
    for i = 1:10
       t = t + timeit(f);
    end
    result(n) = t / 10;
end

plot(result)