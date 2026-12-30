public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatadogAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.DatadogAPIKeyApiKey
        public var appKey: Datadog.DatadogAPIKeyAppKey
        public var datacenter: Datadog.DatadogAPIKeyDatacenter
        public let type: Datadog.DatadogAPIKey.TypeValue
        public var subdomain: Datadog.DatadogAPIKeySubdomain?

        public init(apiKey: Datadog.DatadogAPIKeyApiKey, appKey: Datadog.DatadogAPIKeyAppKey, datacenter: Datadog.DatadogAPIKeyDatacenter, subdomain: Datadog.DatadogAPIKeySubdomain? = nil) {
            self.apiKey = apiKey
            self.appKey = appKey
            self.datacenter = datacenter
            self.subdomain = subdomain
            self.type = .datadogApiKey
        }

        private init(
            apiKey: Datadog.DatadogAPIKeyApiKey,
            appKey: Datadog.DatadogAPIKeyAppKey,
            datacenter: Datadog.DatadogAPIKeyDatacenter,
            type: Datadog.DatadogAPIKey.TypeValue,
            subdomain: Datadog.DatadogAPIKeySubdomain?
        ) {
            self.apiKey = apiKey
            self.appKey = appKey
            self.datacenter = datacenter
            self.type = type
            self.subdomain = subdomain
        }
    }
}

extension Datadog.DatadogAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatadogAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogApiKey = "DatadogAPIKey"
    }
}
