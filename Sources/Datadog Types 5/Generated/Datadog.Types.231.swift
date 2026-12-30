public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionDataQualityModelConfiguration: Hashable, Sendable, JSON.Coded {
        public var autoResolveDays: Int32?
        public var enableFlatlineDetection: Bool?
        public var function: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.Function?
        public var minLowerBoundSize: Double?
        public var minUpperBoundSize: Double?
        public var modelBoundsOverride: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.ModelBoundsOverride?
        public var modelInstructions: String?

        public init(
            autoResolveDays: Int32? = nil,
            enableFlatlineDetection: Bool? = nil,
            function: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.Function? = nil,
            minLowerBoundSize: Double? = nil,
            minUpperBoundSize: Double? = nil,
            modelBoundsOverride: Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.ModelBoundsOverride? = nil,
            modelInstructions: String? = nil
        ) {
            self.autoResolveDays = autoResolveDays
            self.enableFlatlineDetection = enableFlatlineDetection
            self.function = function
            self.minLowerBoundSize = minLowerBoundSize
            self.minUpperBoundSize = minUpperBoundSize
            self.modelBoundsOverride = modelBoundsOverride
            self.modelInstructions = modelInstructions
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.Function {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIFF": .diff
            case "DIFF_PERCENT": .diffPercent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .diff: "DIFF"
        case .diffPercent: "DIFF_PERCENT"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration.ModelBoundsOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UPPER_ONLY": .upperOnly
            case "LOWER_ONLY": .lowerOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upperOnly: "UPPER_ONLY"
        case .lowerOnly: "LOWER_ONLY"
        case .other(let value): value
        }
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration {
    public enum Function: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case diff
        case diffPercent
        case other(String)
    }
}

extension Datadog.MonitorFormulaAndFunctionDataQualityModelConfiguration {
    public enum ModelBoundsOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upperOnly
        case lowerOnly
        case other(String)
    }
}
