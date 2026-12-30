public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCoveredExperimentV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsCoveredExperimentV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsCoveredExperimentV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsCoveredExperimentV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experiments
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsCoveredExperimentV2DTOData.TypeValue, attributes: Datadog.ExperimentsCoveredExperimentV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsCoveredExperimentV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCoveredExperimentV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experiments
    }
}
