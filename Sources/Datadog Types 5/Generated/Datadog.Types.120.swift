public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionMetricQueryDefinition: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.DataSource
        public var name: String
        public var query: String
        public var aggregator: Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.Aggregator?

        public init(name: String, query: String, aggregator: Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.Aggregator? = nil) {
            self.name = name
            self.query = query
            self.aggregator = aggregator
            self.dataSource = .metrics
        }

        private init(
            dataSource: Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.DataSource,
            name: String,
            query: String,
            aggregator: Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.Aggregator?
        ) {
            self.dataSource = dataSource
            self.name = name
            self.query = query
            self.aggregator = aggregator
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.Aggregator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avg": .avg
            case "sum": .sum
            case "max": .max
            case "min": .min
            case "last": .last
            case "area": .area
            case "l2norm": .l2norm
            case "percentile": .percentile
            case "stddev": .stddev
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avg: "avg"
        case .sum: "sum"
        case .max: "max"
        case .min: "min"
        case .last: "last"
        case .area: "area"
        case .l2norm: "l2norm"
        case .percentile: "percentile"
        case .stddev: "stddev"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.DataSource {
    public var description: String { rawValue }
}

extension Datadog.MonitorFormulaAndFunctionMetricQueryDefinition {
    public enum Aggregator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avg
        case sum
        case max
        case min
        case last
        case area
        case l2norm
        case percentile
        case stddev
        case other(String)
    }
}

extension Datadog.MonitorFormulaAndFunctionMetricQueryDefinition {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
