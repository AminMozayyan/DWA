;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::move_hand_single)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'move_hand_single (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::MOVE_HAND_SINGLE")
  (make-package "HAND_PLANNER::MOVE_HAND_SINGLE"))
(unless (find-package "HAND_PLANNER::MOVE_HAND_SINGLEREQUEST")
  (make-package "HAND_PLANNER::MOVE_HAND_SINGLEREQUEST"))
(unless (find-package "HAND_PLANNER::MOVE_HAND_SINGLERESPONSE")
  (make-package "HAND_PLANNER::MOVE_HAND_SINGLERESPONSE"))

(in-package "ROS")





(defclass hand_planner::move_hand_singleRequest
  :super ros::object
  :slots (_mode _ee_ini_pos _scenario _scen_count _t_total ))

(defmethod hand_planner::move_hand_singleRequest
  (:init
   (&key
    ((:mode __mode) "")
    ((:ee_ini_pos __ee_ini_pos) "")
    ((:scenario __scenario) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:scen_count __scen_count) 0)
    ((:t_total __t_total) 0)
    )
   (send-super :init)
   (setq _mode (string __mode))
   (setq _ee_ini_pos (string __ee_ini_pos))
   (setq _scenario __scenario)
   (setq _scen_count (round __scen_count))
   (setq _t_total (round __t_total))
   self)
  (:mode
   (&optional __mode)
   (if __mode (setq _mode __mode)) _mode)
  (:ee_ini_pos
   (&optional __ee_ini_pos)
   (if __ee_ini_pos (setq _ee_ini_pos __ee_ini_pos)) _ee_ini_pos)
  (:scenario
   (&optional __scenario)
   (if __scenario (setq _scenario __scenario)) _scenario)
  (:scen_count
   (&optional __scen_count)
   (if __scen_count (setq _scen_count __scen_count)) _scen_count)
  (:t_total
   (&optional __t_total)
   (if __t_total (setq _t_total __t_total)) _t_total)
  (:serialization-length
   ()
   (+
    ;; string _mode
    4 (length _mode)
    ;; string _ee_ini_pos
    4 (length _ee_ini_pos)
    ;; string[] _scenario
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _scenario)) 4
    ;; int64 _scen_count
    8
    ;; int64 _t_total
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _mode
       (write-long (length _mode) s) (princ _mode s)
     ;; string _ee_ini_pos
       (write-long (length _ee_ini_pos) s) (princ _ee_ini_pos s)
     ;; string[] _scenario
     (write-long (length _scenario) s)
     (dolist (elem _scenario)
       (write-long (length elem) s) (princ elem s)
       )
     ;; int64 _scen_count
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _scen_count (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _scen_count) (= (length (_scen_count . bv)) 2)) ;; bignum
              (write-long (ash (elt (_scen_count . bv) 0) 0) s)
              (write-long (ash (elt (_scen_count . bv) 1) -1) s))
             ((and (class _scen_count) (= (length (_scen_count . bv)) 1)) ;; big1
              (write-long (elt (_scen_count . bv) 0) s)
              (write-long (if (>= _scen_count 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _scen_count s)(write-long (if (>= _scen_count 0) 0 #xffffffff) s)))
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
   ;; string _mode
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _mode (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _ee_ini_pos
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_ini_pos (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string[] _scenario
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _scenario (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _scenario i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; int64 _scen_count
#+(or :alpha :irix6 :x86_64)
      (setf _scen_count (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _scen_count (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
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

(defclass hand_planner::move_hand_singleResponse
  :super ros::object
  :slots (_ee_fnl_pos ))

(defmethod hand_planner::move_hand_singleResponse
  (:init
   (&key
    ((:ee_fnl_pos __ee_fnl_pos) "")
    )
   (send-super :init)
   (setq _ee_fnl_pos (string __ee_fnl_pos))
   self)
  (:ee_fnl_pos
   (&optional __ee_fnl_pos)
   (if __ee_fnl_pos (setq _ee_fnl_pos __ee_fnl_pos)) _ee_fnl_pos)
  (:serialization-length
   ()
   (+
    ;; string _ee_fnl_pos
    4 (length _ee_fnl_pos)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _ee_fnl_pos
       (write-long (length _ee_fnl_pos) s) (princ _ee_fnl_pos s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _ee_fnl_pos
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _ee_fnl_pos (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::move_hand_single
  :super ros::object
  :slots ())

(setf (get hand_planner::move_hand_single :md5sum-) "524c816a193ef0f9ecbab8a00330f1c6")
(setf (get hand_planner::move_hand_single :datatype-) "hand_planner/move_hand_single")
(setf (get hand_planner::move_hand_single :request) hand_planner::move_hand_singleRequest)
(setf (get hand_planner::move_hand_single :response) hand_planner::move_hand_singleResponse)

(defmethod hand_planner::move_hand_singleRequest
  (:response () (instance hand_planner::move_hand_singleResponse :init)))

(setf (get hand_planner::move_hand_singleRequest :md5sum-) "524c816a193ef0f9ecbab8a00330f1c6")
(setf (get hand_planner::move_hand_singleRequest :datatype-) "hand_planner/move_hand_singleRequest")
(setf (get hand_planner::move_hand_singleRequest :definition-)
      "string mode
string ee_ini_pos
string[] scenario
int64 scen_count
int64 t_total
---
string ee_fnl_pos

")

(setf (get hand_planner::move_hand_singleResponse :md5sum-) "524c816a193ef0f9ecbab8a00330f1c6")
(setf (get hand_planner::move_hand_singleResponse :datatype-) "hand_planner/move_hand_singleResponse")
(setf (get hand_planner::move_hand_singleResponse :definition-)
      "string mode
string ee_ini_pos
string[] scenario
int64 scen_count
int64 t_total
---
string ee_fnl_pos

")



(provide :hand_planner/move_hand_single "524c816a193ef0f9ecbab8a00330f1c6")


