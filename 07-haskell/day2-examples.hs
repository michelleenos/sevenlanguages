myRange start step = start:(myRange (start + step) step)

lazyFib x y = x:(lazyFib y (x + y))

fib = lazyFib 1 1

fibNth x = head (drop (x - 1) (take (x) fib))

-- 1 lazyFib 1 (1+1)
-- 1 lazyFib(1 2)
-- 1    1    lazyFib(2 3)
-- 1    1    2    lazyFib(3 5)
-- 1    1    2    3    lazyFib(5 8)