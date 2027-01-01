#lang racket

(define x 5)
x
(set! x 3)
x

(define b 5)
(define f (let ([b b]) (lambda (x)(+ x b))))
(f 1) ; 6
(set! b 3)
(f 1) ; 6
;doesn't change because we make a copy of b first
