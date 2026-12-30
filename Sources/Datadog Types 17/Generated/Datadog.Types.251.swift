public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsVariantResultsV2DTODataAttributesMetricsItems: Hashable, Sendable, JSON.Coded {
        public var analyses: [Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems]?
        public var assignmentCount: Int64?
        public var coverage: Double?
        public var coverageSummary: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsCoverageSummary?
        public var coverageUnavailableReason: String?
        public var denominator: Double?
        public var desiredChange: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems.DesiredChange?
        public var metricId: String?
        public var metricName: String?
        public var numerator: Double?
        public var subMetricPropertyName: String?
        public var subMetricPropertyValue: String?

        public init(
            analyses: [Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems]? = nil,
            assignmentCount: Int64? = nil,
            coverage: Double? = nil,
            coverageSummary: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsCoverageSummary? = nil,
            coverageUnavailableReason: String? = nil,
            denominator: Double? = nil,
            desiredChange: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems.DesiredChange? = nil,
            metricId: String? = nil,
            metricName: String? = nil,
            numerator: Double? = nil,
            subMetricPropertyName: String? = nil,
            subMetricPropertyValue: String? = nil
        ) {
            self.analyses = analyses
            self.assignmentCount = assignmentCount
            self.coverage = coverage
            self.coverageSummary = coverageSummary
            self.coverageUnavailableReason = coverageUnavailableReason
            self.denominator = denominator
            self.desiredChange = desiredChange
            self.metricId = metricId
            self.metricName = metricName
            self.numerator = numerator
            self.subMetricPropertyName = subMetricPropertyName
            self.subMetricPropertyValue = subMetricPropertyValue
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems.DesiredChange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_INCREASES": .metricIncreases
            case "METRIC_DECREASES": .metricDecreases
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricIncreases: "METRIC_INCREASES"
        case .metricDecreases: "METRIC_DECREASES"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItems {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case unknown
        case other(String)
    }
}
