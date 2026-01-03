// import 'dart:async';
// import 'package:ecommerce_app/core/resources/app_assets.dart';
// import 'package:ecommerce_app/core/resources/app_colors.dart';
// import 'package:ecommerce_app/core/utils/base_api_state.dart';
// import 'package:ecommerce_app/core/utils/dialog_utils.dart';
// import 'package:ecommerce_app/features/products_screen/widget/product_card.dart';
// import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
// import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
// import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_cubit/home_cubit_state.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/widgets/custom_ads_widget.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/widgets/custom_category_widget.dart';
// import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/widgets/custom_section_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class HomeTab extends StatefulWidget {
//   const HomeTab({super.key});
//
//   @override
//   State<HomeTab> createState() => _HomeTabState();
// }
// class _HomeTabState extends State<HomeTab> {
//   final List<String>adsImages = [
//     AppAssets.carouselSlider1,
//     AppAssets.carouselSlider2,
//     AppAssets.carouselSlider3];
//   late Timer _timer;
//   int _currentIndex = 0;
//   late HomeCubit viewModel = BlocProvider.of(context);
//
//   @override
//   void initState() {
//     super.initState();
//     _switchingImagesTimer();
//   }
//   void _switchingImagesTimer(){
//     _timer = Timer.periodic(Duration(milliseconds: 2500),(Timer timer){
//       setState(() {
//         _currentIndex = (_currentIndex+1) % adsImages.length;
//       });
//     } );
//   }
//   @override
//   void dispose(){
//     _timer.cancel();
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<CartCubit,BaseApiState>(
//       listener: (context,state){
//         if(state is BaseLoadingState){
//           showLoading(context);
//         }else{
//           hideDialog(context);
//         }
//       },
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             CustomAdsWidget(
//                 adsImages: adsImages,
//                 currentIndex: _currentIndex,
//                 timer: _timer),
//             CustomSectionBar(sectionName: "Categories", function: (){}),
//             buildCategoriesGridView(),
//             SizedBox(height: 12,),
//             CustomSectionBar(sectionName: "Most Selling", function: (){}),
//             buildProductsListView(),
//             // CustomSectionBar(sectionName: "Brands", function: (){}),
//             // SizedBox(
//             //   height: 270,
//             // child: GridView.builder(
//             //   scrollDirection: Axis.horizontal,
//             //   itemCount: 20,
//             //   itemBuilder: (context,index){
//             //     return const CustomBrandWidget();
//             //   },
//             //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             //       crossAxisCount: 2)
//             // ))
//           ],
//         ),
//       ),
//     );
//   }
//   Widget buildCategoriesGridView(){
//     return BlocBuilder<HomeCubit,HomeCubitState>(
//       bloc: viewModel,
//       builder: (context,state){
//         if(state.categoriesApi is BaseSuccessState){
//            BaseSuccessState<List<CategoryEntity>> successState =
//            state.categoriesApi as BaseSuccessState<List<CategoryEntity>>;
//            return SizedBox(
//              height: 270,
//              child: GridView.builder(
//                scrollDirection: Axis.horizontal,
//                itemCount: successState.data.length,
//                itemBuilder: (context, index){
//                  return CustomCategoryWidget(
//                    categoryEntity: successState.data[index]
//                  );
//                },
//                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                    crossAxisCount: 2),
//              ),
//            );
//         }else if(state.categoriesApi is BaseErrorState){
//           BaseErrorState errorState = state.categoriesApi as BaseErrorState;
//           return ErrorWidget(errorState.errorMessage);
//         }else{
//           return Center(child: CircularProgressIndicator(color: AppColors.primary,));
//         }
//       },
//     );
//   }
//   Widget buildProductsListView(){
//       return BlocBuilder<HomeCubit,HomeCubitState>(
//         bloc: viewModel,
//         builder: (context,state){
//           if(state.productsApi is BaseSuccessState){
//             BaseSuccessState<List<ProductEntity>> baseSuccessState =
//             state.productsApi as BaseSuccessState<List<ProductEntity>>;
//             return SizedBox(
//               child: SizedBox(
//                 height: 360,
//                 child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: baseSuccessState.data.length,
//                     itemBuilder:(context , index){
//                       return ProductCard(
//                           productEntity: baseSuccessState.data[index]
//                       );
//                     }),
//               ),
//             );
//           }else if(state.productsApi is BaseErrorState){
//             BaseErrorState errorState = state.productsApi as BaseErrorState;
//             return ErrorWidget(errorState.errorMessage);
//           }else{
//             return Center(child: CircularProgressIndicator(color: AppColors.primary,));
//           }
//         },
//       );
//    }
//   }
