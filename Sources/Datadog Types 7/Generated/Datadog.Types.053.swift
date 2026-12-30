public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes.Action
        public var note: String?

        public init(action: Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes.Action, note: String? = nil) {
            self.action = action
            self.note = note
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MUTED": .muted
            case "ACK": .ack
            case "NO_ACTION": .noAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .muted: "MUTED"
        case .ack: "ACK"
        case .noAction: "NO_ACTION"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionRequestAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case muted
        case ack
        case noAction
        case other(String)
    }
}
