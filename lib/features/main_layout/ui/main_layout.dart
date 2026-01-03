// import 'package:ecommerce_app/core/resources/app_assets.dart';
// import 'package:ecommerce_app/core/resources/app_colors.dart';
// import 'package:ecommerce_app/core/widgets/home_screen_appbar.dart';
// import 'package:ecommerce_app/di/di.dart';
// import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/categories_tab.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/favourite_tab/favourite_tab.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit_state.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_tab.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/profile_tab/profile_tab.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class MainLayoutScreen extends StatefulWidget {
//   const MainLayoutScreen({super.key});
//
//   @override
//   State<MainLayoutScreen> createState() => _MainLayoutScreenState();
// }
// class _MainLayoutScreenState extends State<MainLayoutScreen> {
//   @override
//   void initState() {
//     super.initState();
//     BlocProvider.of<CartCubit>(context).loadCart();
//   }
//   List<Widget> tabs = [ HomeTab(),CategoriesTabScreen(),FavouriteTab(),ProfileTab() ];
//   int currentIndex=0;
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (_) =>  getIt<HomeCubit>()..loadCategories()..loadProducts(),
//       child: Scaffold(
//         backgroundColor: AppColors.white,
//         appBar: HomeScreenAppbar(),
//         body:tabs[currentIndex],
//         bottomNavigationBar: Theme(
//           data: ThemeData(
//             canvasColor: AppColors.primary,
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.only(topRight: Radius.circular(15),topLeft: Radius.circular(15)),
//             child: SizedBox(
//               height: MediaQuery.of(context).size.height*0.1,
//               child: BottomNavigationBar(
//                 type: BottomNavigationBarType.fixed,
//                 currentIndex: currentIndex,
//                 onTap: (selectedTab){
//                   currentIndex = selectedTab;
//                   setState(() {});
//                   },
//                 items: [
//                   CustomButtonNavigationBarItem(iconPath: IconAssets.icHome,title: "Home"),
//                   CustomButtonNavigationBarItem(iconPath: IconAssets.icCategory,title: "Categories"),
//                   CustomButtonNavigationBarItem(iconPath: IconAssets.icFavourite,title: "Favourite",),
//                   CustomButtonNavigationBarItem(iconPath: IconAssets.icProfile,title: "Profile",),
//                   ],
//                 selectedItemColor: AppColors.appBarTitle,
//                 unselectedItemColor: AppColors.white,
//                 showUnselectedLabels: false,
//                 showSelectedLabels: false,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// class CustomButtonNavigationBarItem extends BottomNavigationBarItem{
//   String title;
//   String iconPath;
//   CustomButtonNavigationBarItem({required this.iconPath,required this.title})
//       : super(
//         label: title,
//         icon: ImageIcon(AssetImage(iconPath),color: AppColors.white,size: 40,),
//         activeIcon:  CircleAvatar(
//             backgroundColor: AppColors.white,
//             child: ImageIcon(AssetImage(iconPath),color: AppColors.primary,size: 40,))
//       );
// }