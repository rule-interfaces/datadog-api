public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDashboardAsset: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricDashboardAsset.TypeValue
        public var attributes: Datadog.MetricDashboardAttributes?

        public init(id: String, attributes: Datadog.MetricDashboardAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .dashboards
        }

        private init(id: String, type: Datadog.MetricDashboardAsset.TypeValue, attributes: Datadog.MetricDashboardAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.MetricDashboardAsset.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricDashboardAsset {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashboards
    }
}
