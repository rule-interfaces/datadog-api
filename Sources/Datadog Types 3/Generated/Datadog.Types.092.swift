public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailMetricRequest: Hashable, Sendable, JSON.Coded {
        public var metricId: String
        public var triggerAction: Datadog.GuardrailMetricRequest.TriggerAction

        public init(metricId: String, triggerAction: Datadog.GuardrailMetricRequest.TriggerAction) {
            self.metricId = metricId
            self.triggerAction = triggerAction
        }
    }
}

extension Datadog.GuardrailMetricRequest.TriggerAction {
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

extension Datadog.GuardrailMetricRequest {
    public enum TriggerAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pause
        case abort
        case other(String)
    }
}
