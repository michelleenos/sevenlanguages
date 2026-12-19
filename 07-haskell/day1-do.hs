doReverse [] = []
doReverse (h:t) = concat [(doReverse t), [h]]

colors = ["black", "white", "blue", "yellow", "red"]

colorCombos = [(a, b) | a <- colors, b <- colors, a < b]

multiplications = [(a, b, a * b) | a <- [1..12], b <- [1..12]]