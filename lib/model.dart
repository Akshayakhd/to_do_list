class todomodel {
  final String title;
  bool isdone;
  todomodel({required this.title, this.isdone = false});
  void toggledone() {
    isdone = !isdone; //for tick and not tick
  }
}
