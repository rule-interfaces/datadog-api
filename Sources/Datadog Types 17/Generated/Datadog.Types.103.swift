public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentV2ListDTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsExperimentV2ListDTOData.TypeValue
        public var attributes: Datadog.ExperimentsExperimentV2ListDTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsExperimentV2ListDTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experiments
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsExperimentV2ListDTOData.TypeValue, attributes: Datadog.ExperimentsExperimentV2ListDTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsExperimentV2ListDTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsExperimentV2ListDTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
