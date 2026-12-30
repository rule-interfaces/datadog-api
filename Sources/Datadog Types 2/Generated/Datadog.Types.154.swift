public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerOrgDisableResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.CustomerOrgDisableResponseAttributes.Status

        public init(status: Datadog.CustomerOrgDisableResponseAttributes.Status) {
            self.status = status
        }
    }
}

extension Datadog.CustomerOrgDisableResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "pending_disable": .pendingDisable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .pendingDisable: "pending_disable"
        case .other(let value): value
        }
    }
}

extension Datadog.CustomerOrgDisableResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case pendingDisable
        case other(String)
    }
}
