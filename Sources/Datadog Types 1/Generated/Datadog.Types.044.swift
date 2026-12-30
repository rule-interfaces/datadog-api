public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateStatusAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.CaseUpdateStatusAttributes.Status?
        public var statusName: String?

        public init(status: Datadog.CaseUpdateStatusAttributes.Status? = nil, statusName: String? = nil) {
            self.status = status
            self.statusName = statusName
        }
    }
}

extension Datadog.CaseUpdateStatusAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "IN_PROGRESS": .inProgress
            case "CLOSED": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .inProgress: "IN_PROGRESS"
        case .closed: "CLOSED"
        case .other(let value): value
        }
    }
}

extension Datadog.CaseUpdateStatusAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case closed
        case other(String)
    }
}
