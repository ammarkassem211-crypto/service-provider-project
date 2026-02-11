
class AuthResponse {
  final bool success;
  final String message;
  final bool verified;
  final dynamic data;

  AuthResponse({
    required this.success,
    required this.message,
    required this.verified,
    this.data,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    dynamic verifiedValue ;
    if(json['data'] is Map && json['data']?['verified'] != null){
      verifiedValue = json['data']?['verified'] ;
    }else if(json['verified'] != null){
      verifiedValue = json['verified'] ;
    }else {
      verifiedValue = false ;
    }
    return AuthResponse(
      success: _parseBool(json['success']) , 
      message: json['message']?.toString() ?? ''
    , verified: _parseBool(verifiedValue) ,
    data: json['data']
    
    );
   
  }

  static bool _parseBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is int) return value == 1; 
    if (value is String) {
      String strVal = value.toLowerCase().trim() ;
      return strVal == "1" || strVal == "true" || strVal == "yes" || strVal == "y" || strVal == "on";
    }
    return false;
  }
}