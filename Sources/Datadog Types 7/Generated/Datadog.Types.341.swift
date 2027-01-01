public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOThreshold: Hashable, Sendable, JSON.Coded {
        public var target: Double
        public var timeframe: Datadog.SearchSLOThreshold.Timeframe
        public var targetDisplay: String?
        public var warning: Double?
        public var warningDisplay: String?

        public init(target: Double, timeframe: Datadog.SearchSLOThreshold.Timeframe, targetDisplay: String? = nil, warning: Double? = nil, warningDisplay: String? = nil) {
            self.target = target
            self.timeframe = timeframe
            self.targetDisplay = targetDisplay
            self.warning = warning
            self.warningDisplay = warningDisplay
        }
    }
}

extension Datadog.SearchSLOThreshold.Timeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "7d": ._7D
            case "30d": ._30D
            case "90d": ._90D
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._7D: "7d"
        case ._30D: "30d"
        case ._90D: "90d"
        case .other(let value): value
        }
    }
}

extension Datadog.SearchSLOThreshold {
    public enum Timeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _7D
        case _30D
        case _90D
        case other(String)
    }
}
