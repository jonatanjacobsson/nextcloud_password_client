abstract class ViewModelInterface {
  Future<void> initialize();
  void refreshDataModels();
  void refreshViewModels();
  void persistModel([bool saveCredentials = false, bool saveMasterPassword = false]);
  void loadModel();
  void handleLogout();
}
