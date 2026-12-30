public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualityMonitorOptions: Hashable, Sendable, JSON.Coded {
        public var consecutiveRuns: Int64?
        public var crontabOverride: String?
        public var customSql: String?
        public var customWhere: String?
        public var detectionType: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.DetectionType?
        public var groupByColumns: [String]?
        public var modelConfiguration: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration?
        public var modelTypeOverride: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.ModelTypeOverride?
        public var platformSettings: Datadog.MonitorFormulaAndFunctionDataQualityPlatformSettings?
        public var sensitivity: Double?
        public var sourceToTargetConfig: Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig?

        public init(
            consecutiveRuns: Int64? = nil,
            crontabOverride: String? = nil,
            customSql: String? = nil,
            customWhere: String? = nil,
            detectionType: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.DetectionType? = nil,
            groupByColumns: [String]? = nil,
            modelConfiguration: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration? = nil,
            modelTypeOverride: Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.ModelTypeOverride? = nil,
            platformSettings: Datadog.MonitorFormulaAndFunctionDataQualityPlatformSettings? = nil,
            sensitivity: Double? = nil,
            sourceToTargetConfig: Datadog.MonitorFormulaAndFunctionDataQualitySourceToTargetConfig? = nil
        ) {
            self.consecutiveRuns = consecutiveRuns
            self.crontabOverride = crontabOverride
            self.customSql = customSql
            self.customWhere = customWhere
            self.detectionType = detectionType
            self.groupByColumns = groupByColumns
            self.modelConfiguration = modelConfiguration
            self.modelTypeOverride = modelTypeOverride
            self.platformSettings = platformSettings
            self.sensitivity = sensitivity
            self.sourceToTargetConfig = sourceToTargetConfig
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.DetectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "anomaly": .anomaly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .anomaly: "anomaly"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions.ModelTypeOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "freshness": .freshness
            case "percentage": .percentage
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .freshness: "freshness"
        case .percentage: "percentage"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions {
    public enum DetectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case anomaly
        case other(String)
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityMonitorOptions {
    public enum ModelTypeOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case freshness
        case percentage
        case any
        case other(String)
    }
}
