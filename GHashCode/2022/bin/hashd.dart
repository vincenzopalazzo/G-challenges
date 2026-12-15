import 'dart:io';

import 'package:args/args.dart';
import 'package:hashd/2022/solution.dart';
import 'package:hashd/core/io_model.dart';
import 'package:hashd/core/solution.dart';
import 'package:hashd/practice_ex/pizzeria_sol.dart';
import 'package:hashd/practice_mia/solution.dart';
import 'package:logger/logger.dart';

const String problemKey = "problem";
const String inputKey = "input";
const String outputKey = "output";
const String silentKey = "silent";
const String inputPathKey = "input_path";
const String outputPathKey = "output_path";

ArgResults configureCommandLine(List<String> args) {
  var parser = ArgParser();
  parser.addOption(problemKey, abbr: "p", help: "Name of the problem");
  parser.addOption(inputKey,
      abbr: "i",
      help: "Input path where the input is located inside the resources",
      defaultsTo: null);
  parser.addOption(outputKey,
      abbr: "o",
      help: "Output name where to store the result to upload",
      defaultsTo: null);
  parser.addOption(inputPathKey,
      abbr: "f",
      help: "Root directory path from read the input files.",
      defaultsTo: null);
  parser.addOption(outputPathKey,
      abbr: "t",
      help: "Root directory path to store the result files.",
      defaultsTo: null);
  parser.addFlag(silentKey,
      abbr: "s",
      help: "Avoid to print value on the console, useful to make",
      defaultsTo: false);
  parser.addFlag("help", abbr: "h", help: "print the command line help",
      callback: (help) {
    if (!help) {
      return;
    }
    print("\n  Welcome in the Hash Code daemon 2022");
    print(
        "  Author: Vincenzo Palazzo <vincenzopalazzodev@gmail.com> Hash Code Team: hashcode.dart");
    print("  License: MIT\n");
    parser.options.forEach((String key, Option value) {
      print("\t--$key   -${value.abbr}: ${value.help}");
    });
    print(
        "\n\tCommand Example ./hashd --problem one_pizza --input <path> --output <path>\n\n");
    print(
        "\tDirectory mode (issue #1): ./hashd --problem one_pizza --input_path <dir> --output_path <dir>\n");
    print(
        "\tEvery *.in / *.in.txt file in the input directory is solved and\n");
    print(
        "\twritten to the output directory with the matching *.out name.\n\n");
    exit(0);
  });
  return parser.parse(args);
}

Future<void> runWorker(
    {required Solution Function() solutionFactory,
    required String inputFile,
    required String outputFile,
    bool silentMode = false}) async {
  // Fresh solution instance per file: solutions keep per-input mutable
  // state (e.g. OnePizza counters), so sharing one instance across files
  // corrupts every run after the first.
  var solution = solutionFactory();
  solution.init(Input(inputFile), Output(outputFile), silentMode);
  await solution.run();
}

/// Directory mode (issue #1): solve every input file in [inputPath] and
/// write the matching output file into [outputPath]. Files are processed
/// sequentially so each run's state stays isolated and failures are
/// reported per file instead of hanging the whole batch.
Future<int> runDirectoryMode({
  required Map<String, Solution Function()> problems,
  required String problem,
  required String inputPath,
  required String outputPath,
  required bool silentMode,
}) async {
  var inputDir = Directory(inputPath);
  if (!inputDir.existsSync()) {
    stderr.writeln("Input directory does not exist: $inputPath");
    return 1;
  }
  var outputDir = Directory(outputPath)..createSync(recursive: true);

  var inputs = inputDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.in') || f.path.endsWith('.in.txt'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  if (inputs.isEmpty) {
    stderr.writeln("No input files (*.in / *.in.txt) found in $inputPath");
    return 1;
  }

  var failures = 0;
  for (var fileItem in inputs) {
    var relative = fileItem.path.substring(inputPath.length);
    if (relative.startsWith('/')) {
      relative = relative.substring(1);
    }
    var outputName = relative
        .replaceFirst(RegExp(r'\.in\.txt$'), '.out.txt')
        .replaceFirst(RegExp(r'\.in$'), '.out');
    var outputFile = "${outputDir.path}/$outputName";
    File(outputFile).parent.createSync(recursive: true);
    print("Input: ${fileItem.path}");
    print("Store: $outputFile");
    try {
      await runWorker(
          solutionFactory: problems[problem]!,
          inputFile: fileItem.path,
          outputFile: outputFile,
          silentMode: silentMode);
    } catch (e) {
      failures++;
      stderr.writeln("Failed to solve ${fileItem.path}: $e");
    }
  }
  return failures == 0 ? 0 : 1;
}

Future<void> main(List<String> arguments) async {
  var logger = Logger();
  var cmd = configureCommandLine(arguments);

  var problem = cmd[problemKey];
  var input = cmd[inputKey];
  var output = cmd[outputKey];

  // Factories, not shared instances: each run gets fresh mutable state.
  Map<String, Solution Function()> problems = {
    "one_pizza": () => OnePizza(),
    "practice_mia": () => PracticeMia(),
    "2022": () => SolutionProject(),
  };

  if (!problems.containsKey(problem)) {
    logger.e("Problem with name $problem is not implemented");
    exit(1);
  }

  var inputPath = cmd[inputPathKey];
  var outputPath = cmd[outputPathKey];
  if (inputPath != null || outputPath != null) {
    if (inputPath == null || outputPath == null) {
      logger.e("Directory mode needs both --input_path and --output_path");
      exit(1);
    }
    exit(await runDirectoryMode(
        problems: problems,
        problem: problem as String,
        inputPath: inputPath,
        outputPath: outputPath,
        silentMode: cmd[silentKey]!));
  }

  if (input == null || output == null) {
    logger.e(
        "Single-file mode needs --input and --output (or use --input_path/--output_path for directory mode)");
    exit(1);
  }

  await runWorker(
      solutionFactory: problems[problem]!,
      inputFile: input,
      outputFile: output,
      silentMode: cmd[silentKey]!);
  exit(0);
}
