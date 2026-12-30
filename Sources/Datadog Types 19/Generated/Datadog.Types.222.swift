public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringContentPackStateAttributes: Hashable, Sendable, JSON.Coded {
        public var details: Datadog.SecurityMonitoringContentPackStateDetails
        public var status: Datadog.SecurityMonitoringContentPackStateAttributes.Status

        public init(details: Datadog.SecurityMonitoringContentPackStateDetails, status: Datadog.SecurityMonitoringContentPackStateAttributes.Status) {
            self.details = details
            self.status = status
        }
    }
}

extension Datadog.SecurityMonitoringContentPackStateAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "install": .install
            case "activate": .activate
            case "initializing": .initializing
            case "active": .active
            case "warning": .warning
            case "broken": .broken
            case "not_configured": .notConfigured
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .install: "install"
        case .activate: "activate"
        case .initializing: "initializing"
        case .active: "active"
        case .warning: "warning"
        case .broken: "broken"
        case .notConfigured: "not_configured"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringContentPackStateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case install
        case activate
        case initializing
        case active
        case warning
        case broken
        case notConfigured
        case other(String)
    }
}
