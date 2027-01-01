public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RolloutOptions: Hashable, Sendable, JSON.Coded {
        public var autostart: Bool
        public var selectionIntervalMs: Int64
        public var strategy: Datadog.RolloutOptions.Strategy

        public init(autostart: Bool, selectionIntervalMs: Int64, strategy: Datadog.RolloutOptions.Strategy) {
            self.autostart = autostart
            self.selectionIntervalMs = selectionIntervalMs
            self.strategy = strategy
        }
    }
}

extension Datadog.RolloutOptions.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNIFORM_INTERVALS": .uniformIntervals
            case "NO_ROLLOUT": .noRollout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uniformIntervals: "UNIFORM_INTERVALS"
        case .noRollout: "NO_ROLLOUT"
        case .other(let value): value
        }
    }
}

extension Datadog.RolloutOptions {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uniformIntervals
        case noRollout
        case other(String)
    }
}
