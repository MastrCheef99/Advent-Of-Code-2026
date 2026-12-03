(defparameter *input* "borgvbrgorgvgvovorbbbrvbvbooogooogrorgbbrrbgrrgrvogobgrggogbvvobrrgrorbrvrrbogvrvgbrovbvobogbrgbrvrrgoggvrbgvrvbrrbogorggvogvgrgrrbgbggrgvgvbgoggrggrgogogovogrobgvggrgrrvororboggbgbrrgrbbbrrovvbggoorogvogvorvbovorrbgvooobgrgbvggvvgobgvgrgvgrrrrogovbrgvgbggovbgrbogobvvbvggobobrrgoorvgbbovorrvgggogbgrrobrbboggbgrvvobgvrbrrvbbggogvogggvrooogbbooogbbbrgbgvbgrgggvgrggogrrggrorrvoobboggogvbrbrrgrrgvgggbrgrobvobvgbroobbvrrogroggovvogrvgvgboggggvbgvvvogoborggrvvorbovrrgggogggvroovoobvobbrbrbvrovvvgvgggorrobgrgrbgvovogbgogogggbbrrbrrvgbbrgbbbgrgvoovobovggggrrgbbbvgrrbgorvoboobvroggrggorovrrorgvbvgvggvgooogggorvbogbgroggovgogrorvvvgrgbvbogrrgbrgvoobggrgbbgoggbbgrgogrboorggggbvgovrvoobvbgggvogborvgvrgooobooovgggroogrggovrgbgoorgvovgroobgbgovgbgrvvgrbbbooogorvrrrvorbroovobobogvoorgrrrrorrgrggorovgvobrrrrooorobobgrrvgggobvbgrvbbroobvooroobggbooobrbobogbbbggbvrrogbgvbgvrorborgrvvvbrooogovrgbrggrrorboobbrbgrbgrgbgorrgbvobvoborbbgrgvorbvgvggrbbobrggorbrvggrogvrgbgoobvbgovvoggggbvbrbvbgbobvorvbggb")
;;(defparameter *input* "roygbv")
;;roygbv
;;012345

(defun get-index (c)
  (ccase c
        (#\r 0)
        (#\o 1)
        (#\y 2)
        (#\g 3)
        (#\b 4)
        (#\v 5)))

(defun effienctprog-sort (a b)
  (< (or (position a '(0 5 4 3 2 1)) 6)
     (or (position b '(0 5 4 3 2 1)) 6)))


(setq *input* (mapcar 'get-index (coerce *input* 'list)))
;;(sort *input* #'effienctprog-sort) ;;part 2

(defun run-robot ()
        (write (reduce #'+ (loop for a in (subseq *input* 0 (- (length *input*) 1))
                          for b in (subseq *input* 1 (length *input*))
                          collect (let ((ans (- b a)))
                                     (if (<= ans 0) (+ 6 ans) ans))
                          ;;do (print a) (print b) (print (get-index a)) (print (get-index b)) (print (let ((ans (- (get-index b) (get-index a))))
                          ;;           (if (< ans 0) (+ 6 ans) ans)))
                          ))))

(setq *input* (concatenate 'list '(0) *input*))

(run-robot)

