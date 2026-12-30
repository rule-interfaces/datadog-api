import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalRuleResponseQuery: Hashable, Sendable, JSON.Coded {
        public var aggregation: Datadog.SecurityMonitoringSignalRuleResponseQuery.Aggregation?
        @Named("correlatedByFields")
        public var correlatedByFields: [String]?
        @Named("correlatedQueryIndex")
        public var correlatedQueryIndex: Int32?
        @Named("defaultRuleId")
        public var defaultRuleId: String?
        @Named("distinctFields")
        public var distinctFields: [String]?
        @Named("groupByFields")
        public var groupByFields: [String]?
        @Named("hasOptionalGroupByFields")
        public var hasOptionalGroupByFields: Bool?
        public var metrics: [String]?
        public var name: String?
        @Named("ruleId")
        public var ruleId: String?

        public init(
            aggregation: Datadog.SecurityMonitoringSignalRuleResponseQuery.Aggregation? = nil,
            correlatedByFields: [String]? = nil,
            correlatedQueryIndex: Int32? = nil,
            defaultRuleId: String? = nil,
            distinctFields: [String]? = nil,
            groupByFields: [String]? = nil,
            hasOptionalGroupByFields: Bool? = nil,
            metrics: [String]? = nil,
            name: String? = nil,
            ruleId: String? = nil
        ) {
            self.aggregation = aggregation
            self.correlatedByFields = correlatedByFields
            self.correlatedQueryIndex = correlatedQueryIndex
            self.defaultRuleId = defaultRuleId
            self.distinctFields = distinctFields
            self.groupByFields = groupByFields
            self.hasOptionalGroupByFields = hasOptionalGroupByFields
            self.metrics = metrics
            self.name = name
            self.ruleId = ruleId
        }
    }
}

extension Datadog.SecurityMonitoringSignalRuleResponseQuery.Aggregation {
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

extension Datadog.SecurityMonitoringSignalRuleResponseQuery {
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
