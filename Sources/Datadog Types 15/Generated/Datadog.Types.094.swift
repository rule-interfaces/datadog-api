public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTenancyConfigDataAttributes: Hashable, Sendable, JSON.Coded {
        public var authCredentials: Datadog.UpdateTenancyConfigDataAttributesAuthCredentials?
        public var costCollectionEnabled: Bool?
        public var homeRegion: String?
        public var logsConfig: Datadog.UpdateTenancyConfigDataAttributesLogsConfig?
        public var metricsConfig: Datadog.UpdateTenancyConfigDataAttributesMetricsConfig?
        public var regionsConfig: Datadog.UpdateTenancyConfigDataAttributesRegionsConfig?
        public var resourceCollectionEnabled: Bool?
        public var userOcid: String?

        public init(
            authCredentials: Datadog.UpdateTenancyConfigDataAttributesAuthCredentials? = nil,
            costCollectionEnabled: Bool? = nil,
            homeRegion: String? = nil,
            logsConfig: Datadog.UpdateTenancyConfigDataAttributesLogsConfig? = nil,
            metricsConfig: Datadog.UpdateTenancyConfigDataAttributesMetricsConfig? = nil,
            regionsConfig: Datadog.UpdateTenancyConfigDataAttributesRegionsConfig? = nil,
            resourceCollectionEnabled: Bool? = nil,
            userOcid: String? = nil
        ) {
            self.authCredentials = authCredentials
            self.costCollectionEnabled = costCollectionEnabled
            self.homeRegion = homeRegion
            self.logsConfig = logsConfig
            self.metricsConfig = metricsConfig
            self.regionsConfig = regionsConfig
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.userOcid = userOcid
        }
    }
}
