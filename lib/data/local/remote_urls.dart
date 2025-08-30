class RemoteUrls {
  static const String baseUrl = 'https://www.astroyoni.com/api';
  static const String sendOtp = '$baseUrl/client-login';
  static const String verifyOtp = '$baseUrl/verify-otp';
  static  String profileUpdate(id) => '$baseUrl/client/$id';
  static const String logout = '$baseUrl/logout';
 static const String dltAccount = '$baseUrl/delete-account';
  static  String getProfile(id) => '$baseUrl/client/$id';


  // <============================= Astrologer Related Apis =============================>

  static const String getAstrologers = "$baseUrl/astrologers-list";
  static const String getAllAstrologer = "$baseUrl/user/getallastrologer"; 
  static const String getFavoriteAstrologers = "$baseUrl/client-favorite";
  static const String removeFavoriteAstrologer = "$baseUrl/user/remove-favourites";
  static const String toggleFav = "$baseUrl/client-favorite";
  static const String addBooking = "$baseUrl/booking";  
   static const String orderId = "$baseUrl/razorpay/order";  
  static  String updateBooking (id) => "$baseUrl/booking/$id";
  static const String getFilterData = "$baseUrl/filter-master";
  static const String getBannerData = "$baseUrl/slider";
  static const String updateWallet = "$baseUrl/wallet/deposit";
  static const String getTxnHistory = "$baseUrl/wallet/history";
  static  String getAstrologerById (id)=> "$baseUrl/astrologers-get/$id";
 

  
   static const String chatMessage = "$baseUrl/chat";   
   static const String sendTyping = "$baseUrl/send-typing";   
   static  String getMessages (id) => "$baseUrl/chat?receiver_id=$id"; 

   static const String reviews = "$baseUrl/astrologer-review";
   static const String notification = "$baseUrl/notifications";  
}
