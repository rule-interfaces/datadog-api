public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMSdkConfigAttributes
        public var id: String
        public let type: Datadog.RUMSdkConfigData.TypeValue
        public var meta: Datadog.RUMSdkConfigMeta?

        public init(attributes: Datadog.RUMSdkConfigAttributes, id: String, meta: Datadog.RUMSdkConfigMeta? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .rumSdkConfig
        }

        private init(attributes: Datadog.RUMSdkConfigAttributes, id: String, type: Datadog.RUMSdkConfigData.TypeValue, meta: Datadog.RUMSdkConfigMeta?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.meta = meta
        }
    }
}

extension Datadog.RUMSdkConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMSdkConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumSdkConfig = "rum_sdk_config"
    }
}
