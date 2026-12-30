public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerInvestigationResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var investigationId: String

        public init(investigationId: String) {
            self.investigationId = investigationId
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesAttemptToFix: Hashable, Sendable, JSON.Coded {
        public var retries: Int64?

        public init(retries: Int64? = nil) {
            self.retries = retries
        }
    }
}
