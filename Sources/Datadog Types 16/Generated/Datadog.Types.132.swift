public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditPolicyHistoryV2DTOData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsBanditPolicyHistoryV2DTOData.TypeValue

        public init(attributes: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .banditPolicies
        }

        private init(
            attributes: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.ExperimentsBanditPolicyHistoryV2DTOData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case banditPolicies = "bandit-policies"
    }
}
