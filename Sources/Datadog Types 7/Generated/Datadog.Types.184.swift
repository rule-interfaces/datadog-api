public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricResponseCompute: Hashable, Sendable, JSON.Coded {
        public var aggregationType: Datadog.SpansMetricResponseCompute.AggregationType?
        public var includePercentiles: Bool?
        public var path: String?

        public init(aggregationType: Datadog.SpansMetricResponseCompute.AggregationType? = nil, includePercentiles: Bool? = nil, path: String? = nil) {
            self.aggregationType = aggregationType
            self.includePercentiles = includePercentiles
            self.path = path
        }
    }
}

extension Datadog.SpansMetricResponseCompute.AggregationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "distribution": .distribution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .distribution: "distribution"
        case .other(let value): value
        }
    }
}

extension Datadog.SpansMetricResponseCompute {
    public enum AggregationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case distribution
        case other(String)
    }
}
