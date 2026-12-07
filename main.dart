import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_month_p4/ui/todo/todo_page.dart';
import 'package:talker_bloc_logger/talker_bloc_logger.dart';

void main() {
  Bloc.observer = TalkerBlocObserver();
  runApp(const MaterialApp(home: TodoPage()));
}
