// {"status":"success","data":
// {"_id":"69594995880cc5d30a308409",
// "email":"aab.com",
// "firstName":"Hridoy",
// "lastName":"Bashar",
// "mobile":"01910406907",
// "createdDate":"2025-10-02T06:21:41.011Z"},
// "token":"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3Njc1NDU2NzAsImRhdGEiOiJhYWIuY29tIiwiaWF0IjoxNzY3NDU5MjcwfQ.k_3RfuMvDPlxB3rDZSw55K4GICxSBVvyGovDYIRde74"}

class UserModel {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String photo;

  UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    required this.photo,
  });



 factory UserModel.fromJson(Map<String,dynamic>jsonData){
    return UserModel(id: jsonData['_id'],
        email: jsonData['email'],
        firstName: jsonData['firstName'],
        lastName: jsonData['lastName'],
        mobile: jsonData['mobile'],
      photo: jsonData['photo'] ?? '',
    );
  }
  Map<String,dynamic> toJson(){
   return {
     "_id":id,
     "email":email,
     "firstName":firstName,
     "lastName":lastName,
     "mobile":mobile,
     "photo": photo

   };
  }
}
