import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/notes_cubit/cubit/notes_cubit.dart';
import 'package:notes_app/models/note_model.dart';

import 'note_item.dart';

class NoteListViewWidget extends StatefulWidget {
  const NoteListViewWidget({
    super.key,
  });

  @override
  State<NoteListViewWidget> createState() => _NoteListViewWidgetState();
}

class _NoteListViewWidgetState extends State<NoteListViewWidget> {
  @override
  void initState(){
    BlocProvider.of<NotesCubit>(context).getAllNotes();
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit,NotesState>(
      builder: (context,state){
        List<NoteModel> notes=BlocProvider.of<NotesCubit>(context).notes??[];
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: notes.length,
          itemBuilder: (_ , index){
            return NoteItemWidget(model: notes[index],);
          },
          ),
      );},
    );
  }
}