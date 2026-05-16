import 'package:flutter/widgets.dart';
import 'package:workout_tracker/data/hive_database.dart';
import 'package:workout_tracker/datetime/date_time.dart';
import 'package:workout_tracker/models/exercise.dart';
import 'package:workout_tracker/models/workout.dart';

class WorkoutData extends ChangeNotifier {
  final db = HiveDatabase();
  /*
  woekout data structure
  This overall list contains the different workouts
  each work out has a name and list of exercises
  */

  List<Workout> workoutList = [
    Workout(
      name: 'Upper Body',
      exercises: [
        Exercise(name: 'Biceps Curls', weight: '10', reps: '10', sets: '3'),
      ],
    ),

    Workout(
      name: 'Lower Body',
      exercises: [
        Exercise(name: 'Squats', weight: '10', reps: '10', sets: '3'),
      ],
    ),
  ];

  //if there are workouts already in the database,then get that workout list,otherwise use default workoutlist
  void initalizeWorkoutList() {
    if (db.previousDataExists()) {
      workoutList = db.readFromDatabase();
    } else {
      db.saveToDatabase(workoutList);
    }

    loadHeatMap();
  }

  //get list of workouts
  List<Workout> getWorkOutList() {
    return workoutList;
  }

  //get length of a given workout exercises
  int numberOfExercisesInWorkout(String workoutName) {
    Workout releventWorkout = getReleventWorkout(workoutName);
    return releventWorkout.exercises.length;
  }

  //add a workout
  void addWorkout(String name) {
    //add a new workout with a blink list of exercises
    workoutList.add(Workout(name: name, exercises: []));
    notifyListeners();

    //save to database
    db.saveToDatabase(workoutList);
  }

  //add an exercise to workout
  void addExercise(
    String workoutName,
    String exerciseName,
    String weight,
    String reps,
    String sets,
  ) {
    //find the relevent workout
    Workout releventWorkout = getReleventWorkout(workoutName);
    releventWorkout.exercises.add(
      Exercise(name: exerciseName, weight: weight, reps: reps, sets: sets),
    );
    notifyListeners();

    //save to databse
    db.saveToDatabase(workoutList);
  }

  //check off exercise
  void checkOffExercise(String workoutName, String exerciseName) {
    //find the relevent workout and exercise
    Exercise releventExercise = getReleventExercise(workoutName, exerciseName);
    //check off boolean to show user completed the exercise
    releventExercise.isCompleted = !releventExercise.isCompleted;
    notifyListeners();

    //save to datbase
    db.saveToDatabase(workoutList);

    //load the heatmap
    loadHeatMap();
  }

  //return relevent workout object,given a workout name
  Workout getReleventWorkout(String workoutName) {
    Workout releventWorkout = workoutList.firstWhere(
      (workout) => workout.name == workoutName,
    );
    return releventWorkout;
  }

  Exercise getReleventExercise(String workoutName, String exerciseName) {
    Workout releventWorkout = getReleventWorkout(workoutName);
    Exercise releventExercise = releventWorkout.exercises.firstWhere(
      (exercise) => exercise.name == exerciseName,
    );

    return releventExercise;
  }

  //get the start date
  String getStartDate() {
    return db.getStartDate();
  }

  /*
Heat Map

*/
  Map<DateTime, int> heatMapDataSet = {};
  void loadHeatMap() {
    DateTime startDate = createDateTimeObject(getStartDate());

    //count the number of days to load
    int daysInBetween = DateTime.now().difference(startDate).inDays;

    //go from startdate to todaydate,and add each completion to dataset
    //COMPLETION_STATUS_yyyymmdd will be the key in the dataset
    for (int i = 0; i < daysInBetween + 1; i++) {
      String yyyymmdd = convertDateTimeToYYYYMMDD(
        startDate.add(Duration(days: i)),
      );

      //completion status 0 or 1
      int completionStatus = db.getCompletionStatus(yyyymmdd);

      int year = startDate.add(Duration(days: i)).year;
      int month = startDate.add(Duration(days: i)).month;
      int day = startDate.add(Duration(days: i)).day;

      final percentForEachDay = <DateTime, int>{
        DateTime(year, month, day): completionStatus,
      };

      //add to the heaymap dataset
      heatMapDataSet.addEntries(percentForEachDay.entries);
    }
  }
}
