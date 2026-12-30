public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMSdkConfigUpdateAttributes
        public var id: String
        public let type: Datadog.RUMSdkConfigUpdateData.TypeValue

        public init(attributes: Datadog.RUMSdkConfigUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumSdkConfig
        }

        private init(attributes: Datadog.RUMSdkConfigUpdateAttributes, id: String, type: Datadog.RUMSdkConfigUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMSdkConfigUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMSdkConfigUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumSdkConfig = "rum_sdk_config"
    }
}
