public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomForecastResponseDataAttributes
        public var id: String
        public let type: Datadog.CustomForecastResponseData.TypeValue

        public init(attributes: Datadog.CustomForecastResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customForecast
        }

        private init(attributes: Datadog.CustomForecastResponseDataAttributes, id: String, type: Datadog.CustomForecastResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomForecastResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomForecastResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customForecast = "custom_forecast"
    }
}
