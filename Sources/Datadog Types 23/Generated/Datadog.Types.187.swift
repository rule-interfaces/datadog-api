public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateMetricV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var dataSourceType: Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DataSourceType?
        public var denominatorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation?
        public var description: String?
        public var desiredChange: Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DesiredChange?
        public var formatAsPercent: Bool?
        public var guardrailCutoffThreshold: Double?
        public var migrationMetadata: JSON?
        public var name: String?
        public var numeratorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation?
        public var percentileAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation?

        public init(
            dataSourceType: Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DataSourceType? = nil,
            denominatorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation? = nil,
            description: String? = nil,
            desiredChange: Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DesiredChange? = nil,
            formatAsPercent: Bool? = nil,
            guardrailCutoffThreshold: Double? = nil,
            migrationMetadata: JSON? = nil,
            name: String? = nil,
            numeratorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation? = nil,
            percentileAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation? = nil
        ) {
            self.dataSourceType = dataSourceType
            self.denominatorAggregation = denominatorAggregation
            self.description = description
            self.desiredChange = desiredChange
            self.formatAsPercent = formatAsPercent
            self.guardrailCutoffThreshold = guardrailCutoffThreshold
            self.migrationMetadata = migrationMetadata
            self.name = name
            self.numeratorAggregation = numeratorAggregation
            self.percentileAggregation = percentileAggregation
        }
    }
}

extension Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DataSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATADOG": .datadog
            case "DATADOG_REFERENCE_TABLE": .datadogReferenceTable
            case "CUSTOMER_WAREHOUSE": .customerWarehouse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "DATADOG"
        case .datadogReferenceTable: "DATADOG_REFERENCE_TABLE"
        case .customerWarehouse: "CUSTOMER_WAREHOUSE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsUpdateMetricV2RequestDataAttributes.DesiredChange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_INCREASES": .metricIncreases
            case "METRIC_DECREASES": .metricDecreases
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricIncreases: "METRIC_INCREASES"
        case .metricDecreases: "METRIC_DECREASES"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsUpdateMetricV2RequestDataAttributes {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case datadogReferenceTable
        case customerWarehouse
        case other(String)
    }
}

extension Datadog.ExperimentsUpdateMetricV2RequestDataAttributes {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case other(String)
    }
}
