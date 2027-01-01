public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DueDateRuleAction: Hashable, Sendable, JSON.Coded {
        public var dueDaysPerSeverity: [Datadog.DueDatePerSeverityItem]
        public var dueFrom: Datadog.DueDateRuleAction.DueFrom
        public var reasonDescription: String?

        public init(dueDaysPerSeverity: [Datadog.DueDatePerSeverityItem], dueFrom: Datadog.DueDateRuleAction.DueFrom, reasonDescription: String? = nil) {
            self.dueDaysPerSeverity = dueDaysPerSeverity
            self.dueFrom = dueFrom
            self.reasonDescription = reasonDescription
        }
    }
}

extension Datadog.DueDateRuleAction.DueFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_seen": .firstSeen
            case "fix_available": .fixAvailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstSeen: "first_seen"
        case .fixAvailable: "fix_available"
        case .other(let value): value
        }
    }
}

extension Datadog.DueDateRuleAction {
    public enum DueFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstSeen
        case fixAvailable
        case other(String)
    }
}
