public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostMetric: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CostMetric.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .costMetric
        }

        private init(id: String, type: Datadog.CostMetric.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostMetric.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostMetric {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costMetric = "cost_metric"
    }
}
