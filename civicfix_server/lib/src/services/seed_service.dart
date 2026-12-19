import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Idempotent demo seed helper for Hyderabad, India.
///
/// NOTE: These are demo municipal configuration records only — CivicFix does
/// not claim official GHMC API access or official municipal SLA targets.
class SeedService {
  SeedService._();

  static Future<City> ensureHyderabadDemoData(Session session) async {
    final now = DateTime.now().toUtc();

    var city = await City.db.findFirstRow(
      session,
      where: (t) => t.code.equals('HYD'),
    );
    city ??= await City.db.insertRow(
      session,
      City(
        name: 'Hyderabad',
        code: 'HYD',
        state: 'Telangana',
        countryCode: 'IN',
        timezone: 'Asia/Kolkata',
        isActive: true,
        createdAt: now,
      ),
    );

    final cityId = city.id!;
    final departments = <({String name, String code, String desc})>[
      (
        name: 'Roads and Infrastructure',
        code: 'ROADS',
        desc: 'Potholes, damaged roads, footpaths, and signage.',
      ),
      (
        name: 'Water Supply',
        code: 'WATER',
        desc: 'Water pipe leaks, low pressure, and contamination.',
      ),
      (
        name: 'Sanitation',
        code: 'SAN',
        desc: 'Overflowing garbage bins and waste collection issues.',
      ),
      (
        name: 'Drainage',
        code: 'DRAIN',
        desc: 'Blocked storm drains, sewage overflows, and waterlogging.',
      ),
      (
        name: 'Street Lighting',
        code: 'LIGHT',
        desc: 'Broken streetlights and dark public stretches.',
      ),
    ];

    for (final d in departments) {
      final exists = await Department.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(cityId) & t.code.equals(d.code),
      );
      if (exists == null) {
        await Department.db.insertRow(
          session,
          Department(
            cityId: cityId,
            name: d.name,
            code: d.code,
            description: d.desc,
            isActive: true,
            createdAt: now,
          ),
        );
      }
    }

    final wards =
        <({String name, String code, String circle, double lat, double lng})>[
          (
            name: 'Jubilee Hills',
            code: 'HYD-W095',
            circle: 'Circle 18',
            lat: 17.4312,
            lng: 78.4071,
          ),
          (
            name: 'Banjara Hills',
            code: 'HYD-W093',
            circle: 'Circle 18',
            lat: 17.4156,
            lng: 78.4347,
          ),
          (
            name: 'Madhapur',
            code: 'HYD-W107',
            circle: 'Circle 20',
            lat: 17.4483,
            lng: 78.3915,
          ),
          (
            name: 'Gachibowli',
            code: 'HYD-W104',
            circle: 'Circle 20',
            lat: 17.4401,
            lng: 78.3489,
          ),
          (
            name: 'Begumpet',
            code: 'HYD-W149',
            circle: 'Circle 30',
            lat: 17.4447,
            lng: 78.4664,
          ),
        ];

    for (final w in wards) {
      final exists = await Ward.db.findFirstRow(
        session,
        where: (t) => t.cityId.equals(cityId) & t.code.equals(w.code),
      );
      if (exists == null) {
        await Ward.db.insertRow(
          session,
          Ward(
            cityId: cityId,
            name: w.name,
            code: w.code,
            circleName: w.circle,
            centerLatitude: w.lat,
            centerLongitude: w.lng,
            isActive: true,
            createdAt: now,
          ),
        );
      }
    }

    // Configurable demo SLA targets (clearly labeled as demo defaults, not official GHMC SLAs).
    final defaultSlas = <({SeverityLevel sev, int respMin, int resMin})>[
      (sev: SeverityLevel.critical, respMin: 30, resMin: 240),
      (sev: SeverityLevel.high, respMin: 120, resMin: 720),
      (sev: SeverityLevel.moderate, respMin: 360, resMin: 2880),
      (sev: SeverityLevel.low, respMin: 1440, resMin: 7200),
    ];

    for (final s in defaultSlas) {
      final exists = await SlaPolicy.db.findFirstRow(
        session,
        where: (t) =>
            t.cityId.equals(cityId) &
            t.departmentId.equals(null) &
            t.severity.equals(s.sev),
      );
      if (exists == null) {
        await SlaPolicy.db.insertRow(
          session,
          SlaPolicy(
            cityId: cityId,
            departmentId: null,
            severity: s.sev,
            responseTargetMinutes: s.respMin,
            resolutionTargetMinutes: s.resMin,
            warningThresholdPercent: 75,
            isActive: true,
            createdAt: now,
            updatedAt: now,
          ),
        );
      }
    }

    return city;
  }
}
