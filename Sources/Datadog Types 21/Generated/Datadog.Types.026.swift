public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTransitionFormDataAttributesRequest
        public var relationships: Datadog.IncidentTransitionFormRelationshipsRequest
        public let type: Datadog.IncidentTransitionFormDataRequest.TypeValue

        public init(attributes: Datadog.IncidentTransitionFormDataAttributesRequest, relationships: Datadog.IncidentTransitionFormRelationshipsRequest) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .transitionForms
        }

        private init(
            attributes: Datadog.IncidentTransitionFormDataAttributesRequest,
            relationships: Datadog.IncidentTransitionFormRelationshipsRequest,
            type: Datadog.IncidentTransitionFormDataRequest.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.IncidentTransitionFormDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTransitionFormDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transitionForms = "transition_forms"
    }
}
