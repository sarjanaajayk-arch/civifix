import 'package:civicfix_server/src/generated/protocol.dart';
import 'package:civicfix_server/src/services/assignment_service.dart';
import 'package:test/test.dart';

void main() {
  final now = DateTime.utc(2026, 12, 19, 10, 0);

  Officer makeOfficer({
    required int id,
    int cityId = 1,
    int departmentId = 10,
    int maxActive = 10,
    bool isAvailable = true,
    bool isActive = true,
    DateTime? lastAssignedAt,
  }) {
    return Officer(
      id: id,
      userProfileId: id,
      cityId: cityId,
      departmentId: departmentId,
      designation: 'Field Engineer',
      maxActiveComplaints: maxActive,
      isAvailable: isAvailable,
      isActive: isActive,
      lastAssignedAt: lastAssignedAt,
      createdAt: now,
      updatedAt: now,
    );
  }

  group('AssignmentService.selectBestCandidate', () {
    test(
      'excludes officers outside city, department, or ward jurisdiction',
      () {
        final wrongCity = OfficerCandidate(
          officer: makeOfficer(id: 1, cityId: 2),
          coveredWardIds: {100},
          activeComplaintCount: 0,
        );
        final wrongDept = OfficerCandidate(
          officer: makeOfficer(id: 2, departmentId: 99),
          coveredWardIds: {100},
          activeComplaintCount: 0,
        );
        final wrongWard = OfficerCandidate(
          officer: makeOfficer(id: 3),
          coveredWardIds: {101},
          activeComplaintCount: 0,
        );
        final eligible = OfficerCandidate(
          officer: makeOfficer(id: 4),
          coveredWardIds: {100},
          activeComplaintCount: 5,
        );

        final selected = AssignmentService.selectBestCandidate(
          candidates: [wrongCity, wrongDept, wrongWard, eligible],
          cityId: 1,
          departmentId: 10,
          wardId: 100,
        );
        expect(selected?.officer.id, 4);
      },
    );

    test(
      'prefers officer with lowest workload ratio and excludes unavailable/full officers',
      () {
        final unavailable = OfficerCandidate(
          officer: makeOfficer(id: 1, isAvailable: false),
          coveredWardIds: {100},
          activeComplaintCount: 0,
        );
        final atCapacity = OfficerCandidate(
          officer: makeOfficer(id: 2, maxActive: 3),
          coveredWardIds: {100},
          activeComplaintCount: 3,
        );
        final busy = OfficerCandidate(
          officer: makeOfficer(id: 3, maxActive: 10),
          coveredWardIds: {100},
          activeComplaintCount: 8, // 0.80
        );
        final lighter = OfficerCandidate(
          officer: makeOfficer(id: 4, maxActive: 4),
          coveredWardIds: {100},
          activeComplaintCount: 1, // 0.25
        );

        final selected = AssignmentService.selectBestCandidate(
          candidates: [unavailable, atCapacity, busy, lighter],
          cityId: 1,
          departmentId: 10,
          wardId: 100,
        );
        expect(selected?.officer.id, 4);
      },
    );

    test('uses oldest lastAssignedAt as deterministic tie-breaker', () {
      final recent = OfficerCandidate(
        officer: makeOfficer(
          id: 1,
          lastAssignedAt: now.subtract(const Duration(minutes: 10)),
        ),
        coveredWardIds: {100},
        activeComplaintCount: 2,
      );
      final older = OfficerCandidate(
        officer: makeOfficer(
          id: 2,
          lastAssignedAt: now.subtract(const Duration(hours: 2)),
        ),
        coveredWardIds: {100},
        activeComplaintCount: 2,
      );

      final selected = AssignmentService.selectBestCandidate(
        candidates: [recent, older],
        cityId: 1,
        departmentId: 10,
        wardId: 100,
      );
      expect(selected?.officer.id, 2);
    });

    test('returns null when no eligible officer exists', () {
      final selected = AssignmentService.selectBestCandidate(
        candidates: [
          OfficerCandidate(
            officer: makeOfficer(id: 1, isAvailable: false),
            coveredWardIds: {100},
            activeComplaintCount: 0,
          ),
        ],
        cityId: 1,
        departmentId: 10,
        wardId: 100,
      );
      expect(selected, isNull);
    });
  });
}
