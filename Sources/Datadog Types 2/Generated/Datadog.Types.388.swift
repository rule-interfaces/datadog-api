public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksDataObservabilityQualityMonitoringIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var doCrawlersCron: String?
        public var syncSystemCatalog: Bool?

        public init(doCrawlersCron: String? = nil, syncSystemCatalog: Bool? = nil) {
            self.doCrawlersCron = doCrawlersCron
            self.syncSystemCatalog = syncSystemCatalog
        }
    }
}
