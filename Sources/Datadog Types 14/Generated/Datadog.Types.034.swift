public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalStartRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleProposalStartRequestAttributes
        public let type: Datadog.SecurityMonitoringRuleProposalStartRequestData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleProposalStartRequestAttributes) {
            self.attributes = attributes
            self.type = .ruleProposals
        }

        private init(attributes: Datadog.SecurityMonitoringRuleProposalStartRequestAttributes, type: Datadog.SecurityMonitoringRuleProposalStartRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleProposalStartRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleProposalStartRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleProposals = "rule_proposals"
    }
}
