public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricNumeratorAttributes: Hashable, Sendable, JSON.Coded {
        public var dataSourceType: Datadog.ExperimentsCreateMetricNumeratorAttributes.DataSourceType
        public var desiredChange: Datadog.ExperimentsCreateMetricNumeratorAttributes.DesiredChange
        public var name: String
        public var numeratorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation
        public var denominatorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation?
        public var description: String?
        public var formatAsPercent: Bool?
        public var guardrailCutoffThreshold: Double?
        public var migrationMetadata: JSON?

        public init(
            dataSourceType: Datadog.ExperimentsCreateMetricNumeratorAttributes.DataSourceType,
            desiredChange: Datadog.ExperimentsCreateMetricNumeratorAttributes.DesiredChange,
            name: String,
            numeratorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation,
            denominatorAggregation: Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation? = nil,
            description: String? = nil,
            formatAsPercent: Bool? = nil,
            guardrailCutoffThreshold: Double? = nil,
            migrationMetadata: JSON? = nil
        ) {
            self.dataSourceType = dataSourceType
            self.desiredChange = desiredChange
            self.name = name
            self.numeratorAggregation = numeratorAggregation
            self.denominatorAggregation = denominatorAggregation
            self.description = description
            self.formatAsPercent = formatAsPercent
            self.guardrailCutoffThreshold = guardrailCutoffThreshold
            self.migrationMetadata = migrationMetadata
        }
    }
}

extension Datadog.ExperimentsCreateMetricNumeratorAttributes.DataSourceType {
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

extension Datadog.ExperimentsCreateMetricNumeratorAttributes.DesiredChange {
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

extension Datadog.ExperimentsCreateMetricNumeratorAttributes {
    public enum DataSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case datadogReferenceTable
        case customerWarehouse
        case other(String)
    }
}

extension Datadog.ExperimentsCreateMetricNumeratorAttributes {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case other(String)
    }
}
