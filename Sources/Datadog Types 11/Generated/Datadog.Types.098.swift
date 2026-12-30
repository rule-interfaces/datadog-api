public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalIncidentSettingsDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GlobalIncidentSettingsAttributesResponse
        public var id: String
        public let type: Datadog.GlobalIncidentSettingsDataResponse.TypeValue

        public init(attributes: Datadog.GlobalIncidentSettingsAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .incidentsGlobalSettings
        }

        private init(attributes: Datadog.GlobalIncidentSettingsAttributesResponse, id: String, type: Datadog.GlobalIncidentSettingsDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GlobalIncidentSettingsDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GlobalIncidentSettingsDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsGlobalSettings = "incidents_global_settings"
    }
}
