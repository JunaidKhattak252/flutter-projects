import 'package:hive_flutter/hive_flutter.dart';
import 'package:workout_tracker/datetime/date_time.dart';
import 'package:workout_tracker/models/exercise.dart';
import 'package:workout_tracker/models/workout.dart';

class HiveDatabase {
  //reference our hive box
  final _myBox = Hive.box("workout_database2");

  //check if there is already data stored, if not record the start date
  bool previousDataExists() {
    if (_myBox.isEmpty) {
      print("Previous data does not exist");
      _myBox.put('START_DATE', todaysDateYYYYMMDD());
      return false;
    } else {
      print("Previous data does exist");
      return true;
    }
  }

  //return start date as yyyymmdd
  String getStartDate() {
    return _myBox.get('START_DATE');
  }

  //write data
  void saveToDatabase(List<Workout> workouts) {
    //convert workout objects into list of strings so that we can save in the hive
    final workoutList = convertObjectToWorkoutList(workouts);
    final exerciseList = convertObjectToExerciseList(workouts);

    /*
  check if any exercise have been done
  we will put 0 or 1 for each yyyymmdd date
  
    */
    if (exerciseCompleted(workouts)) {
      _myBox.put('COMPLETION_STATUS${todaysDateYYYYMMDD()}', 1);
    } else {
      _myBox.put('COMPLETION_STATUS${todaysDateYYYYMMDD()}', 0);
    }

    //save into the hive
    _myBox.put("WORKOUTS", workoutList);
    _myBox.put("EXERCISES", exerciseList);
  }

  //read data and return a list of workouts
  List<Workout> readFromDatabase() {
    List<Workout> mySavedWorkouts = [];
    List<String> workoutNames = _myBox.get('WORKOUTS');
    final exerciseDetails = _myBox.get('EXERCISES');

    //create workout objects
    for (int i = 0; i < workoutNames.length; i++) {
      List<Exercise> exercisesInEachWorkout = [];
      for (int j = 0; j < exerciseDetails[i].length; j++) {
        //so add each exercise into list
        exercisesInEachWorkout.add(
          Exercise(
            name: exerciseDetails[i][j][0],
            weight: exerciseDetails[i][j][1],
            reps: exerciseDetails[i][j][2],
            sets: exerciseDetails[i][j][3],
            isCompleted: exerciseDetails[i][j][4] == "true" ? true : false,
          ),
        );
      }

      //create individual workout
      Workout workout = Workout(
        name: workoutNames[i],
        exercises: exercisesInEachWorkout,
      );
      mySavedWorkouts.add(workout);
    }
    return mySavedWorkouts;
  }

  //check if any exercise have been done
  bool exerciseCompleted(List<Workout> workouts) {
    //go through each workout
    for (var workout in workouts) {
      for (var exercise in workout.exercises) {
        if (exercise.isCompleted) {
          return true;
        }
      }
    }
    return false;
  }

  //return completion status of a given date as yyyymmdd
  int getCompletionStatus(String yyyymmdd) {
    //return 0 or 1 if null then return 0
    int completionStatus = _myBox.get('COMPLETION_STATUS' + yyyymmdd) ?? 0;
    return completionStatus;
  }
}

//convert workout objects into a list
List<String> convertObjectToWorkoutList(List<Workout> workouts) {
  List<String> workoutList = [
    //e.g[upperbody,lowerbody]
  ];
  for (int i = 0; i < workouts.length; i++) {
    workoutList.add(workouts[i].name);
  }
  return workoutList;
}

//convert the exercise in a workout object into a list of strings
List<List<List<String>>> convertObjectToExerciseList(List<Workout> workouts) {
  List<List<List<String>>> exerciseList = [
    /*
      upper body
      [['biceps',10,10,3],['triceps',10,10,4]],
      
      */
  ];

  //go through each workout
  for (int i = 0; i < workouts.length; i++) {
    List<Exercise> exercisesInWorkout = workouts[i].exercises;
    List<List<String>> individualWorkout = [];
    for (int j = 0; j < exercisesInWorkout.length; j++) {
      List<String> individualExercise = [];
      individualExercise.addAll([
        exercisesInWorkout[j].name,
        exercisesInWorkout[j].weight,
        exercisesInWorkout[j].reps,
        exercisesInWorkout[j].sets,
        exercisesInWorkout[j].isCompleted.toString(),
      ]);

      individualWorkout.add(individualExercise);
    }

    exerciseList.add(individualWorkout);
  }

  return exerciseList;
}
