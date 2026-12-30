public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailMetric: Hashable, Sendable, JSON.Coded {
        public var metricId: String
        public var triggerAction: Datadog.GuardrailMetric.TriggerAction
        public var triggeredBy: String?

        public init(metricId: String, triggerAction: Datadog.GuardrailMetric.TriggerAction, triggeredBy: String? = nil) {
            self.metricId = metricId
            self.triggerAction = triggerAction
            self.triggeredBy = triggeredBy
        }
    }
}

extension Datadog.GuardrailMetric.TriggerAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PAUSE": .pause
            case "ABORT": .abort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pause: "PAUSE"
        case .abort: "ABORT"
        case .other(let value): value
        }
    }
}

extension Datadog.GuardrailMetric {
    public enum TriggerAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pause
        case abort
        case other(String)
    }
}
