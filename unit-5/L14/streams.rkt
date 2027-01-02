#lang racket

(provide (all-defined-out))

(define powers-of-two
  (letrec ([next-thunk (lambda (x) (cons x (lambda () (next-thunk (* x 2)))))])
    (lambda () (next-thunk 1))))

(define (number-until stream tester)
  (letrec ([f (lambda (stream ans)
                (let ([pr (stream)])
                  (if (tester (car pr))
                      ans
                      (f (cdr pr) (+ ans 1)))))])
    (f stream 1)))
