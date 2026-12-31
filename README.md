# Ratel template

A starting point for a backend application with
[Ratel](https://github.com/Ratel-Dart/Ratel): a small task list, kept in memory.

## Start

Install the `ratel` command once. Ratel 2 is not on pub.dev yet, so it comes from
GitHub:

```sh
dart pub global activate --source git https://github.com/Ratel-Dart/Ratel.git --git-path packages/ratel_cli --git-ref main
```

Then clone the template and run it:

```sh
git clone https://github.com/Ratel-Dart/simple-template.git my_api
cd my_api
dart pub get
ratel dev
```

The server listens on `http://localhost:8080` and restarts whenever a file
changes. Set `PORT` to listen elsewhere.

| Request | Answer |
| --- | --- |
| `GET /tasks` | Every task. |
| `GET /tasks/1` | One task, or `404`. |
| `POST /tasks` with `{"title": "Write the docs"}` | `201` with the new task, or `400` when the title is blank or longer than 120 characters. |

Start the app through `ratel`, not `dart run`: the CLI finds the `@Controller`
classes and wires their routes before `main` runs.

## What is where

| Path | What it holds |
| --- | --- |
| `bin/server.dart` | Starts the server. |
| `lib/controllers/` | The routes. A new `@Controller` class here is found without being imported. |
| `lib/dtos/` | The JSON that comes in and goes out. `CreateTask` declares what it accepts. |
| `lib/services/` | The rules of the app. Ratel builds `TaskService` and passes it to the controller. |
| `test/` | Tests that start the server and call it over HTTP. |

To give the project a name of its own, change `name` in `pubspec.yaml` and the
`package:template/` imports in `lib/`.

## Test and build

```sh
ratel test
ratel build
```

`ratel build` compiles a native binary into `build/`.
