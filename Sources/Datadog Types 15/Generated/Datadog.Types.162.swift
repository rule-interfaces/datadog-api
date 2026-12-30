public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfigDataAttributes: Hashable, Sendable, JSON.Coded {
        public var accountTags: [String]?
        public var billingPlanId: Int32?
        public var configVersion: Int64?
        public var costCollectionEnabled: Bool?
        public var ddCompartmentId: String?
        public var ddIacVersion: String?
        public var ddStackId: String?
        public var definedTags: [String]?
        public var eventsCollectionEnabled: Bool?
        public var graceResource: Datadog.TenancyConfigDataAttributesGraceResource?
        public var homeRegion: String?
        public var logsConfig: Datadog.TenancyConfigDataAttributesLogsConfig?
        public var metricsConfig: Datadog.TenancyConfigDataAttributesMetricsConfig?
        public var parentTenancyName: String?
        public var regionsConfig: Datadog.TenancyConfigDataAttributesRegionsConfig?
        public var resourceCollectionEnabled: Bool?
        public var serviceQuotaCollectionEnabled: Bool?
        public var tenancyName: String?
        public var userOcid: String?

        public init(
            accountTags: [String]? = nil,
            billingPlanId: Int32? = nil,
            configVersion: Int64? = nil,
            costCollectionEnabled: Bool? = nil,
            ddCompartmentId: String? = nil,
            ddIacVersion: String? = nil,
            ddStackId: String? = nil,
            definedTags: [String]? = nil,
            eventsCollectionEnabled: Bool? = nil,
            graceResource: Datadog.TenancyConfigDataAttributesGraceResource? = nil,
            homeRegion: String? = nil,
            logsConfig: Datadog.TenancyConfigDataAttributesLogsConfig? = nil,
            metricsConfig: Datadog.TenancyConfigDataAttributesMetricsConfig? = nil,
            parentTenancyName: String? = nil,
            regionsConfig: Datadog.TenancyConfigDataAttributesRegionsConfig? = nil,
            resourceCollectionEnabled: Bool? = nil,
            serviceQuotaCollectionEnabled: Bool? = nil,
            tenancyName: String? = nil,
            userOcid: String? = nil
        ) {
            self.accountTags = accountTags
            self.billingPlanId = billingPlanId
            self.configVersion = configVersion
            self.costCollectionEnabled = costCollectionEnabled
            self.ddCompartmentId = ddCompartmentId
            self.ddIacVersion = ddIacVersion
            self.ddStackId = ddStackId
            self.definedTags = definedTags
            self.eventsCollectionEnabled = eventsCollectionEnabled
            self.graceResource = graceResource
            self.homeRegion = homeRegion
            self.logsConfig = logsConfig
            self.metricsConfig = metricsConfig
            self.parentTenancyName = parentTenancyName
            self.regionsConfig = regionsConfig
            self.resourceCollectionEnabled = resourceCollectionEnabled
            self.serviceQuotaCollectionEnabled = serviceQuotaCollectionEnabled
            self.tenancyName = tenancyName
            self.userOcid = userOcid
        }
    }
}
