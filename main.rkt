#lang racket

(define (validate aut strings)
  ;; O(n) where n is the length of l
  (define (in s l)
    (cond ((null? l) #f)
          ((eq? s (car l)) #t)
          (else (in s (cdr l)))))
  (let ((states (car aut))
        (alph (cadr aut))
        (transitions (caddr aut))
        (initial (cadddr aut))
        (end (car (cddddr aut))))
    ;; O(n) where n is the amount of transitions
    (define (transition state symbol)
      (caddar (filter (lambda (t)
                (and (eq? (car t) state)
                     (eq? (cadr t) symbol))) transitions)))
    ;; O(n*m) where n is the length of the string and m is the amount of transitions
    ;; we do not include the complexity fo the in procedure as it is negible here
    ;; since it is only called when the string is null, which is once per string
    (define (test-aux str curr-state)
      (cond ((and (null? str)
                 (in curr-state end))
             #t)
            ((null? str) #f)
            (else (test-aux (cdr str) (transition curr-state (car str))))))
    ;; O(n*m)
    (define (test str)
      (test-aux str initial))
    ;; O(n*m*s) where s is the number of strings
    (map test strings)))
