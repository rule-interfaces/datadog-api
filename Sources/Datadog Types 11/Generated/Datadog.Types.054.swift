public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2ListDTOData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsBanditV2ListDTODataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsBanditV2ListDTOData.TypeValue

        public init(attributes: Datadog.ExperimentsBanditV2ListDTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .bandits
        }

        private init(attributes: Datadog.ExperimentsBanditV2ListDTODataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsBanditV2ListDTOData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExperimentsBanditV2ListDTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsBanditV2ListDTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bandits
    }
}
