public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTypeAttributes
        public let type: Datadog.IncidentTypeCreateData.TypeValue

        public init(attributes: Datadog.IncidentTypeAttributes) {
            self.attributes = attributes
            self.type = .incidentTypes
        }

        private init(attributes: Datadog.IncidentTypeAttributes, type: Datadog.IncidentTypeCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentTypeCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTypeCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTypes = "incident_types"
    }
}
