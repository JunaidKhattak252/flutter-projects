import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workout_tracker/components/my_heat_map.dart';
import 'package:workout_tracker/data/workout_data.dart';
import 'package:workout_tracker/pages/workout_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<WorkoutData>(context, listen: false).initalizeWorkoutList();
  }

  //workout controller
  final newWorkoutNameController = TextEditingController();
  //create a new workout
  void createNewWorkOut() {
    showDialog(
      context: context,
      builder: (contex) => AlertDialog(
        title: Text('Create New Workout'),
        content: TextField(controller: newWorkoutNameController),
        actions: [
          //save button
          MaterialButton(onPressed: save, child: Text('Save')),

          //cancel button
          MaterialButton(onPressed: cancel, child: Text('Cancel')),
        ],
      ),
    );
  }

  //save workout
  void save() {
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).addWorkout(newWorkoutNameController.text.toString());

    Navigator.pop(context);
    clear();
  }

  //cancel workout
  void cancel() {
    Navigator.pop(context);
    clear();
  }

  //clear
  void clear() {
    newWorkoutNameController.clear();
  }

  //go to work out page
  void goToWorkoutPage(String workoutName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WorkoutPage(workoutName: workoutName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: Colors.grey[300],
          appBar: AppBar(
            title: Text('WorkOut Tracker'),
            backgroundColor: Colors.blue,
            centerTitle: true,
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: createNewWorkOut,
            child: Icon(Icons.add),
          ),

          body: ListView(
            children: [
              //HeatMap
              MyHeatMap(
                datasets: value.heatMapDataSet,
                startDateYYYYMMDD: value.getStartDate(),
              ),

              //workoutList
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: value.getWorkOutList().length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(value.getWorkOutList()[index].name),
                    trailing: IconButton(
                      onPressed: () =>
                          goToWorkoutPage(value.getWorkOutList()[index].name),

                      icon: Icon(Icons.arrow_forward_ios),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
