import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mvvc_bloc/bloc/userevent.dart';

import 'bloc/userbloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MVVM With Bloc Example"),),
      body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'Masukkan Nama'),
                onChanged: (value) {
                  context.read<UserBloc>().add(NameChanged(value));
                },
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Masukkan Email'),
                onChanged: (value) {
                  context.read<UserBloc>().add(EmailChanged(value));
                },
              )
            ],
          ),
      ),
    );
  }
}
