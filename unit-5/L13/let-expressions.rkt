#lang racket

(define (silly-double x)
  (let ([x (+ x 3)]
        [y (+ x 2)])
    (+ x y -5)))

(silly-double 10)

(define (max-of-list xs)
  (cond
    [(null? xs) (error "the list is empty")]
    [(null? (cdr xs)) (car xs)]
    [else (let
            ([tl-max (max-of-list (cdr xs))])
          (if (> (car xs) tl-max)
              (car xs)
              tl-max))]))

(max-of-list '(1 2 3 5))
