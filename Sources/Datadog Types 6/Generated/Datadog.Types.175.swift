public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOReportStatusGetResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.SLOReportStatusGetResponseAttributes.Status?

        public init(status: Datadog.SLOReportStatusGetResponseAttributes.Status? = nil) {
            self.status = status
        }
    }
}

extension Datadog.SLOReportStatusGetResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "completed_with_errors": .completedWithErrors
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .completedWithErrors: "completed_with_errors"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.SLOReportStatusGetResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case completedWithErrors
        case failed
        case other(String)
    }
}
