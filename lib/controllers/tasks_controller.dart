import 'package:ratel/ratel.dart';
import 'package:template/dtos/create_task.dart';
import 'package:template/dtos/task.dart';
import 'package:template/services/task_service.dart';

@Controller('/tasks')
class TasksController {
  TasksController(this.tasks);

  final TaskService tasks;

  @Get('/')
  Future<List<Task>> list() async => tasks.all();

  @Get('/:id')
  Future<Task> find(@PathParam('id') int id) async =>
      tasks.find(id) ?? (throw const NotFoundException('No such task'));

  @Post('/')
  Future<Response<Task>> create(@Body() CreateTask body) async =>
      Response.json(statusCode: 201, data: tasks.create(body.title));
}
