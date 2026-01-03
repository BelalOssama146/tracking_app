class AppValidators{
  AppValidators._();
  static String? validateEmail(String? text){
    RegExp emailValid = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if(text == null || text.isEmpty == true){
      return "Email is required";
    }else if(!emailValid.hasMatch(text)){
      return 'enter valid email';
    }
    else{
      return null;
    }
  }
  static String? validatePassword(String? password){
    if (password == null || password.isEmpty) {
      return "Password is required";

    }
    if (password.length < 8 ){
      return "Password must be at least 8 characters long";
    }
    RegExp passwordRegex = RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).+$');
    if (!passwordRegex.hasMatch(password)) {
      return "Password must contain uppercase, lowercase, and a number";
    }
    else{
      return null;
    }
  }
  static String? validateFullName(String? text){
    if(text == null || text.isEmpty){
      return "Full name is required";
    }else{
      return null;
    }
  }
  static String? validateMobileNum(String? number){
    if (number == null || number.trim().isEmpty) {
      return 'Phone number is required';
    } else if (number.trim().length != 11) {
      return 'enter value must equal 11 digit';
    } else {
      return null;
    }
  }
}