// import 'package:ecommerce_app/core/resources/app_assets.dart';
// import 'package:ecommerce_app/core/resources/app_colors.dart';
// import 'package:ecommerce_app/core/resources/app_style.dart';
// import 'package:ecommerce_app/core/routes_manager/routes.dart';
// import 'package:ecommerce_app/core/utils/base_api_state.dart';
// import 'package:ecommerce_app/core/utils/dialog_utils.dart';
// import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
// import 'package:ecommerce_app/core/widgets/custom_elevated_button.dart';
// import 'package:ecommerce_app/core/widgets/validators/app_validators.dart';
// import 'package:ecommerce_app/di/di.dart';
// import 'package:ecommerce_app/features/auth/domain/models/auth_response_entity.dart';
// import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_view_model.dart';
// import 'package:ecommerce_app/features/auth/presentation/screens/sign_in/sign_in_view_model_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class SignInScreen extends StatefulWidget {
//   const SignInScreen({super.key});
//
//   @override
//   State<SignInScreen> createState() => _SignInScreenState();
// }
//
// class _SignInScreenState extends State<SignInScreen> {
//   GlobalKey<FormState> loginKey = GlobalKey();
//   final TextEditingController email = TextEditingController();
//   final TextEditingController password = TextEditingController();
//   bool hidden = true;
//   SignInViewModel signInViewModel = getIt<SignInViewModel>();
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       backgroundColor: AppColors.primary,
//       body: BlocListener<SignInViewModel,SignInViewModelState>(
//         bloc: signInViewModel,
//         listener: (context,state)async{
//           if (state.loginState is BaseLoadingState){
//              showLoading(context);
//           }else if (state.loginState is BaseSuccessState){
//             hideDialog(context);
//             final successState = state.loginState as BaseSuccessState<AuthResponseEntity>;
//             final String? token = successState.data.token;
//             if(token != null && token.isNotEmpty){
//              await SharedPreferencesUtils.saveData(key: "token", value: token);
//              showMessage(context,title: "Success",posButtonTitle: "Ok",body: "Successfully Login",
//                posButtonClick: (){
//                  Navigator.pushNamed(context, Routes.mainLayout);
//
//                }
//              );
//
//             }
//           }
//           else if(state.loginState is BaseErrorState){
//             hideDialog(context);
//             String errorMessage = (state.loginState as BaseErrorState).errorMessage;
//             showMessage(context,body:errorMessage,title: "Error",posButtonTitle: "Ok");
//           }
//         },
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Form(
//                 key: loginKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 40,),
//                     Center(child: Image.asset(AppAssets.logoRoute,)),
//                     SizedBox(height: 40,),
//                     Text("Welcome Back To Route",style: AppStyle.titleHeader),
//                     SizedBox(height: 8),
//                     Text("Please sign in with your mail",style: AppStyle.titlesTextStyle,),
//                     SizedBox(height: 30),
//                     Text("Email",style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 16),
//                     TextFormField(
//                   controller: email,
//                   decoration: InputDecoration(
//                     filled: true,
//                     isDense: true,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     hint: Text("enter your name",style: AppStyle.formFieldStyle),
//                   ),
//                   validator: AppValidators.validateEmail,
//                     ),
//                     SizedBox(height: 16),
//                     Text("Password",style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 16),
//                     TextFormField(
//                     obscureText: hidden,
//                     controller: password,
//                     decoration: InputDecoration(
//                       suffixIcon: IconButton(onPressed: (){
//                         setState(() {
//                           hidden = !hidden;
//                         });
//                       },
//                           icon: Icon(hidden? Icons.visibility_off : Icons.visibility,)),
//                       filled: true,
//                       isDense: true,
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       hint: Text("enter your password",style: AppStyle.formFieldStyle),
//                     ),
//                     validator:AppValidators.validatePassword,
//                   ),
//                     SizedBox(height: 16),
//                     Align(alignment: AlignmentGeometry.centerRight,
//                         child: InkWell(
//                             child: Text("Forget Password",style: AppStyle.titlesTextStyle),
//                         )
//                     ),
//                     SizedBox(height: 24),
//                     CustomElevatedButton(
//                       radius: 15,
//                       textStyle: AppStyle.buttonStyle,
//                         label: "Login",
//                         backgroundColor: AppColors.white,
//                         isStadiumBorder: false,
//                         onTap: (){
//                           if(loginKey.currentState!.validate()){
//                             signInViewModel.login(email.text, password.text);
//                           }
//
//                         },
//                     ),
//                     SizedBox(height: 20,),
//                     Row(
//                       children: [
//                         Text("Don't have an account?" , style: AppStyle.titlesTextStyle,),
//                         SizedBox(width: 4,),
//                         InkWell(
//                           onTap: (){
//                             Navigator.pushNamed(context, Routes.signUp);
//                           },
//                             child: Text("Create Account",style: AppStyle.titlesTextStyle,))
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
