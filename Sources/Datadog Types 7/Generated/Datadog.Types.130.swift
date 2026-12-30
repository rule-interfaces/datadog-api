import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleHygieneActionBatchItem: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.SecurityMonitoringRuleHygieneActionBatchItem.Action
        @Named("ruleId")
        public var ruleId: String
        public var note: String?

        public init(action: Datadog.SecurityMonitoringRuleHygieneActionBatchItem.Action, ruleId: String, note: String? = nil) {
            self.action = action
            self.ruleId = ruleId
            self.note = note
        }
    }
}

extension Datadog.SecurityMonitoringRuleHygieneActionBatchItem.Action {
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

extension Datadog.SecurityMonitoringRuleHygieneActionBatchItem {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case muted
        case ack
        case noAction
        case other(String)
    }
}
