(in-package :cl-test)

(deftest integer-decode-float.error.1
  (signals-error (integer-decode-float) program-error)
  t)

(deftest integer-decode-float.error.2
  (signals-error (integer-decode-float 0 0.0) program-error)
  t)

(defvar *my-floats*
  (append (remove-if-not 'floatp *universe*)
	  (list* least-positive-long-float least-negative-long-float
		 least-positive-normalized-long-float ;least-negative-normaized-long-float
		 most-positive-long-float most-negative-long-float
		 least-positive-short-float least-negative-short-float
		 least-positive-normalized-short-float ;least-negative-normaized-short-float
		 most-positive-short-float most-negative-short-float
		 compiler::+inf compiler::-inf ;compiler::nan
		 compiler::+sinf compiler::-sinf ;compiler::snan
		 0.0 (- 0.0) 0.0s0 (- 0.0s0)
		 1.2 -1.2 1.2s0 -1.2s0
		 (let (r)
		   (dotimes (i 100 r) (push (- 100.0s0 (* 2 (random 100.0s0))) r))
		   (dotimes (i 100 r) (push (- 100.0 (* 2 (random 100.0))) r))))))

(deftest integer-decode-float.1
    (remove-if (lambda (x)
	       (multiple-value-bind (a b c) (integer-decode-float x)
		 (let ((m (typecase x (long-float 900)(short-float 100))))
		     (if (< b m)
			 (eql x (float (* c a (expt 2 b)) x))
			 (eql x (float (* c a (expt 2 m) (expt 2 (- b m))) x))))))
	       *my-floats*)
  nil)

(deftest decode-float.error.1
  (signals-error (decode-float) program-error)
  t)

(deftest decode-float.error.2
  (signals-error (decode-float 0 0.0) program-error)
  t)

(deftest decode-float.1
    (remove-if (lambda (x)
	       (multiple-value-bind (a b c) (decode-float x)
		 (let ((m (typecase x (long-float 900)(short-float 100))))
		     (if (< b m)
			 (eql x (* c a (expt (float 2 x) b)))
			 (eql x (* c a (expt (float 2 x) m) (expt (float 2 x) (- b m))))))))
	       *my-floats*)
  nil)
