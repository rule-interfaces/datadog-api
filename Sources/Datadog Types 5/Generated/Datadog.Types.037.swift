public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorThresholds: Hashable, Sendable, JSON.Coded {
        public var critical: Double?
        public var criticalQuery: String?
        public var criticalRecovery: Double?
        public var criticalRecoveryQuery: String?
        public var ok: Double?
        public var unknown: Double?
        public var warning: Double?
        public var warningRecovery: Double?

        public init(
            critical: Double? = nil,
            criticalQuery: String? = nil,
            criticalRecovery: Double? = nil,
            criticalRecoveryQuery: String? = nil,
            ok: Double? = nil,
            unknown: Double? = nil,
            warning: Double? = nil,
            warningRecovery: Double? = nil
        ) {
            self.critical = critical
            self.criticalQuery = criticalQuery
            self.criticalRecovery = criticalRecovery
            self.criticalRecoveryQuery = criticalRecoveryQuery
            self.ok = ok
            self.unknown = unknown
            self.warning = warning
            self.warningRecovery = warningRecovery
        }
    }
}
