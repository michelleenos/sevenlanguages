

double x = x + x

factorial :: Integer -> Integer 
factorial 0 = 1
factorial x = x * factorial (x - 1)


-- fib :: Integer -> Integer 
-- fib 0 = 1 
-- fib 1 = 1 
-- fib x = fib(x - 1) + fib(x - 2)

fibTuple :: (Integer, Integer, Integer) -> (Integer, Integer, Integer)
fibTuple (x, y, 0) = (x, y, 0)
fibTuple (x, y, index) = fibTuple(y, x + y, index - 1)

fibResult :: (Integer, Integer, Integer) -> Integer 
fibResult (x, y, z) = x 

fib :: Integer -> Integer 
fib x = fibResult (fibTuple (0, 1, x))

size [] = 0
size (h:t) = 1 + size t

prod [] = 1 
prod (h:t) = h * prod t

allEven :: [Integer] -> [Integer]
allEven [] = []
allEven (h:t) = if even h then h:allEven t else allEven t