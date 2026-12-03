(require :asdf)

(defparameter *input* (uiop:read-file-lines "input.txt"))
(defparameter *points* ())

(let ((y 0))
        (loop for line in *input* do (let ((x 0))
                (loop for c across line do
                        (if (char= (nth x (coerce line 'list)) #\#)
                            (setq *points* (append *points* (list x y)))
                            (print (nth x (coerce line 'list)))
                        )
                        (setq x (+ x 1))
                )
                (setq y (+ y 1))
        ))
)

(print *points*)
