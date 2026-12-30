public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTransitionFormDataAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentTransitionFormDataResponse.TypeValue
        public var relationships: Datadog.IncidentTransitionFormRelationshipsResponse?

        public init(
            attributes: Datadog.IncidentTransitionFormDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.IncidentTransitionFormRelationshipsResponse? = nil
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .transitionForms
        }

        private init(
            attributes: Datadog.IncidentTransitionFormDataAttributesResponse,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.IncidentTransitionFormDataResponse.TypeValue,
            relationships: Datadog.IncidentTransitionFormRelationshipsResponse?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentTransitionFormDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTransitionFormDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transitionForms = "transition_forms"
    }
}
