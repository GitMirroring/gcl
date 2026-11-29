;; Copyright (C) 2024 Camm Maguire

;; Modified data base including return values types
;; and making the arglists correct if they have optional args.
;;

(in-package :compiler)

(dolist (l '((((stream) string) . get-output-stream-string)
	     (((simple-vector seqind) t) . svref)
	     (((t *) string) . print)
	     (((t *) string) . prin1)
	     (((t *) string) . princ)
	     (((si::function-identifier) boolean) . fboundp)
	     (((structure) structure) . si::structure-def)
	     (((t t t t t t t) pathname) . si::init-pathname)
	     (((t t *) (or (integer -1 -1 ) seqind)) . si::string-match)
	     (((structure) symbol) . structure-name)
	     (((t t) cons) . cons)
	     (((*) si::proper-list) . list)
	     (((t *) list) . list*)
	     (((fixnum) t) . si::nani)
	     (((t) fixnum) . si::address);FIXME
	     (((number number) number) . si::number-plus)
	     (((number number) number) . si::number-minus)
	     (((number number) number) . si::number-times)
	     (((number number) number) . si::number-divide)
	     (((real *) (returns-exactly real real)) . floor)
	     (((real *) (returns-exactly real real)) . ceiling)
	     (((real *) (returns-exactly real real)) . truncate)
	     (((real *) (returns-exactly real real)) . round)
	     (((symbol t t) t) . si::sputprop)
	     (((string) symbol) . make-symbol)
	     (((float) (returns-exactly (integer 0) fixnum (member 1 -1))) . integer-decode-float);fixme
	     (((*) string) . si::string-concatenate)))
  (let ((x (si::call (cdr l) t)))
    (cond (x (setf (car x) (list (mapcar 'cmp-norm-tp (caar l)) (cmp-norm-tp (cadar l))))
	     (si::normalize-function-plist x))
	  ((print (cdr l))))))

(dolist (l '(ceiling truncate round floor));FIXME
  (c-set-function-vv (symbol-function l) 0)
  (c-set-function-neval (symbol-function l) 1)
  )

(dolist (l '(eq eql equal equalp ldb-test logtest))
  (setf (get l 'predicate) t))

(dolist (l '(ldb-test logtest))
  (setf (get l 'predicate) t))


(declaim (notinline compile compile-file load open truename translate-pathname translate-logical-pathname probe-file))

