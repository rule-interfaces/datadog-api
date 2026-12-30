public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigCatIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ConfigCatIntegrationUpdate.TypeValue
        public var credentials: Datadog.ConfigCatSDKKeyUpdate?

        public init(credentials: Datadog.ConfigCatSDKKeyUpdate? = nil) {
            self.credentials = credentials
            self.type = .configCat
        }

        private init(type: Datadog.ConfigCatIntegrationUpdate.TypeValue, credentials: Datadog.ConfigCatSDKKeyUpdate?) {
            self.type = type
            self.credentials = credentials
        }
    }
}

extension Datadog.ConfigCatIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfigCatIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configCat = "ConfigCat"
    }
}
