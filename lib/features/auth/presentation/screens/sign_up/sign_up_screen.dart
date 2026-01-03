// import 'package:ecommerce_app/core/routes_manager/routes.dart';
// import 'package:ecommerce_app/core/utils/dialog_utils.dart';
// import 'package:ecommerce_app/di/di.dart';
// import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_view_model.dart';
// import 'package:ecommerce_app/features/auth/presentation/screens/sign_up/sign_up_view_model_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../../core/resources/app_assets.dart';
// import '../../../../../core/resources/app_colors.dart';
// import '../../../../../core/resources/app_style.dart';
// import '../../../../../core/utils/base_api_state.dart';
// import '../../../../../core/widgets/custom_elevated_button.dart';
// import '../../../../../core/widgets/validators/app_validators.dart';
//
//
// class SignUpScreen extends StatefulWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   State<SignUpScreen> createState() => _SignUpScreenState();
// }
//
// class _SignUpScreenState extends State<SignUpScreen> {
//   GlobalKey<FormState> registerKey = GlobalKey();
//   bool hidden = true;
//   SignUpViewModel signUpViewModel = getIt<SignUpViewModel>();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primary,
//       body: BlocListener<SignUpViewModel,SignUpViewModelState>(
//         bloc: signUpViewModel,
//         listener: (context,state){
//           if(state.registerState is BaseLoadingState){
//              showLoading(context);
//           }else if(state.registerState is BaseSuccessState){
//             hideDialog(context);
//             showMessage(context,body: "Register Successfully", title: "Success",
//                 posButtonTitle: "Ok",posButtonClick: (){
//                   Navigator.pushReplacementNamed(context, Routes.signIn);
//                 }
//             );
//           }else if(state.registerState is BaseErrorState){
//             hideDialog(context);
//             String errorMessage = (state.registerState as BaseErrorState).errorMessage;
//             showMessage(context,body: errorMessage ,title: "Error",
//                 posButtonTitle: "Ok",posButtonClick:(){
//                 Navigator.pushReplacementNamed(context, Routes.signIn);
//                 } );                Navigator.pushReplacementNamed(context, Routes.signIn);
//
//           }
//         },
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Form(
//                 key: registerKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 40,),
//                     Center(child: Image.asset(AppAssets.logoRoute,)),
//                     SizedBox(height: 40,),
//                     Text("Full Name", style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 22),
//                     TextFormField(
//                       controller: signUpViewModel.name,
//                       decoration: InputDecoration(
//                         filled: true,
//                         isDense: true,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         hint: Text("enter your full name",
//                             style: AppStyle.formFieldStyle),
//                       ),
//                       validator: AppValidators.validateFullName,
//                     ),
//                     SizedBox(height: 16),
//                     Text("Mobile Number", style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 22),
//                     TextFormField(
//                       controller: signUpViewModel.phone,
//                       decoration: InputDecoration(
//                         filled: true,
//                         isDense: true,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         hint: Text("enter your mobile no.",
//                             style: AppStyle.formFieldStyle),
//                       ),
//                       validator: AppValidators.validateMobileNum,
//                     ),
//                     SizedBox(height: 16),
//                     Text("E-mail address", style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 22),
//                     TextFormField(
//                       controller: signUpViewModel.email,
//                       validator: AppValidators.validateEmail,
//                       decoration: InputDecoration(
//                         filled: true,
//                         isDense: true,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         hint: Text("enter your email address",
//                             style: AppStyle.formFieldStyle),
//                       ),),
//                     SizedBox(height: 22),
//                     Text("Password", style: AppStyle.titlesTextStyle),
//                     SizedBox(height: 22),
//                     TextFormField(
//                       controller: signUpViewModel.password,
//                       obscureText: hidden,
//                       decoration: InputDecoration(
//                         suffixIcon: IconButton(onPressed: () {
//                           setState(() {
//                             hidden = !hidden;
//                           });
//                         },
//                             icon: Icon(hidden ? Icons.visibility_off : Icons
//                                 .visibility,)),
//                         filled: true,
//                         isDense: true,
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         hint: Text("enter your password",
//                             style: AppStyle.formFieldStyle),
//                       ),
//                       validator: AppValidators.validatePassword,
//                     ),
//                     SizedBox(height: 35),
//                     CustomElevatedButton(
//                       radius: 15,
//                       textStyle: AppStyle.buttonStyle,
//                       label: "Sign Up",
//                       backgroundColor: AppColors.white,
//                       isStadiumBorder: false,
//                       onTap: () {
//                         if(registerKey.currentState!.validate()){
//                           signUpViewModel.register();
//                       }
//                       },
//                     ),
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
