public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMConfigCreateAttributes
        public let type: Datadog.RUMConfigCreateData.TypeValue

        public init(attributes: Datadog.RUMConfigCreateAttributes) {
            self.attributes = attributes
            self.type = .rumConfig
        }

        private init(attributes: Datadog.RUMConfigCreateAttributes, type: Datadog.RUMConfigCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMConfigCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMConfigCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumConfig = "rum_config"
    }
}
