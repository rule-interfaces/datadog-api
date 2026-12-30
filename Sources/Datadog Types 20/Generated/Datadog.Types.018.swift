public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastUpsertRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomForecastUpsertRequestDataAttributes
        public let type: Datadog.CustomForecastUpsertRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.CustomForecastUpsertRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customForecast
        }

        private init(attributes: Datadog.CustomForecastUpsertRequestDataAttributes, type: Datadog.CustomForecastUpsertRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CustomForecastUpsertRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomForecastUpsertRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customForecast = "custom_forecast"
    }
}
