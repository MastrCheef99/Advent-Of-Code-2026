(require :asdf)

(defparameter *input* (uiop:read-file-lines "input.txt"))
(defparameter *points* ())

(defun count-occurences (o l)
  (reduce #'+ (loop for n in l
                    collect (if (= n o) 1 0))))

(defun has-point (x y)
  (member (list x y) *points* :test #'equal))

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


(print (loop for (x y) in *points*
             sum (loop for side-length in (remove-duplicates 
                                            (loop for (point-two-x) in *points*
                                                  when (> point-two-x x)
                                                  collect (- point-two-x x)))
                       sum (if (and
                                (has-point x (+ y side-length))
                                (has-point (+ x side-length) y)
                                (has-point (+ x side-length) (+ y side-length))
                                )
                              1
                              0
                              )
                       )
             )
       )
(terpri)
