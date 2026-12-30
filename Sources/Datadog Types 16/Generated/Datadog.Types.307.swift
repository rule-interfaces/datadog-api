public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatadogAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DatadogAPIKeyUpdate.TypeValue
        public var apiKey: Datadog.DatadogAPIKeyUpdateApiKey?
        public var appKey: Datadog.DatadogAPIKeyUpdateAppKey?
        public var datacenter: Datadog.DatadogAPIKeyUpdateDatacenter?
        public var subdomain: Datadog.DatadogAPIKeySubdomain?

        public init(
            apiKey: Datadog.DatadogAPIKeyUpdateApiKey? = nil,
            appKey: Datadog.DatadogAPIKeyUpdateAppKey? = nil,
            datacenter: Datadog.DatadogAPIKeyUpdateDatacenter? = nil,
            subdomain: Datadog.DatadogAPIKeySubdomain? = nil
        ) {
            self.apiKey = apiKey
            self.appKey = appKey
            self.datacenter = datacenter
            self.subdomain = subdomain
            self.type = .datadogApiKey
        }

        private init(
            type: Datadog.DatadogAPIKeyUpdate.TypeValue,
            apiKey: Datadog.DatadogAPIKeyUpdateApiKey?,
            appKey: Datadog.DatadogAPIKeyUpdateAppKey?,
            datacenter: Datadog.DatadogAPIKeyUpdateDatacenter?,
            subdomain: Datadog.DatadogAPIKeySubdomain?
        ) {
            self.type = type
            self.apiKey = apiKey
            self.appKey = appKey
            self.datacenter = datacenter
            self.subdomain = subdomain
        }
    }
}

extension Datadog.DatadogAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DatadogAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogApiKey = "DatadogAPIKey"
    }
}
