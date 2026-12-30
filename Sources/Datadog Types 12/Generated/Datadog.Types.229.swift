public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssue: Hashable, Sendable, JSON.Coded {
        public var result: Datadog.JiraIssueResult?
        public var status: Datadog.JiraIssue.Status?

        public init(result: Datadog.JiraIssueResult? = nil, status: Datadog.JiraIssue.Status? = nil) {
            self.result = result
            self.status = status
        }
    }
}

extension Datadog.JiraIssue.Status {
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

extension Datadog.JiraIssue {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}
