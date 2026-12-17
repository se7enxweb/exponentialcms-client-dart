//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsProcess {
  /// Returns a new [WorkflowsProcess] instance.
  WorkflowsProcess({
    required this.id,
    required this.status,
    required this.contentId,
    required this.version,
    required this.contentName,
    required this.contentExists,
    required this.userId,
    required this.userName,
    required this.workflowId,
    required this.workflowName,
    required this.step,
    required this.created,
    required this.modified,
    required this.stuck,
    required this.approvalItemId,
    required this.waitingFor,
  });

  int id;

  WorkflowsStatus status;

  int? contentId;

  int? version;

  /// null: the content is gone or the requester may not read it.
  String? contentName;

  bool contentExists;

  int? userId;

  String? userName;

  int workflowId;

  String workflowName;

  WorkflowsStep step;

  DateTime created;

  DateTime modified;

  /// Not ended and idle for more than a day.
  bool stuck;

  /// The collaboration item of an approval it waits in.
  int? approvalItemId;

  String waitingFor;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsProcess &&
          other.id == id &&
          other.status == status &&
          other.contentId == contentId &&
          other.version == version &&
          other.contentName == contentName &&
          other.contentExists == contentExists &&
          other.userId == userId &&
          other.userName == userName &&
          other.workflowId == workflowId &&
          other.workflowName == workflowName &&
          other.step == step &&
          other.created == created &&
          other.modified == modified &&
          other.stuck == stuck &&
          other.approvalItemId == approvalItemId &&
          other.waitingFor == waitingFor;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (status.hashCode) +
      (contentId == null ? 0 : contentId!.hashCode) +
      (version == null ? 0 : version!.hashCode) +
      (contentName == null ? 0 : contentName!.hashCode) +
      (contentExists.hashCode) +
      (userId == null ? 0 : userId!.hashCode) +
      (userName == null ? 0 : userName!.hashCode) +
      (workflowId.hashCode) +
      (workflowName.hashCode) +
      (step.hashCode) +
      (created.hashCode) +
      (modified.hashCode) +
      (stuck.hashCode) +
      (approvalItemId == null ? 0 : approvalItemId!.hashCode) +
      (waitingFor.hashCode);

  @override
  String toString() =>
      'WorkflowsProcess[id=$id, status=$status, contentId=$contentId, version=$version, contentName=$contentName, contentExists=$contentExists, userId=$userId, userName=$userName, workflowId=$workflowId, workflowName=$workflowName, step=$step, created=$created, modified=$modified, stuck=$stuck, approvalItemId=$approvalItemId, waitingFor=$waitingFor]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'status'] = this.status;
    if (this.contentId != null) {
      json[r'contentId'] = this.contentId;
    } else {
      json[r'contentId'] = null;
    }
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    if (this.contentName != null) {
      json[r'contentName'] = this.contentName;
    } else {
      json[r'contentName'] = null;
    }
    json[r'contentExists'] = this.contentExists;
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    if (this.userName != null) {
      json[r'userName'] = this.userName;
    } else {
      json[r'userName'] = null;
    }
    json[r'workflowId'] = this.workflowId;
    json[r'workflowName'] = this.workflowName;
    json[r'step'] = this.step;
    json[r'created'] = this.created.toUtc().toIso8601String();
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    json[r'stuck'] = this.stuck;
    if (this.approvalItemId != null) {
      json[r'approvalItemId'] = this.approvalItemId;
    } else {
      json[r'approvalItemId'] = null;
    }
    json[r'waitingFor'] = this.waitingFor;
    return json;
  }

  /// Returns a new [WorkflowsProcess] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsProcess? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsProcess[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsProcess[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsProcess(
        id: mapValueOfType<int>(json, r'id')!,
        status: WorkflowsStatus.fromJson(json[r'status'])!,
        contentId: mapValueOfType<int>(json, r'contentId'),
        version: mapValueOfType<int>(json, r'version'),
        contentName: mapValueOfType<String>(json, r'contentName'),
        contentExists: mapValueOfType<bool>(json, r'contentExists')!,
        userId: mapValueOfType<int>(json, r'userId'),
        userName: mapValueOfType<String>(json, r'userName'),
        workflowId: mapValueOfType<int>(json, r'workflowId')!,
        workflowName: mapValueOfType<String>(json, r'workflowName')!,
        step: WorkflowsStep.fromJson(json[r'step'])!,
        created: mapDateTime(json, r'created', r'')!,
        modified: mapDateTime(json, r'modified', r'')!,
        stuck: mapValueOfType<bool>(json, r'stuck')!,
        approvalItemId: mapValueOfType<int>(json, r'approvalItemId'),
        waitingFor: mapValueOfType<String>(json, r'waitingFor')!,
      );
    }
    return null;
  }

  static List<WorkflowsProcess> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsProcess>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsProcess.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsProcess> mapFromJson(dynamic json) {
    final map = <String, WorkflowsProcess>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsProcess.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsProcess-objects as value to a dart map
  static Map<String, List<WorkflowsProcess>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsProcess>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsProcess.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'status',
    'contentId',
    'version',
    'contentName',
    'contentExists',
    'userId',
    'userName',
    'workflowId',
    'workflowName',
    'step',
    'created',
    'modified',
    'stuck',
    'approvalItemId',
    'waitingFor',
  };
}
