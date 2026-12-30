import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalRuleQuery: Hashable, Sendable, JSON.Coded {
        @Named("ruleId")
        public var ruleId: String
        public var aggregation: Datadog.SecurityMonitoringSignalRuleQuery.Aggregation?
        @Named("correlatedByFields")
        public var correlatedByFields: [String]?
        @Named("correlatedQueryIndex")
        public var correlatedQueryIndex: Int32?
        public var metrics: [String]?
        public var name: String?

        public init(
            ruleId: String,
            aggregation: Datadog.SecurityMonitoringSignalRuleQuery.Aggregation? = nil,
            correlatedByFields: [String]? = nil,
            correlatedQueryIndex: Int32? = nil,
            metrics: [String]? = nil,
            name: String? = nil
        ) {
            self.ruleId = ruleId
            self.aggregation = aggregation
            self.correlatedByFields = correlatedByFields
            self.correlatedQueryIndex = correlatedQueryIndex
            self.metrics = metrics
            self.name = name
        }
    }
}

extension Datadog.SecurityMonitoringSignalRuleQuery.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "cardinality": .cardinality
            case "sum": .sum
            case "max": .max
            case "new_value": .newValue
            case "geo_data": .geoData
            case "event_count": .eventCount
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .cardinality: "cardinality"
        case .sum: "sum"
        case .max: "max"
        case .newValue: "new_value"
        case .geoData: "geo_data"
        case .eventCount: "event_count"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringSignalRuleQuery {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case cardinality
        case sum
        case max
        case newValue
        case geoData
        case eventCount
        case none
        case other(String)
    }
}
