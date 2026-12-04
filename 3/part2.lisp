(require :asdf)

(defparameter *input* (uiop:read-file-lines "input.txt"))
(defparameter *points* ())

(defun count-occurences (o l)
  (reduce #'+ (loop for n in l
                    collect (if (= n o) 1 0))))

(defun has-point (x y)
  (member (list x y) *points* :test #'equal))

(defun set-equal (a b)
  (and 
    (null (set-difference a b :test #'equal)) 
    (null (set-difference b a :test #'equal))
    )
  )

(defun nils-or-zeroes (l)
  (or (null l) (and (every #'numberp l) (every #'zerop l))))

(defun is-zero (l)
  (and (numberp l) (zerop l)))

(let ((y 0))
  (loop for line in *input* do (let ((x 0))
                                 (loop for c across line do
                                       (if (char= (nth x (coerce line 'list)) #\#)
                                           (push (list x y) *points*)
                                           )
                                       (setq x (+ x 1))
                                       )
                                 (setq y (+ y 1))
                                 ))
  )


(print (length  (remove-duplicates (apply #'append (remove-duplicates (remove-if #'nils-or-zeroes (loop for (x y) in *points*
             collect (remove-if #'is-zero (loop for (rise run) in (remove-duplicates 
                                           (loop for (x2 y2) in *points*
                                                 when (and
                                                        (> x2 x)
                                                        (>= (abs (- x2 x)) (abs (- y2 y)))
                                                        )
                                                 collect (
                                                          list 
                                                          (- y2 y)
                                                          (- x2 x)
                                                          )))
                       collect (if (and
                                 (has-point (- x rise) (+ y run))
                                 (has-point (+(- x rise) run) (+(+ y run) rise))
                                 )
                               ;;1
                               (list (list x y) (list (+ x run) (+ y rise)) (list (- x rise) (+ y run)) (list (+(- x rise) run) (+(+ y run) rise)) )
                               0
                               )
                       ))
             )):test #'set-equal)
       ) :test #'set-equal))
       )
(terpri)

