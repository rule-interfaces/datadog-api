public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMConfigAttributes
        public var id: String
        public let type: Datadog.RUMConfigData.TypeValue

        public init(attributes: Datadog.RUMConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumConfig
        }

        private init(attributes: Datadog.RUMConfigAttributes, id: String, type: Datadog.RUMConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumConfig = "rum_config"
    }
}
