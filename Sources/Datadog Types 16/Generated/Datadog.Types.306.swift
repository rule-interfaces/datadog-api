public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigCatSDKKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ConfigCatSDKKeyUpdate.TypeValue
        public var apiPassword: Datadog.ConfigCatSDKKeyUpdateApiPassword?
        public var apiUsername: Datadog.ConfigCatSDKKeyUpdateApiUsername?
        public var sdkKey: Datadog.ConfigCatSDKKeyUpdateSdkKey?

        public init(apiPassword: Datadog.ConfigCatSDKKeyUpdateApiPassword? = nil, apiUsername: Datadog.ConfigCatSDKKeyUpdateApiUsername? = nil, sdkKey: Datadog.ConfigCatSDKKeyUpdateSdkKey? = nil) {
            self.apiPassword = apiPassword
            self.apiUsername = apiUsername
            self.sdkKey = sdkKey
            self.type = .configCatSdkKey
        }

        private init(
            type: Datadog.ConfigCatSDKKeyUpdate.TypeValue,
            apiPassword: Datadog.ConfigCatSDKKeyUpdateApiPassword?,
            apiUsername: Datadog.ConfigCatSDKKeyUpdateApiUsername?,
            sdkKey: Datadog.ConfigCatSDKKeyUpdateSdkKey?
        ) {
            self.type = type
            self.apiPassword = apiPassword
            self.apiUsername = apiUsername
            self.sdkKey = sdkKey
        }
    }
}

extension Datadog.ConfigCatSDKKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfigCatSDKKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configCatSdkKey = "ConfigCatSDKKey"
    }
}
