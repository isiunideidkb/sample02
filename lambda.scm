;;;emacs geisier-mode
(define-syntax λ
  (syntax-rules ()
    [(λ x body ...)
     (lambda (x) body ...)]))

(define-syntax λxy
  (syntax-rules ()
    [(λxy x y body ...)
     (lambda (x)
       (lambda (y) body ...))]))
;;;Church Encodings
(define TRUE
  (λxy x y x))
(define FALSE
  (λxy x y y))


(define IF
  (λxy b t
	(λ e ((b t) e))))
(define AND
  (λxy left right
	((((left right) FALSE) left) FALSE)))

(define OR
  (λxy left right
	(((IF left) TRUE)(((IF right)TRUE)FALSE))))
(define not
  (λ x
    (((IF x) FALSE) TRUE)))
