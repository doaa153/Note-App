import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/add_note_cubit/cubit/add_note_cubit.dart';
import 'package:notes_app/cubits/notes_cubit/cubit/notes_cubit.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'custom_button_widget.dart';
import 'custom_text_field.dart';

class BottomSheetWidget extends StatefulWidget {
  const BottomSheetWidget({super.key});

  @override
  State<BottomSheetWidget> createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=> AddNoteCubit(),
      child: BlocConsumer<AddNoteCubit,AddNoteState>(
        builder: (context, state){
          return ModalProgressHUD(
            inAsyncCall: state is AddNoteLoading, 
            child: AddNoteForm()) ;
        } ,
        listener: (context, state){
          if (state is AddNoteFailure){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.errorMessage}'))
            );
          }
          if (state is AddNoteSuccess){
            Navigator.pop(context);
          }
        },
        
      ),
    );
  }
  
}

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({
    super.key,
  }) ;


  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
final GlobalKey<FormState> _formKey = GlobalKey();    
String? title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom, 
        left: 16.0,
        right: 16.0,
        top: 16.0,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20.0,),
              CustomTextField(
                hintText: 'Title',
                onSaved: (value)=> title = value,
                initialText: '',
                maxLines: 1,
              ),
              SizedBox(height: 20.0,),
              CustomTextField(
                hintText: 'Enter your note ...',
                onSaved: (value)=> subtitle = value,
                initialText: '',
                maxLines: 6,
              ),
              SizedBox(height: 20.0,),
              CustomButtonWidget(
                onClick: () {
                  if (_formKey.currentState!.validate()){
                    _formKey.currentState!.save();
                    var dateNow = DateTime.now();
                    var formattedDate = "${dateNow.day}-${dateNow.month}-${dateNow.year} | ${dateNow.hour}:${dateNow.minute}";
                    NoteModel noteModel = NoteModel(
                      title: title!,
                      content: subtitle!,
                      date: formattedDate, color: Colors.blueAccent.value,);
                      BlocProvider.of<AddNoteCubit>(context).addNote(noteModel);
                      BlocProvider.of<NotesCubit>(context).getAllNotes();
                  }
                  },),
              SizedBox(height: 15.0,),
            ],
            
          ),
          ),
      ),
    );
  }
}

