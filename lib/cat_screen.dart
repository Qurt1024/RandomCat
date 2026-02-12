import 'package:cat/cat_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CatScreen extends StatefulWidget {
  const CatScreen({super.key});

  @override
  State<CatScreen> createState() => _CatScreenState();
}

class _CatScreenState extends State<CatScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<RandomCatBloc>(
      create: (context) => RandomCatBloc(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BlocBuilder<RandomCatBloc, RandomCatState>(
              builder: (context, state) {
                return Column(
                  spacing: 20,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 30),
                    if (state is RandomCatStateInitial)
                      Container(
                        width: double.infinity,
                        height: 500,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      )
                    else if (state is RandomCatStateLoading)
                      Container(
                        width: double.infinity,
                        height: 500,
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(color: Colors.black,),
                      )
                    else if (state is RandomCatStateSuccess)
                      SizedBox(
                        width: double.infinity,
                        height: 500,
                        child: Image.network(state.data.url),
                      ),
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(Colors.black)
                        ),
                        onPressed: () => context.read<RandomCatBloc>().add(
                          RandomCatLoadEvent(),
                        ),
                        child: Text('Get a random cat!',style: TextStyle(color: Colors.white,fontSize: 20),),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}