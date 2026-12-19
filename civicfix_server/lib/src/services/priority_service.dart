import '../generated/protocol.dart';

/// Deterministic safety-first priority calculator.
///
/// Safety severity strictly dominates all supporting factors:
/// - critical base: 1000
/// - high base:      700
/// - moderate base:  400
/// - low base:       100
///
/// Supporting points are strictly bounded so their maximum sum (250) is
/// always less than the gap between adjacent severity tiers (300):
/// - independent supporting reports: capped at 100 (10 pts per extra distinct reporter)
/// - public impact:                  capped at 100
/// - waiting time:                   capped at 50 (1 pt per 2 hours elapsed)
class PriorityService {
  PriorityService._();

  static const int maxIndependentReportPoints = 100;
  static const int pointsPerAdditionalReporter = 10;
  static const int maxPublicImpactPoints = 100;
  static const int maxWaitingTimePoints = 50;
  static const int hoursPerWaitingPoint = 2;

  static int severityBase(SeverityLevel severity) {
    switch (severity) {
      case SeverityLevel.critical:
        return 1000;
      case SeverityLevel.high:
        return 700;
      case SeverityLevel.moderate:
        return 400;
      case SeverityLevel.low:
        return 100;
    }
  }

  static int severityRank(SeverityLevel severity) {
    switch (severity) {
      case SeverityLevel.critical:
        return 4;
      case SeverityLevel.high:
        return 3;
      case SeverityLevel.moderate:
        return 2;
      case SeverityLevel.low:
        return 1;
    }
  }

  /// Resolves the authoritative effective severity.
  ///
  /// Verified human severity always wins. Otherwise, AI suggestion cannot
  /// automatically downgrade a critical/high reported safety issue unless a
  /// human verifies it.
  static SeverityLevel resolveEffectiveSeverity({
    required SeverityLevel reportedSeverity,
    SeverityLevel? verifiedSeverity,
    SeverityLevel? aiSuggestedSeverity,
    double? aiConfidence,
    double lowConfidenceThreshold = 0.65,
  }) {
    if (verifiedSeverity != null) return verifiedSeverity;
    if (aiSuggestedSeverity == null) return reportedSeverity;

    final reportedRank = severityRank(reportedSeverity);
    final aiRank = severityRank(aiSuggestedSeverity);
    final confident = (aiConfidence ?? 0.0) >= lowConfidenceThreshold;

    // AI can escalate a hazard when confident, never auto-downgrade a safety issue.
    if (confident && aiRank > reportedRank) {
      return aiSuggestedSeverity;
    }
    if (reportedRank >= severityRank(SeverityLevel.high) &&
        aiRank < reportedRank) {
      return reportedSeverity;
    }
    return reportedSeverity;
  }

  /// Calculates priority breakdown from distinct reporter count, public impact,
  /// and waiting time.
  static PriorityBreakdown calculate({
    required SeverityLevel effectiveSeverity,
    required int distinctReporterCount,
    required int publicImpactScore,
    required DateTime submittedAt,
    DateTime? now,
  }) {
    final safeReporters = distinctReporterCount < 1 ? 1 : distinctReporterCount;
    final additionalReporters = safeReporters - 1;
    final independentPoints =
        (additionalReporters * pointsPerAdditionalReporter).clamp(
          0,
          maxIndependentReportPoints,
        );

    final impactPoints = publicImpactScore.clamp(0, maxPublicImpactPoints);

    final referenceNow = (now ?? DateTime.now().toUtc()).toUtc();
    final elapsedHours = referenceNow.difference(submittedAt.toUtc()).inHours;
    final waitingPoints = elapsedHours <= 0
        ? 0
        : (elapsedHours ~/ hoursPerWaitingPoint).clamp(0, maxWaitingTimePoints);

    final base = severityBase(effectiveSeverity);
    final total = base + independentPoints + impactPoints + waitingPoints;

    return PriorityBreakdown(
      effectiveSeverity: effectiveSeverity,
      severityBaseScore: base,
      independentReportCount: safeReporters,
      independentReportPoints: independentPoints,
      publicImpactPoints: impactPoints,
      waitingTimePoints: waitingPoints,
      totalScore: total,
    );
  }

  /// Computes distinct reporter count from a list of authenticated reporter IDs.
  static int countDistinctReporters(Iterable<String> reporterIdentifiers) {
    final distinct = reporterIdentifiers
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toSet();
    return distinct.isEmpty ? 1 : distinct.length;
  }

  /// Helper to recalculate fields on a [Complaint] instance in memory.
  static Complaint applyToComplaint(
    Complaint complaint, {
    required int distinctReporterCount,
    double lowConfidenceThreshold = 0.65,
    DateTime? now,
  }) {
    final effective = resolveEffectiveSeverity(
      reportedSeverity: complaint.reportedSeverity,
      verifiedSeverity: complaint.verifiedSeverity,
      aiSuggestedSeverity: complaint.aiSuggestedSeverity,
      aiConfidence: complaint.aiConfidence,
      lowConfidenceThreshold: lowConfidenceThreshold,
    );
    final breakdown = calculate(
      effectiveSeverity: effective,
      distinctReporterCount: distinctReporterCount,
      publicImpactScore: complaint.publicImpactScore,
      submittedAt: complaint.submittedAt,
      now: now,
    );
    return complaint.copyWith(
      severityBaseScore: breakdown.severityBaseScore,
      independentReportCount: breakdown.independentReportCount,
      publicImpactScore: breakdown.publicImpactPoints,
      waitingTimeScore: breakdown.waitingTimePoints,
      priorityScore: breakdown.totalScore,
    );
  }
}
