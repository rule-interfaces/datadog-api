public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomaliesResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostAnomaliesResponseDataAttributes
        public var id: String
        public let type: Datadog.CostAnomaliesResponseData.TypeValue

        public init(attributes: Datadog.CostAnomaliesResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .anomalies
        }

        private init(attributes: Datadog.CostAnomaliesResponseDataAttributes, id: String, type: Datadog.CostAnomaliesResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostAnomaliesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostAnomaliesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anomalies
    }
}
