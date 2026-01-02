import numpy as np
import time

def timeit(func):
    start_time = time.time()
    func
    return time.time() - start_time

A = np.random.rand(100, 100)
B = np.random.rand(100, 100)

def f():
    return A*B

result = []

for n in range(100, 1000):
    A = np.random.rand(10 * n, 10 * n)
    B = np.random.rand(10 * n, 10 * n)
    t = 0
    for i in range(1, 10):
        t = t + timeit(f)
    result.append(t/10)

print(result)

