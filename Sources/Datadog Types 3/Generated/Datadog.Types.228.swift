public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleManualRouting: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.FindingNotificationRuleManualRouting.Mode
        public var targets: [String]

        public init(mode: Datadog.FindingNotificationRuleManualRouting.Mode, targets: [String]) {
            self.mode = mode
            self.targets = targets
        }
    }
}

extension Datadog.FindingNotificationRuleManualRouting.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "dynamic": .dynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .dynamic: "dynamic"
        case .other(let value): value
        }
    }
}

extension Datadog.FindingNotificationRuleManualRouting {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case dynamic
        case other(String)
    }
}
