public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTicket: Hashable, Sendable, JSON.Coded {
        public var result: Datadog.ServiceNowTicketResult?
        public var status: Datadog.ServiceNowTicket.Status?

        public init(result: Datadog.ServiceNowTicketResult? = nil, status: Datadog.ServiceNowTicket.Status? = nil) {
            self.result = result
            self.status = status
        }
    }
}

extension Datadog.ServiceNowTicket.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceNowTicket {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}
