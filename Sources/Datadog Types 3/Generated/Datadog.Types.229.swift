public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingNotificationRuleDynamicRouting: Hashable, Sendable, JSON.Coded {
        public var fallback: String
        public var mode: Datadog.FindingNotificationRuleDynamicRouting.Mode

        public init(fallback: String, mode: Datadog.FindingNotificationRuleDynamicRouting.Mode) {
            self.fallback = fallback
            self.mode = mode
        }
    }
}

extension Datadog.FindingNotificationRuleDynamicRouting.Mode {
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

extension Datadog.FindingNotificationRuleDynamicRouting {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case dynamic
        case other(String)
    }
}
