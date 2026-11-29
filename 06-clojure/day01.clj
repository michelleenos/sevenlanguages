(ns day01)

(defn big [st n] (> (count st) n))

(big "blahblah" 5)
(big "blahblah" 10)



(defn collection-type [col]
  (if (list? col) "list" 
      (if (vector? col) "vector" 
       	  (if (map? col) "map" "other"))))


(collection-type (list 1 2 3))
(collection-type [1 2 3])
(collection-type {:a "a", :b "b"})


