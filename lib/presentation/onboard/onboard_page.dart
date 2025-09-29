import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:main_flu/presentation/onboard/bloc/onboard_bloc.dart';

class OnboardPage extends StatelessWidget {
   OnboardPage({super.key});
    final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<OnboardBloc , OnboardState>(builder: (context, state) {
          if (state is OnboardLoad) {
            return Column(children: [
              Expanded(
                child: PageView.builder(itemCount: state.data.length,
                controller: _pageController,
                physics: NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  context.read<OnboardBloc>().add(PageChangedEvent(index));
                },
                itemBuilder: (context , index) {
                  print('Page $index, selectedOption: ${state.selectedOptions[index]}');
                  final item = state.data[index];
                  return Column(

                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Container(
                      //   height: 300.h,
                      //   width: double.infinity,
                      //   child: Image.network(item.image)),
                        SizedBox(
                          height: 100.h,
                        ),
                      Text(item.title , style: GoogleFonts.poppins(textStyle: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold
                      )),),
                        Text(item.subtitle , textAlign: TextAlign.center, style: GoogleFonts.poppins(textStyle: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold
                      )),),
                      ...List.generate(item.options.length, (options) {
                        return ListTile(
                          title: Text(item.options[options]),
                          leading: Radio<int>(value: options, groupValue: state.selectedOptions[index], onChanged: (val) {
  if (val != null) {
    context.read<OnboardBloc>().add(OptionSelectedEvent(val, index));
  }
}),

                        );
                      })
                    ],
                  );
                }), 
                ),

                  ElevatedButton(onPressed: state.selectedOptions[state.currentPage] != null ? () {
                  if (state.currentPage < state.data.length - 1) {
                    final nextPage = state.currentPage +1;
                    _pageController.animateToPage(nextPage, duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
                    context.read<OnboardBloc>().add(PageChangedEvent(nextPage));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('OnBoard Finish')));
                  }
                } : null, child: SizedBox(
                  width: 120.w,
                  height: 40.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.navigate_next_outlined , size: 24.w,),
                      SizedBox(width: 5.w,),
                      Text(state.currentPage == state.data.length -1 ? 'Get Started' : 'Next')
                    ],
                  ),
                ) 
                ,),

                SizedBox(height: 20.h,)
            ],);
          } else if (state is OnboardError) {
            return Center(child: Text('Error Now'),);
          } return Center(child: CircularProgressIndicator(),);
        }) 
      ),
    );
  }
}