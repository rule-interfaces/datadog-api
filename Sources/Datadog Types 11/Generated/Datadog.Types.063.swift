public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentHoldoutV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsExperimentHoldoutV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experimentHoldouts
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsExperimentHoldoutV2DTOData.TypeValue, attributes: Datadog.ExperimentsExperimentHoldoutV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsExperimentHoldoutV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentHoldouts = "experiment-holdouts"
    }
}
