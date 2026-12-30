import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHealthFieldGates: Hashable, Sendable, JSON.Coded {
        @Named("allZero")
        public var allZero: Bool
        @Named("dowMisaligned")
        public var dowMisaligned: Bool
        public var drift: Bool
        @Named("fieldTooNew")
        public var fieldTooNew: Bool
        @Named("insufficientActivity")
        public var insufficientActivity: Bool
        @Named("noBaseline")
        public var noBaseline: Bool
        @Named("scopeSelfDrift")
        public var scopeSelfDrift: Bool
        @Named("scopeSelfTooNew")
        public var scopeSelfTooNew: Bool
        @Named("scopeZeroTrailing")
        public var scopeZeroTrailing: Bool
        @Named("trailingSilence")
        public var trailingSilence: Bool

        public init(
            allZero: Bool,
            dowMisaligned: Bool,
            drift: Bool,
            fieldTooNew: Bool,
            insufficientActivity: Bool,
            noBaseline: Bool,
            scopeSelfDrift: Bool,
            scopeSelfTooNew: Bool,
            scopeZeroTrailing: Bool,
            trailingSilence: Bool
        ) {
            self.allZero = allZero
            self.dowMisaligned = dowMisaligned
            self.drift = drift
            self.fieldTooNew = fieldTooNew
            self.insufficientActivity = insufficientActivity
            self.noBaseline = noBaseline
            self.scopeSelfDrift = scopeSelfDrift
            self.scopeSelfTooNew = scopeSelfTooNew
            self.scopeZeroTrailing = scopeZeroTrailing
            self.trailingSilence = trailingSilence
        }
    }
}
