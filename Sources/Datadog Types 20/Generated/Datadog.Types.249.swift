public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricPercentileAttributes: Hashable, Sendable, JSON.Coded {
        public var dataSourceType: Datadog.ExperimentsCreateMetricPercentileAttributes.DataSourceType
        public var desiredChange: Datadog.ExperimentsCreateMetricPercentileAttributes.DesiredChange
        public var name: String
        public var percentileAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation
        public var description: String?
        public var formatAsPercent: Bool?
        public var guardrailCutoffThreshold: Double?
        public var migrationMetadata: JSON?

        public init(
            dataSourceType: Datadog.ExperimentsCreateMetricPercentileAttributes.DataSourceType,
            desiredChange: Datadog.ExperimentsCreateMetricPercentileAttributes.DesiredChange,
            name: String,
            percentileAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation,
            description: String? = nil,
            formatAsPercent: Bool? = nil,
            guardrailCutoffThreshold: Double? = nil,
            migrationMetadata: JSON? = nil
        ) {
            self.dataSourceType = dataSourceType
            self.desiredChange = desiredChange
            self.name = name
            self.percentileAggregation = percentileAggregation
            self.description = description
            self.formatAsPercent = formatAsPercent
            self.guardrailCutoffThreshold = guardrailCutoffThreshold
            self.migrationMetadata = migrationMetadata
        }
    }
}

extension Datadog.ExperimentsCreateMetricPercentileAttributes.DataSourceType {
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

extension Datadog.ExperimentsCreateMetricPercentileAttributes.DesiredChange {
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

extension Datadog.ExperimentsCreateMetricPercentileAttributes {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case datadogReferenceTable
        case customerWarehouse
        case other(String)
    }
}

extension Datadog.ExperimentsCreateMetricPercentileAttributes {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case other(String)
    }
}
