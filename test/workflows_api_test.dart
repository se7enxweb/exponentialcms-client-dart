//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

import 'package:exponentialcms_client/api.dart';
import 'package:test/test.dart';


/// tests for WorkflowsApi
void main() {
  // final instance = WorkflowsApi();

  group('tests for WorkflowsApi', () {
    // One workflow with its events in order and the triggers that start it.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsDetail> workflowsGet(int id, { String ifNoneMatch }) async
    test('test workflowsGet', () async {
      // TODO
    });

    // The workflows, by name, with their groups and how many events each has.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsList> workflowsList({ int groupId, String ifNoneMatch }) async
    test('test workflowsList', () async {
      // TODO
    });

    // One workflow process and what it waits for.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsProcess> workflowsProcess(int id, { String ifNoneMatch }) async
    test('test workflowsProcess', () async {
      // TODO
    });

    // The workflow processes of a status (waiting, stopped or all), oldest first, with the overview of the process list.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsProcesses> workflowsProcesses({ String status, int limit, int offset, String ifNoneMatch }) async
    test('test workflowsProcesses', () async {
      // TODO
    });

    // Cancels a process as the process list does: a pending version becomes a draft again, its approval leaves the inbox, nothing is published.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsCancelled> workflowsProcessesCancel(int id) async
    test('test workflowsProcessesCancel', () async {
      // TODO
    });

    // Every trigger: the operation, before or after it, in words, and the workflow it starts.
    //
    // Optional: part of the feature set workflows; a site that has not switched it on (rest.ini [ApiOperationSettings] EnabledSetList[]) answers 404.
    //
    //Future<WorkflowsTriggers> workflowsTriggers({ String ifNoneMatch }) async
    test('test workflowsTriggers', () async {
      // TODO
    });

  });
}
