import 'package:ratel/ratel.dart';

final class CreateTask {
  const CreateTask({required this.title});

  @NotBlank()
  @Size(max: 120)
  final String title;
}
