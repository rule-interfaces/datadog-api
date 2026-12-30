public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalIncidentSettingsDataRequest: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GlobalIncidentSettingsDataRequest.TypeValue
        public var attributes: Datadog.GlobalIncidentSettingsAttributesRequest?

        public init(attributes: Datadog.GlobalIncidentSettingsAttributesRequest? = nil) {
            self.attributes = attributes
            self.type = .incidentsGlobalSettings
        }

        private init(type: Datadog.GlobalIncidentSettingsDataRequest.TypeValue, attributes: Datadog.GlobalIncidentSettingsAttributesRequest?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GlobalIncidentSettingsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GlobalIncidentSettingsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentsGlobalSettings = "incidents_global_settings"
    }
}
