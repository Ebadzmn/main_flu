import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:main_flu/presentation/bloc/product_bloc.dart';

class HomePageV2 extends StatelessWidget {
  const HomePageV2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Pagev2'),
      ),
      body: Column(children: [
        Container(
          height: 170.h,
          width: double.infinity,
          
          child: BlocBuilder<ProductBloc , ProductState>(builder: (context,state) {
            if (state is ProductLoading){
              Center(child: CircularProgressIndicator(),);
            } 
            else if (
              state is LoadProduct
            ) {
              return GridView.count(
                crossAxisCount: 4,
                  crossAxisSpacing: 0.w, 
          mainAxisSpacing: 10.h, 
          childAspectRatio: 1.6, 
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: List.generate(state.products.length, (index) {
                  final product = state.products[index];
                  return Card(
                    child: Container(
                      alignment: Alignment.center,
                      margin: EdgeInsets.all(5.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                       
                      ),
                      child: Column(children: [
                        Expanded(child: Image.network(product.category.category_image)),
                        Text(product.category.name),
                      ],)
                    ),
                  );
                }),
              );
            }
            else if (
              state is ProductError
            ) {
              return Center(child: Text('Product Error'),);
            } return SizedBox();
          }),
        )
      ],),
    );
  }
}