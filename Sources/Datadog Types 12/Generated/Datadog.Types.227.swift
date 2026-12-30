public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationIncident: Hashable, Sendable, JSON.Coded {
        public var autoEscalationQuery: String?
        public var defaultIncidentCommander: String?
        public var enabled: Bool?
        public var fieldMappings: [Datadog.IntegrationIncidentFieldMappingsItems]?
        public var incidentType: String?
        public var severityConfig: Datadog.IntegrationIncidentSeverityConfig?

        public init(
            autoEscalationQuery: String? = nil,
            defaultIncidentCommander: String? = nil,
            enabled: Bool? = nil,
            fieldMappings: [Datadog.IntegrationIncidentFieldMappingsItems]? = nil,
            incidentType: String? = nil,
            severityConfig: Datadog.IntegrationIncidentSeverityConfig? = nil
        ) {
            self.autoEscalationQuery = autoEscalationQuery
            self.defaultIncidentCommander = defaultIncidentCommander
            self.enabled = enabled
            self.fieldMappings = fieldMappings
            self.incidentType = incidentType
            self.severityConfig = severityConfig
        }
    }
}
