public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormIncidentTypeRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.IncidentTransitionFormIncidentTypeRelationshipData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.type = .incidentTypes
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.IncidentTransitionFormIncidentTypeRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentTransitionFormIncidentTypeRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTransitionFormIncidentTypeRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTypes = "incident_types"
    }
}
