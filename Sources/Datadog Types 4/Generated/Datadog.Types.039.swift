public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentConfigurationPatchDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var executeIntegrations: Bool?
        public var executeNotificationRules: Bool?
        public var includeInAnalytics: Bool?
        public var includeInSearch: Bool?

        public init(executeIntegrations: Bool? = nil, executeNotificationRules: Bool? = nil, includeInAnalytics: Bool? = nil, includeInSearch: Bool? = nil) {
            self.executeIntegrations = executeIntegrations
            self.executeNotificationRules = executeNotificationRules
            self.includeInAnalytics = includeInAnalytics
            self.includeInSearch = includeInSearch
        }
    }
}
