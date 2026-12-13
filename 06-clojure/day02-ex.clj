
(defn size [v]
  (loop [l v, c 0]
  (if (empty? l)
     c 
     (recur (rest l) (inc c)))))
  


(size [1 2 3])

(every? number? [1 2 3 :four])

(some nil? [1 2 nil])

(not-every? odd? [1 3 5])

(map (fn [x] (* x x)) [1 1 2 3 5])

(def colors ["red" "blue"])
(def toys ["block" "car"])

(for [x colors] (str "I like " x))

(for [x colors, y toys] (str "I like " x " " y "s"))

(reduce * [1 2 3 4 5])

(sort [1 3 2 4])

(range 1 10)

(range 1 10 3)

(take 5 (cycle [:lather :rinse :repeat]))

(take 5 (drop 2 (cycle [:lather :rinse :repeat])))

(->> [:lather :rinse :repeat] (cycle) (drop 2) (take 5))

(take 20 (interleave (cycle [:lather :rinse :repeat]) (cycle (range 3))))

(defn fib-pair [[a b]] [b (+ a b)])
(fib-pair [3 5])


(take 5
      (map
       first
       (iterate fib-pair [1 1])))

(nth (map first (iterate fib-pair [1 1])) 500)

; Broken unless 
(defn unless [test body] (if (not test) body))

(unless true (println "danger will robinson"))

(macroexpand ''something-we-do-not-want-interpreted)

(quote something-we-do-not-want-interpreted)

(macroexpand '#(count %))

(defmacro unless [test body]
  (list 'if (list 'not test) body))

(macroexpand '(unless condition body))