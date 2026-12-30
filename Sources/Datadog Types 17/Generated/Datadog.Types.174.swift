public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var certifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dataSourceType: Datadog.ExperimentsMetricV2DTODataAttributes.DataSourceType?
        public var denominatorAggregation: Datadog.ExperimentsMetricV2DTODataAttributesNumeratorAggregation?
        public var description: String?
        public var desiredChange: Datadog.ExperimentsMetricV2DTODataAttributes.DesiredChange?
        public var experimentCount: Int64?
        public var formatAsPercent: Bool?
        public var guardrailCutoffThreshold: Double?
        public var metricType: Datadog.ExperimentsMetricV2DTODataAttributes.MetricType?
        public var migrationMetadata: JSON?
        public var name: String?
        public var numeratorAggregation: Datadog.ExperimentsMetricV2DTODataAttributesNumeratorAggregation?
        public var percentileAggregation: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregation?
        public var referenceUrl: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            certifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataSourceType: Datadog.ExperimentsMetricV2DTODataAttributes.DataSourceType? = nil,
            denominatorAggregation: Datadog.ExperimentsMetricV2DTODataAttributesNumeratorAggregation? = nil,
            description: String? = nil,
            desiredChange: Datadog.ExperimentsMetricV2DTODataAttributes.DesiredChange? = nil,
            experimentCount: Int64? = nil,
            formatAsPercent: Bool? = nil,
            guardrailCutoffThreshold: Double? = nil,
            metricType: Datadog.ExperimentsMetricV2DTODataAttributes.MetricType? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            numeratorAggregation: Datadog.ExperimentsMetricV2DTODataAttributesNumeratorAggregation? = nil,
            percentileAggregation: Datadog.ExperimentsMetricV2DTODataAttributesPercentileAggregation? = nil,
            referenceUrl: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certifiedAt = certifiedAt
            self.createdAt = createdAt
            self.dataSourceType = dataSourceType
            self.denominatorAggregation = denominatorAggregation
            self.description = description
            self.desiredChange = desiredChange
            self.experimentCount = experimentCount
            self.formatAsPercent = formatAsPercent
            self.guardrailCutoffThreshold = guardrailCutoffThreshold
            self.metricType = metricType
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.numeratorAggregation = numeratorAggregation
            self.percentileAggregation = percentileAggregation
            self.referenceUrl = referenceUrl
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.ExperimentsMetricV2DTODataAttributes.DataSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATADOG": .datadog
            case "DATADOG_REFERENCE_TABLE": .datadogReferenceTable
            case "CUSTOMER_WAREHOUSE": .customerWarehouse
            case "IMPORTED": .imported
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "DATADOG"
        case .datadogReferenceTable: "DATADOG_REFERENCE_TABLE"
        case .customerWarehouse: "CUSTOMER_WAREHOUSE"
        case .imported: "IMPORTED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsMetricV2DTODataAttributes.DesiredChange {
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

extension Datadog.ExperimentsMetricV2DTODataAttributes.MetricType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIMPLE": .simple
            case "RATIO": .ratio
            case "PERCENTILE": .percentile
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "SIMPLE"
        case .ratio: "RATIO"
        case .percentile: "PERCENTILE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsMetricV2DTODataAttributes {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case datadogReferenceTable
        case customerWarehouse
        case imported
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsMetricV2DTODataAttributes {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsMetricV2DTODataAttributes {
    public enum MetricType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case ratio
        case percentile
        case unknown
        case other(String)
    }
}
