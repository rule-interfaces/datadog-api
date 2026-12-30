public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var includeOptInLabels: Bool?
        public var namespacesToInclude: String?

        public init(includeOptInLabels: Bool? = nil, namespacesToInclude: String? = nil) {
            self.includeOptInLabels = includeOptInLabels
            self.namespacesToInclude = namespacesToInclude
        }
    }
}
