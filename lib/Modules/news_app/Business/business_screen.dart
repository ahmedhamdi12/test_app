import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/NewsLayout/Cubit/cubit.dart';
import 'package:test_app/layout/NewsLayout/Cubit/states.dart';
import 'package:test_app/shared/components/components.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewsCubit, NewsStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = NewsCubit.get(context);
        return ListView.separated(itemBuilder: (context,index) => itemArticleBuilder(cubit.business[index],context), 
        separatorBuilder: (context,index)=> Padding(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 20.0),
          child: Divider(height: 1.0,),
        ), 
        itemCount: cubit.business.length);
      },
    );
  }
}
