public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypePatchData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTypeUpdateAttributes
        public var id: String
        public let type: Datadog.IncidentTypePatchData.TypeValue

        public init(attributes: Datadog.IncidentTypeUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .incidentTypes
        }

        private init(attributes: Datadog.IncidentTypeUpdateAttributes, id: String, type: Datadog.IncidentTypePatchData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IncidentTypePatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTypePatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTypes = "incident_types"
    }
}
