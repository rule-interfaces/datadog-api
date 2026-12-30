public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigCatIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.ConfigCatSDKKey
        public let type: Datadog.ConfigCatIntegration.TypeValue

        public init(credentials: Datadog.ConfigCatSDKKey) {
            self.credentials = credentials
            self.type = .configCat
        }

        private init(credentials: Datadog.ConfigCatSDKKey, type: Datadog.ConfigCatIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.ConfigCatIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfigCatIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configCat = "ConfigCat"
    }
}
