;; 7.1
;; ===

(car '(1 2 3 4))
(cdr '(1 2 3 4))

(car '((1 2 3 4)
       (5 6 7 8)
       (9 10 11 12)))

(cdr '((1 2 3 4)
       (5 6 7 8)
       (9 10 11 12)))

(cdr '((1 2 3 4)
       2
       3))

;; 7.2
;; ===

(cons 'pine '(fir oak maple))

(cons 'buttercup ())
(cons 'daisy '(buttercup))
(cons 'violet '(daisy buttercup))
(cons 'rose '(violet daisy buttercup))

(length '())
(length ())
(length '(buttercup))
(eq '() ())
(length '(daisy buttercup))
(length (cons 'violet '(daisy buttercup)))

;; 7.3
;; ===

(cdr (cdr (cdr '(pine fir oak maple))))
(nthcdr 0 '(pine fir oak maple))
(nthcdr 1 '(pine fir oak maple))
(nthcdr 3 '(pine fir oak maple))
(nthcdr 4 '(pine fir oak maple))
(nthcdr 7 '(pine fir oak maple))

;; 7.4
;; ===

(nth 0 '(pine fir oak maple))
(nth 2 '(pine fir oak maple))

(defun eintr/nth (n list)
  (car (nthcdr n list)))

(eintr/nth 0 '(pine fir oak maple))
(eintr/nth 2 '(pine fir oak maple))

;; 7.5
;; ===

(setq animals (list 'antelope 'giraffe 'lion 'tiger))
animals
(setcar animals 'hippopotamus)
animals
(let ((a '(test test)))
  (setcar a 'test2)
  a)

;; 7.6
;; ===

(setq domesticated-animals (list 'horse 'cow 'sheep 'goat))
domesticated-animals
(setcdr domesticated-animals '(cat dog))

;; Exercise
;; ========

(cons 'bird4 (cons 'bird3 (cons 'bird2 (cons 'bird1 ()))))
(let ((test '(bird1 bird2 bird3 bird4)))
  (cons test test))

(let ((birds (cons 'bird4 (cons 'bird3 (cons 'bird2 (cons 'bird1 ()))))))
  (setcar birds 'fish)
  birds)

(let ((birds (cons 'bird4 (cons 'bird3 (cons 'bird2 (cons 'bird1 ()))))))
  (setcar birds 'fish)
  birds
  (setcdr birds '(fish1 fish2 fish3))
  birds)
