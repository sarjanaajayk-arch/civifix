import 'package:civicfix_server/src/generated/protocol.dart';
import 'package:civicfix_server/src/services/priority_service.dart';
import 'package:test/test.dart';

void main() {
  group('PriorityService', () {
    final submitted = DateTime.utc(2026, 12, 19, 8, 0);
    final now = DateTime.utc(
      2026,
      12,
      29,
      8,
      0,
    ); // 240h elapsed (hits waiting cap)

    test(
      'one critical complaint outranks a high complaint with 1000 reports, max impact, and max waiting time',
      () {
        final critical = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.critical,
          distinctReporterCount: 1,
          publicImpactScore: 0,
          submittedAt: submitted,
          now: submitted,
        );

        final heavilyReportedHigh = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.high,
          distinctReporterCount: 1000,
          publicImpactScore: 100,
          submittedAt: submitted,
          now: now,
        );

        expect(critical.totalScore, 1000);
        expect(heavilyReportedHigh.totalScore, 950); // 700 + 100 + 100 + 50
        expect(
          critical.totalScore,
          greaterThan(heavilyReportedHigh.totalScore),
        );
      },
    );

    test(
      'severity tiers strictly dominate lower tiers regardless of report volume',
      () {
        final high = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.high,
          distinctReporterCount: 1,
          publicImpactScore: 0,
          submittedAt: submitted,
          now: submitted,
        );
        final maxModerate = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.moderate,
          distinctReporterCount: 500,
          publicImpactScore: 100,
          submittedAt: submitted,
          now: now,
        );
        final moderate = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.moderate,
          distinctReporterCount: 1,
          publicImpactScore: 0,
          submittedAt: submitted,
          now: submitted,
        );
        final maxLow = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.low,
          distinctReporterCount: 500,
          publicImpactScore: 100,
          submittedAt: submitted,
          now: now,
        );

        expect(high.totalScore, greaterThan(maxModerate.totalScore));
        expect(moderate.totalScore, greaterThan(maxLow.totalScore));
      },
    );

    test(
      'repeated reports by the same citizen do not inflate distinct reporter count',
      () {
        final distinct = PriorityService.countDistinctReporters([
          'citizen-1',
          'citizen-1',
          'citizen-1',
          ' citizen-1 ',
          'citizen-2',
        ]);
        expect(distinct, 2);

        final breakdown = PriorityService.calculate(
          effectiveSeverity: SeverityLevel.moderate,
          distinctReporterCount: distinct,
          publicImpactScore: 0,
          submittedAt: submitted,
          now: submitted,
        );
        expect(
          breakdown.independentReportPoints,
          10,
        ); // Only 1 extra unique reporter
      },
    );

    test('waiting time increases priority gradually and caps at 50 points', () {
      final fresh = PriorityService.calculate(
        effectiveSeverity: SeverityLevel.low,
        distinctReporterCount: 1,
        publicImpactScore: 0,
        submittedAt: submitted,
        now: submitted,
      );
      final after10Hours = PriorityService.calculate(
        effectiveSeverity: SeverityLevel.low,
        distinctReporterCount: 1,
        publicImpactScore: 0,
        submittedAt: submitted,
        now: submitted.add(const Duration(hours: 10)),
      );
      final after1000Hours = PriorityService.calculate(
        effectiveSeverity: SeverityLevel.low,
        distinctReporterCount: 1,
        publicImpactScore: 0,
        submittedAt: submitted,
        now: submitted.add(const Duration(hours: 1000)),
      );

      expect(fresh.waitingTimePoints, 0);
      expect(after10Hours.waitingTimePoints, 5);
      expect(after1000Hours.waitingTimePoints, 50);
    });

    test(
      'AI suggestion cannot auto-downgrade a critical/high reported safety issue',
      () {
        final resolved = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: SeverityLevel.critical,
          aiSuggestedSeverity: SeverityLevel.low,
          aiConfidence: 0.99,
        );
        expect(resolved, SeverityLevel.critical);

        final escalated = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: SeverityLevel.low,
          aiSuggestedSeverity: SeverityLevel.critical,
          aiConfidence: 0.90,
        );
        expect(escalated, SeverityLevel.critical);

        final uncertainEscalation = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: SeverityLevel.low,
          aiSuggestedSeverity: SeverityLevel.critical,
          aiConfidence: 0.40,
        );
        expect(uncertainEscalation, SeverityLevel.low);

        final humanVerified = PriorityService.resolveEffectiveSeverity(
          reportedSeverity: SeverityLevel.critical,
          verifiedSeverity: SeverityLevel.moderate,
          aiSuggestedSeverity: SeverityLevel.low,
          aiConfidence: 0.99,
        );
        expect(humanVerified, SeverityLevel.moderate);
      },
    );
  });
}
