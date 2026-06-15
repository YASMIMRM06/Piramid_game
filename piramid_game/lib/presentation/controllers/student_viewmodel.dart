import '../../domain/facades/student_facade_usecases_interface.dart';
import '../commands/student_commands.dart';
import 'student_commands_viewmodel.dart';
import 'student_state_viewmodel.dart';

/// ViewModel principal consumida pela UI
class StudentViewModel {
  late final StudentStateViewmodel _state;
  late final StudentCommandsViewmodel commands;

  StudentStateViewmodel get studentState => _state;

  StudentViewModel(IStudentFacadeUseCases facade) {
    _state = StudentStateViewmodel();
    commands = StudentCommandsViewmodel(
      state: _state,
      getAllStudentsCommand: GetAllStudentsCommand(facade),
      getRankingCommand: GetRankingCommand(facade),
      saveStudentCommand: SaveStudentCommand(facade),
      updateStudentCommand: UpdateStudentCommand(facade),
      deleteStudentCommand: DeleteStudentCommand(facade),
    );
  }

  // Getters de conveniência para a UI
  GetAllStudentsCommand get getAllStudentsCommand =>
      commands.getAllStudentsCommand;
  GetRankingCommand get getRankingCommand => commands.getRankingCommand;
  SaveStudentCommand get saveStudentCommand => commands.saveStudentCommand;
  UpdateStudentCommand get updateStudentCommand => commands.updateStudentCommand;
  DeleteStudentCommand get deleteStudentCommand => commands.deleteStudentCommand;
}
