public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMConfigUpdateAttributes
        public let type: Datadog.RUMConfigUpdateData.TypeValue

        public init(attributes: Datadog.RUMConfigUpdateAttributes) {
            self.attributes = attributes
            self.type = .rumConfig
        }

        private init(attributes: Datadog.RUMConfigUpdateAttributes, type: Datadog.RUMConfigUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMConfigUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMConfigUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumConfig = "rum_config"
    }
}
