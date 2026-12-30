public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigCatSDKKey: Hashable, Sendable, JSON.Coded {
        public var apiPassword: Datadog.ConfigCatSDKKeyApiPassword
        public var apiUsername: Datadog.ConfigCatSDKKeyApiUsername
        public var sdkKey: Datadog.ConfigCatSDKKeySdkKey
        public let type: Datadog.ConfigCatSDKKey.TypeValue

        public init(apiPassword: Datadog.ConfigCatSDKKeyApiPassword, apiUsername: Datadog.ConfigCatSDKKeyApiUsername, sdkKey: Datadog.ConfigCatSDKKeySdkKey) {
            self.apiPassword = apiPassword
            self.apiUsername = apiUsername
            self.sdkKey = sdkKey
            self.type = .configCatSdkKey
        }

        private init(apiPassword: Datadog.ConfigCatSDKKeyApiPassword, apiUsername: Datadog.ConfigCatSDKKeyApiUsername, sdkKey: Datadog.ConfigCatSDKKeySdkKey, type: Datadog.ConfigCatSDKKey.TypeValue) {
            self.apiPassword = apiPassword
            self.apiUsername = apiUsername
            self.sdkKey = sdkKey
            self.type = type
        }
    }
}

extension Datadog.ConfigCatSDKKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfigCatSDKKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configCatSdkKey = "ConfigCatSDKKey"
    }
}
