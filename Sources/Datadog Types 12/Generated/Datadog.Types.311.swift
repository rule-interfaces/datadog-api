public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualitySourceToTargetConfig: Hashable, Sendable, JSON.Coded {
        public var diffType: Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig.DiffType
        public var entityType: String
        public var source: Datadog.MonitorFormulaAndFunctionDataQualityEntityMetricConfig
        public var target: Datadog.MonitorFormulaAndFunctionDataQualityEntityMetricConfig

        public init(
            diffType: Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig.DiffType,
            entityType: String,
            source: Datadog.MonitorFormulaAndFunctionDataQualityEntityMetricConfig,
            target: Datadog.MonitorFormulaAndFunctionDataQualityEntityMetricConfig
        ) {
            self.diffType = diffType
            self.entityType = entityType
            self.source = source
            self.target = target
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig.DiffType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "absolute": .absolute
            case "diff_percent": .diffPercent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .absolute: "absolute"
        case .diffPercent: "diff_percent"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig {
    public enum DiffType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case absolute
        case diffPercent
        case other(String)
    }
}
