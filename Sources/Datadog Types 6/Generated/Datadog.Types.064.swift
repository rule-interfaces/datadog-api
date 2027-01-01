public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.RUMOperationStrongLinkUpdateRequestAttributes.Status

        public init(status: Datadog.RUMOperationStrongLinkUpdateRequestAttributes.Status) {
            self.status = status
        }
    }
}

extension Datadog.RUMOperationStrongLinkUpdateRequestAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONFIRMED": .confirmed
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "CONFIRMED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMOperationStrongLinkUpdateRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case rejected
        case other(String)
    }
}
