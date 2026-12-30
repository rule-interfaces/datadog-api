public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var estimatedCount: Int64
        public var maxRecoverableSessions: Int64

        public init(estimatedCount: Int64, maxRecoverableSessions: Int64) {
            self.estimatedCount = estimatedCount
            self.maxRecoverableSessions = maxRecoverableSessions
        }
    }
}
