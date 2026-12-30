public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestHistoryPolicyMetaConfig: Hashable, Sendable, JSON.Coded {
        public var branches: [String]?
        public var daysActive: Int32?
        public var failureRate: Double?
        public var forgetBranches: [String]?
        public var requiredRuns: Int32?
        public var state: String?
        public var testServices: [String]?

        public init(
            branches: [String]? = nil,
            daysActive: Int32? = nil,
            failureRate: Double? = nil,
            forgetBranches: [String]? = nil,
            requiredRuns: Int32? = nil,
            state: String? = nil,
            testServices: [String]? = nil
        ) {
            self.branches = branches
            self.daysActive = daysActive
            self.failureRate = failureRate
            self.forgetBranches = forgetBranches
            self.requiredRuns = requiredRuns
            self.state = state
            self.testServices = testServices
        }
    }
}
