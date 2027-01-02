#lang racket

;these are basicly implementations of promises
(define (my-delay th)
  (mcons #f th))

(define (my-force p)
  (if (mcar p)
      (mcdr p)
      (begin (set-mcar! p #t)
        (set-mcdr! p ((mcdr p)))
        (mcdr p))))

(define (slow-add x y)
  (sleep 2)
  (+ x y))

(define delayed-add (my-delay (lambda () (slow-add 40 2))))

(define (multiply x y-thunk)
  (if (= x 0)
      0
      (+ (my-force y-thunk) (multiply (- x 1) y-thunk))))

(multiply 10 delayed-add)
