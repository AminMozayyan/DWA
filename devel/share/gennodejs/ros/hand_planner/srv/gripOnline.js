// Auto-generated. Do not edit!

// (in-package hand_planner.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class gripOnlineRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.start = null;
    }
    else {
      if (initObj.hasOwnProperty('start')) {
        this.start = initObj.start
      }
      else {
        this.start = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type gripOnlineRequest
    // Serialize message field [start]
    bufferOffset = _serializer.string(obj.start, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type gripOnlineRequest
    let len;
    let data = new gripOnlineRequest(null);
    // Deserialize message field [start]
    data.start = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.start);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/gripOnlineRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '34ede85548daeef03201b4a532fb98e1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string start
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new gripOnlineRequest(null);
    if (msg.start !== undefined) {
      resolved.start = msg.start;
    }
    else {
      resolved.start = ''
    }

    return resolved;
    }
};

class gripOnlineResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.finish = null;
    }
    else {
      if (initObj.hasOwnProperty('finish')) {
        this.finish = initObj.finish
      }
      else {
        this.finish = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type gripOnlineResponse
    // Serialize message field [finish]
    bufferOffset = _serializer.string(obj.finish, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type gripOnlineResponse
    let len;
    let data = new gripOnlineResponse(null);
    // Deserialize message field [finish]
    data.finish = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.finish);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/gripOnlineResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '30f39227304d5212717dd7074603f5c9';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string finish
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new gripOnlineResponse(null);
    if (msg.finish !== undefined) {
      resolved.finish = msg.finish;
    }
    else {
      resolved.finish = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: gripOnlineRequest,
  Response: gripOnlineResponse,
  md5sum() { return 'fa28e77b8a1dcde11cf9b68339ca8216'; },
  datatype() { return 'hand_planner/gripOnline'; }
};
