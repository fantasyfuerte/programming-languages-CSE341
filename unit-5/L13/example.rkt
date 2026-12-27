#lang racket

(define x 3)
(define y (+ x 2))

(define cube ;function
  (lambda (x) (* x ( * x x))))

(define pow ;
  (lambda (x y) (if (= y 0) 1 (* x (pow x (- y 1))))))

(pow 3 3)
