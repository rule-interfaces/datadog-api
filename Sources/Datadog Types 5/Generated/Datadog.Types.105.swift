public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationRuleRouting: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.NotificationRuleRouting.Mode

        public init() {
            self.mode = .manual
        }

        private init(mode: Datadog.NotificationRuleRouting.Mode) {
            self.mode = mode
        }
    }
}

extension Datadog.NotificationRuleRouting.Mode {
    public var description: String { rawValue }
}

extension Datadog.NotificationRuleRouting {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manual
    }
}
