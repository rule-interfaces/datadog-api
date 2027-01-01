public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideClear: Hashable, Sendable, JSON.Coded {
        public let action: Datadog.SeverityOverrideClear.Action
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.action = .clear
        }

        private init(action: Datadog.SeverityOverrideClear.Action, description: String?) {
            self.action = action
            self.description = description
        }
    }
}

extension Datadog.SeverityOverrideClear.Action {
    public var description: String { rawValue }
}

extension Datadog.SeverityOverrideClear {
    public enum Action: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clear
    }
}
