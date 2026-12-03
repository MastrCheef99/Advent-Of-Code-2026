(require :asdf)

(defparameter *number-frequencies* (make-hash-table))

;; convert the hash table into an association list
(defun hash-table-alist (table)
  "Returns an association list containing the keys and values of hash table TABLE."
  (let ((alist nil))
    (maphash (lambda (k v)
               (push (cons k v) alist))
             table)
    alist))

(defun hash-table-top-n-values (table n)
  "Returns the top N entries from hash table TABLE. Values are expected to be numeric."
  (subseq (sort (hash-table-alist table) #'> :key #'cdr) 0 n))

(defun hash-table-bottom-n-values (table n)
  "Returns the bottom N entries from hash table TABLE. Values are expected to be numeric."
  (subseq (reverse (sort (hash-table-alist table) #'> :key #'cdr)) 0 n))

(if (probe-file "input.txt")
    (let ((input (uiop:read-file-lines "input.txt")))
      (dolist (n input)
        (let ((parsed-n (parse-integer n)))
          (if (gethash parsed-n *number-frequencies*)
              ()
              (setf(gethash parsed-n *number-frequencies*) 0))
          (incf(gethash parsed-n *number-frequencies*)))))
    (write-line "input.txt does not exist"))

;;print hash table for debugging
;;(maphash (lambda (key value)
;;           (format t "~S => ~S~%" key value))
;;         *number-frequencies*)

(let ((result 1))
  ; (dolist (n (hash-table-top-n-values *number-frequencies* 3)) ;;PART 1
  (dolist (n (hash-table-bottom-n-values *number-frequencies* 3));;PART 2
    (setf result (* result (car n))))
  (format t "~D~%" result))
