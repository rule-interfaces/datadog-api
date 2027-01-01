public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestHistoryPolicyMeta: Hashable, Sendable, JSON.Coded {
        public var branches: [String]?
        public var config: Datadog.FlakyTestHistoryPolicyMetaConfig?
        public var daysActive: Int32?
        public var daysWithoutFlake: Int32?
        public var failureRate: Double?
        public var state: String?
        public var totalRuns: Int32?

        public init(
            branches: [String]? = nil,
            config: Datadog.FlakyTestHistoryPolicyMetaConfig? = nil,
            daysActive: Int32? = nil,
            daysWithoutFlake: Int32? = nil,
            failureRate: Double? = nil,
            state: String? = nil,
            totalRuns: Int32? = nil
        ) {
            self.branches = branches
            self.config = config
            self.daysActive = daysActive
            self.daysWithoutFlake = daysWithoutFlake
            self.failureRate = failureRate
            self.state = state
            self.totalRuns = totalRuns
        }
    }
}
