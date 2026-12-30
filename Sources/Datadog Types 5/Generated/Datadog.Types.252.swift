public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatadogLogsDestinationRoute: Hashable, Sendable, JSON.Coded {
        public var apiKeyKey: String?
        public var include: String?
        public var name: String?
        public var routeId: String?
        public var site: String?

        public init(apiKeyKey: String? = nil, include: String? = nil, name: String? = nil, routeId: String? = nil, site: String? = nil) {
            self.apiKeyKey = apiKeyKey
            self.include = include
            self.name = name
            self.routeId = routeId
            self.site = site
        }
    }
}
