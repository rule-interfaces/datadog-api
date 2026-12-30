public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringFilter: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.SecurityMonitoringFilter.Action?
        public var query: String?

        public init(action: Datadog.SecurityMonitoringFilter.Action? = nil, query: String? = nil) {
            self.action = action
            self.query = query
        }
    }
}

extension Datadog.SecurityMonitoringFilter.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "require": .require
            case "suppress": .suppress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .require: "require"
        case .suppress: "suppress"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringFilter {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case require
        case suppress
        case other(String)
    }
}
