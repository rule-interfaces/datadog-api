public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringRuleProposalResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.SecurityMonitoringRuleProposalResponseData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringRuleProposalResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleProposals
        }

        private init(
            attributes: Datadog.SecurityMonitoringRuleProposalResponseAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.SecurityMonitoringRuleProposalResponseData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringRuleProposalResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringRuleProposalResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleProposals = "rule_proposals"
    }
}
