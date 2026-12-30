public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomalyResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostAnomaly
        public var id: String
        public let type: Datadog.CostAnomalyResponseData.TypeValue

        public init(attributes: Datadog.CostAnomaly, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .anomalies
        }

        private init(attributes: Datadog.CostAnomaly, id: String, type: Datadog.CostAnomalyResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostAnomalyResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostAnomalyResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anomalies
    }
}
