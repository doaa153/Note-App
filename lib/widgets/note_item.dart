import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/notes_cubit/cubit/notes_cubit.dart';
import 'package:notes_app/models/note_model.dart';

import '../screens/edit_note_screen.dart';

class NoteItemWidget extends StatelessWidget {
  final NoteModel model;
  const NoteItemWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:(){
        Navigator.push(context, 
        MaterialPageRoute(
          builder: (context)=>EditNoteScreen(note: model,),
          ),);
      } ,
      child: Card(
        margin: EdgeInsets.all(10),
        color: Color(0xff867aa0),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(model.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.black,
                  ),
                ),
                subtitle: Text(model.content,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                  maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                ),
                trailing: IconButton(
                  icon: Icon(
                    Icons.delete_sweep_rounded, 
                    color: Colors.black87,
                    size: 30,),
                  onPressed: () {
                    model.delete();
                    BlocProvider.of<NotesCubit>(context).getAllNotes();
                  },
                ),
              ),
              Text(model.date,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}