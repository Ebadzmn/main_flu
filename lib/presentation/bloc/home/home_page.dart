import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:main_flu/presentation/bloc/product_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    int crossCount = MediaQuery.of(context).orientation == Orientation.portrait ? 2 : 4;
    final medi =  MediaQuery.of(context).orientation ==Orientation.portrait;

    return Scaffold(
      appBar: AppBar( 
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: Text('Home')
        ,),
      body: Column(
      children: [
        Expanded(
          child: BlocBuilder<ProductBloc , ProductState>(builder: (context,state) {
            if (state is ProductLoading) {
              return Center(child: CircularProgressIndicator(),);
            } else if (state is LoadProduct) {
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).orientation ==Orientation.portrait ? 2 : 2 , 
                  childAspectRatio: MediaQuery.of(context).orientation ==Orientation.portrait ? 3/5 : 3/4
                  
                  
                  ),itemCount: state.products.length, itemBuilder: (context,index) {
                    final product = state.products[index];
                    return Padding(
                      padding:  EdgeInsets.all(8.w),
                      child: Card(
                        child: Stack(
                          children: [
                            Column(children: [
                              Image.network(product.product_image, height: 160.h, width: double.infinity, fit: BoxFit.cover,),
                              Padding(
                                padding: EdgeInsets.all(8.w),
                                child: Text(product.details , style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    fontSize: 12.sp, 
                                    fontWeight: FontWeight.w500
                                  )
                                ),),
                              ),
                            ],),
                            Positioned(
                              right: 20,
                              top: 7,
                              child: Icon(Icons.favorite_border_outlined , size: medi ? 26 : 9,))
                          ],
                        ),
                      ),
                    );
                  });
            } else if (state is ProductError) {
              return Center(child: Text(state.message),);
            } return SizedBox();
          }),
        )
      ],
              ),
    );
  }
}