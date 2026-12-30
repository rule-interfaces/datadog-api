public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalStartResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleProposalStartResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SecurityMonitoringRuleProposalStartResponseData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleProposalStartResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleProposals
        }

        private init(
            attributes: Datadog.SecurityMonitoringRuleProposalStartResponseAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.SecurityMonitoringRuleProposalStartResponseData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleProposalStartResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleProposalStartResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleProposals = "rule_proposals"
    }
}
