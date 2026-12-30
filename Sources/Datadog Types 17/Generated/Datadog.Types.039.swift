public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormPatchDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTransitionFormPatchDataAttributesRequest
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentTransitionFormPatchDataRequest.TypeValue

        public init(attributes: Datadog.IncidentTransitionFormPatchDataAttributesRequest, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .transitionForms
        }

        private init(
            attributes: Datadog.IncidentTransitionFormPatchDataAttributesRequest,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentTransitionFormPatchDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentTransitionFormPatchDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTransitionFormPatchDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transitionForms = "transition_forms"
    }
}
