public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var error: Datadog.SecurityMonitoringRuleProposalError?
        public var rule: JSON?

        public init(status: String, error: Datadog.SecurityMonitoringRuleProposalError? = nil, rule: JSON? = nil) {
            self.status = status
            self.error = error
            self.rule = rule
        }
    }
}
