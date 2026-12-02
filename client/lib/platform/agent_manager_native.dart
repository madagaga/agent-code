import 'dart:io';

import 'package:agent_code_client/services/agent_manager.dart';

dynamic createAgentManager() {
  final executable = Platform.resolvedExecutable;
  final separator = Platform.pathSeparator;
  final directory = executable.substring(0, executable.lastIndexOf(separator));
  return AgentManager(bundledPath: '$directory${separator}agent.exe');
}
