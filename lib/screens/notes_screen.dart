import 'package:flutter/material.dart';
import 'package:notes_app/widgets/bottom_sheet_widget.dart';
import '../widgets/note_list_view.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes',
          style: TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 30,
            color: Colors.grey[400],
            ),
            ),
            actions: [
              IconButton(
                onPressed: () {}, 
                icon: Icon(
                  Icons.search, 
                  color: Colors.grey[400],
                  size: 30,)
              )
            ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          showModalBottomSheet(
            context: context, 
            builder: (context)=> BottomSheetWidget(),
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(16.0),
              ),
            ),
          );
        },
        backgroundColor: Color(0xff867aa0),
        child: Icon(
          Icons.add,
          color: Colors.black,
          size: 30,
        ),
      ),
      body: NoteListViewWidget() ,
    );
  }
}

