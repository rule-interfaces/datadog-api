public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageServiceNowIncidentRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OnCallPageServiceNowIncidentRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .serviceNowIncidents
        }

        private init(id: String, type: Datadog.OnCallPageServiceNowIncidentRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OnCallPageServiceNowIncidentRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OnCallPageServiceNowIncidentRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceNowIncidents = "service_now_incidents"
    }
}
