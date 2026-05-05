;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::move_hand_both)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'move_hand_both (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::MOVE_HAND_BOTH")
  (make-package "HAND_PLANNER::MOVE_HAND_BOTH"))
(unless (find-package "HAND_PLANNER::MOVE_HAND_BOTHREQUEST")
  (make-package "HAND_PLANNER::MOVE_HAND_BOTHREQUEST"))
(unless (find-package "HAND_PLANNER::MOVE_HAND_BOTHRESPONSE")
  (make-package "HAND_PLANNER::MOVE_HAND_BOTHRESPONSE"))

(in-package "ROS")





(defclass hand_planner::move_hand_bothRequest
  :super ros::object
  :slots (_ee_ini_posR _scenarioR _scenR_count _ee_ini_posL _scenarioL _scenL_count _t_total ))

(defmethod hand_planner::move_hand_bothRequest
  (:init
   (&key
    ((:ee_ini_posR __ee_ini_posR) "")
    ((:scenarioR __scenarioR) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:scenR_count __scenR_count) 0)
    ((:ee_ini_posL __ee_ini_posL) "")
    ((:scenarioL __scenarioL) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:scenL_count __scenL_count) 0)
    ((:t_total __t_total) 0)
    )
   (send-super :init)
   (setq _ee_ini_posR (string __ee_ini_posR))
   (setq _scenarioR __scenarioR)
   (setq _scenR_count (round __scenR_count))
   (setq _ee_ini_posL (string __ee_ini_posL))
   (setq _scenarioL __scenarioL)
   (setq _scenL_count (round __scenL_count))
   (setq _t_total (round __t_total))
   self)
  (:ee_ini_posR
   (&optional __ee_ini_posR)
   (if __ee_ini_posR (setq _ee_ini_posR __ee_ini_posR)) _ee_ini_posR)
  (:scenarioR
   (&optional __scenarioR)
   (if __scenarioR (setq _scenarioR __scenarioR)) _scenarioR)
  (:scenR_count
   (&optional __scenR_count)
   (if __scenR_count (setq _scenR_count __scenR_count)) _scenR_count)
  (:ee_ini_posL
   (&optional __ee_ini_posL)
   (if __ee_ini_posL (setq _ee_ini_posL __ee_ini_posL)) _ee_ini_posL)
  (:scenarioL
   (&optional __scenarioL)
   (if __scenarioL (setq _scenarioL __scenarioL)) _scenarioL)
  (:scenL_count
   (&optional __scenL_count)
   (if __scenL_count (setq _scenL_count __scenL_count)) _scenL_count)
  (:t_total
   (&optional __t_total)
   (if __t_total (setq _t_total __t_total)) _t_total)
  (:serialization-length
   ()
   (+
    ;; string _ee_ini_posR
    4 (length _ee_ini_posR)
    ;; string[] _scenarioR
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _scenarioR)) 4
    ;; int64 _scenR_count
    8
    ;; string _ee_ini_posL
    4 (length _ee_ini_posL)
    ;; string[] _scenarioL
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _scenarioL)) 4
    ;; int64 _scenL_count
    8
    ;; int64 _t_total
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _ee_ini_posR
       (write-long (length _ee_ini_posR) s) (princ _ee_ini_posR s)
     ;; string[] _scenarioR
     (write-long (length _scenarioR) s)
     (dolist (elem _scenarioR)
       (write-long (length elem) s) (princ elem s)
       )
     ;; int64 _scenR_count
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _scenR_count (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _scenR_count) (= (length (_scenR_count . bv)) 2)) ;; bignum
              (write-long (ash (elt (_scenR_count . bv) 0) 0) s)
              (write-long (ash (elt (_scenR_count . bv) 1) -1) s))
             ((and (class _scenR_count) (= (length (_scenR_count . bv)) 1)) ;; big1
              (write-long (elt (_scenR_count . bv) 0) s)
              (write-long (if (>= _scenR_count 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _scenR_count s)(write-long (if (>= _scenR_count 0) 0 #xffffffff) s)))
     ;; string _ee_ini_posL
       (write-long (length _ee_ini_posL) s) (princ _ee_ini_posL s)
     ;; string[] _scenarioL
     (write-long (length _scenarioL) s)
     (dolist (elem _scenarioL)
       (write-long (length elem) s) (princ elem s)
       )
     ;; int64 _scenL_count
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _scenL_count (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _scenL_count) (= (length (_scenL_count . bv)) 2)) ;; bignum
              (write-long (ash (elt (_scenL_count . bv) 0) 0) s)
              (write-long (ash (elt (_scenL_count . bv) 1) -1) s))
             ((and (class _scenL_count) (= (length (_scenL_count . bv)) 1)) ;; big1
              (write-long (elt (_scenL_count . bv) 0) s)
              (write-long (if (>= _scenL_count 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _scenL_count s)(write-long (if (>= _scenL_count 0) 0 #xffffffff) s)))
     ;; int64 _t_total
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _t_total (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _t_total) (= (length (_t_total . bv)) 2)) ;; bignum
              (write-long (ash (elt (_t_total . bv) 0) 0) s)
              (write-long (ash (elt (_t_total . bv) 1) -1) s))
             ((and (class _t_total) (= (length (_t_total . bv)) 1)) ;; big1
              (write-long (elt (_t_total . bv) 0) s)
              (write-long (if (>= _t_total 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _t_total s)(write-long (if (>= _t_total 0) 0 #xffffffff) s)))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _ee_ini_posR
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_ini_posR (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _scenarioR
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _scenarioR (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _scenarioR i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; int64 _scenR_count
#+(or :alpha :irix6 :x86_64)
      (setf _scenR_count (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _scenR_count (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; string _ee_ini_posL
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_ini_posL (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _scenarioL
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _scenarioL (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _scenarioL i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; int64 _scenL_count
#+(or :alpha :irix6 :x86_64)
      (setf _scenL_count (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _scenL_count (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; int64 _t_total
#+(or :alpha :irix6 :x86_64)
      (setf _t_total (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _t_total (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;;
   self)
  )

(defclass hand_planner::move_hand_bothResponse
  :super ros::object
  :slots (_ee_fnl_posR _ee_fnl_posL ))

(defmethod hand_planner::move_hand_bothResponse
  (:init
   (&key
    ((:ee_fnl_posR __ee_fnl_posR) "")
    ((:ee_fnl_posL __ee_fnl_posL) "")
    )
   (send-super :init)
   (setq _ee_fnl_posR (string __ee_fnl_posR))
   (setq _ee_fnl_posL (string __ee_fnl_posL))
   self)
  (:ee_fnl_posR
   (&optional __ee_fnl_posR)
   (if __ee_fnl_posR (setq _ee_fnl_posR __ee_fnl_posR)) _ee_fnl_posR)
  (:ee_fnl_posL
   (&optional __ee_fnl_posL)
   (if __ee_fnl_posL (setq _ee_fnl_posL __ee_fnl_posL)) _ee_fnl_posL)
  (:serialization-length
   ()
   (+
    ;; string _ee_fnl_posR
    4 (length _ee_fnl_posR)
    ;; string _ee_fnl_posL
    4 (length _ee_fnl_posL)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _ee_fnl_posR
       (write-long (length _ee_fnl_posR) s) (princ _ee_fnl_posR s)
     ;; string _ee_fnl_posL
       (write-long (length _ee_fnl_posL) s) (princ _ee_fnl_posL s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _ee_fnl_posR
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_fnl_posR (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _ee_fnl_posL
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_fnl_posL (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::move_hand_both
  :super ros::object
  :slots ())

(setf (get hand_planner::move_hand_both :md5sum-) "a7103daa9366d6b8b4bc257f4a3764ae")
(setf (get hand_planner::move_hand_both :datatype-) "hand_planner/move_hand_both")
(setf (get hand_planner::move_hand_both :request) hand_planner::move_hand_bothRequest)
(setf (get hand_planner::move_hand_both :response) hand_planner::move_hand_bothResponse)

(defmethod hand_planner::move_hand_bothRequest
  (:response () (instance hand_planner::move_hand_bothResponse :init)))

(setf (get hand_planner::move_hand_bothRequest :md5sum-) "a7103daa9366d6b8b4bc257f4a3764ae")
(setf (get hand_planner::move_hand_bothRequest :datatype-) "hand_planner/move_hand_bothRequest")
(setf (get hand_planner::move_hand_bothRequest :definition-)
      "string ee_ini_posR
string[] scenarioR
int64 scenR_count
string ee_ini_posL
string[] scenarioL
int64 scenL_count
int64 t_total
---
string ee_fnl_posR
string ee_fnl_posL

")

(setf (get hand_planner::move_hand_bothResponse :md5sum-) "a7103daa9366d6b8b4bc257f4a3764ae")
(setf (get hand_planner::move_hand_bothResponse :datatype-) "hand_planner/move_hand_bothResponse")
(setf (get hand_planner::move_hand_bothResponse :definition-)
      "string ee_ini_posR
string[] scenarioR
int64 scenR_count
string ee_ini_posL
string[] scenarioL
int64 scenL_count
int64 t_total
---
string ee_fnl_posR
string ee_fnl_posL

")



(provide :hand_planner/move_hand_both "a7103daa9366d6b8b4bc257f4a3764ae")


