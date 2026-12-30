public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTenancyConfigDataAttributes: Hashable, Sendable, JSON.Coded {
        public var authCredentials: Datadog.CreateTenancyConfigDataAttributesAuthCredentials
        public var homeRegion: String
        public var userOcid: String
        public var configVersion: Int64?
        public var costCollectionEnabled: Bool?
        public var ddCompartmentId: String?
        public var ddStackId: String?
        public var logsConfig: Datadog.CreateTenancyConfigDataAttributesLogsConfig?
        public var metricsConfig: Datadog.CreateTenancyConfigDataAttributesMetricsConfig?
        public var regionsConfig: Datadog.CreateTenancyConfigDataAttributesRegionsConfig?
        public var resourceCollectionEnabled: Bool?

        public init(
            authCredentials: Datadog.CreateTenancyConfigDataAttributesAuthCredentials,
            homeRegion: String,
            userOcid: String,
            configVersion: Int64? = nil,
            costCollectionEnabled: Bool? = nil,
            ddCompartmentId: String? = nil,
            ddStackId: String? = nil,
            logsConfig: Datadog.CreateTenancyConfigDataAttributesLogsConfig? = nil,
            metricsConfig: Datadog.CreateTenancyConfigDataAttributesMetricsConfig? = nil,
            regionsConfig: Datadog.CreateTenancyConfigDataAttributesRegionsConfig? = nil,
            resourceCollectionEnabled: Bool? = nil
        ) {
            self.authCredentials = authCredentials
            self.homeRegion = homeRegion
            self.userOcid = userOcid
            self.configVersion = configVersion
            self.costCollectionEnabled = costCollectionEnabled
            self.ddCompartmentId = ddCompartmentId
            self.ddStackId = ddStackId
            self.logsConfig = logsConfig
            self.metricsConfig = metricsConfig
            self.regionsConfig = regionsConfig
            self.resourceCollectionEnabled = resourceCollectionEnabled
        }
    }
}
