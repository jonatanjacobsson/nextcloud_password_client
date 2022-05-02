abstract class ViewModelInterface {
  Future<void> initialize();
  void refreshDataModel();
  void refreshViewModel();
  void persistModel([bool firstBool = false, bool secondBool = false]);
  void loadModel();
  void handleLogout();
}
