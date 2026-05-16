import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workout_tracker/components/exercise_tile.dart';
import 'package:workout_tracker/data/workout_data.dart';

class WorkoutPage extends StatefulWidget {
  final String workoutName;
  const WorkoutPage({super.key, required this.workoutName});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  final exerciseNameController = TextEditingController();
  final weightController = TextEditingController();
  final repsController = TextEditingController();
  final setsController = TextEditingController();

  //checkbox was tapped
  void onCheckBoxChanged(String workoutName, String exerciseName, bool val) {
    print(val);
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).checkOffExercise(workoutName, exerciseName);
  }

  //create new exercise
  void createNewExercise() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add a new exercise'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //exercise name
            TextField(controller: exerciseNameController),

            //weight
            TextField(controller: weightController),

            //reps
            TextField(controller: repsController),

            //sets
            TextField(controller: setsController),
          ],
        ),

        actions: [
          //save
          MaterialButton(onPressed: save, child: Text('Save')),

          //cancel
          MaterialButton(onPressed: cancel, child: Text('Cancel')),
        ],
      ),
    );
  }

  //save
  void save() {
    Provider.of<WorkoutData>(context, listen: false).addExercise(
      widget.workoutName,
      exerciseNameController.text,
      weightController.text,
      repsController.text,
      setsController.text,
    );
    Navigator.pop(context);
    clear();
  }

  //cancel
  void cancel() {
    Navigator.pop(context);
    clear();
  }

  //clear the controllers
  void clear() {
    exerciseNameController.clear();
    weightController.clear();
    repsController.clear();
    setsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(widget.workoutName),
            backgroundColor: Colors.blue,
            centerTitle: true,
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: createNewExercise,
            child: Icon(Icons.add),
          ),

          body: ListView.builder(
            itemCount: value.numberOfExercisesInWorkout(widget.workoutName),
            itemBuilder: (context, index) {
              return ExerciseTile(
                exerciseName: value
                    .getReleventWorkout(widget.workoutName)
                    .exercises[index]
                    .name,
                weight: value
                    .getReleventWorkout(widget.workoutName)
                    .exercises[index]
                    .weight,
                reps: value
                    .getReleventWorkout(widget.workoutName)
                    .exercises[index]
                    .reps,
                sets: value
                    .getReleventWorkout(widget.workoutName)
                    .exercises[index]
                    .sets,
                isCompleted: value
                    .getReleventWorkout(widget.workoutName)
                    .exercises[index]
                    .isCompleted,

                onCheckBoxChanged: (val) => onCheckBoxChanged(
                  widget.workoutName,
                  value
                      .getReleventWorkout(widget.workoutName)
                      .exercises[index]
                      .name,
                  val!,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
