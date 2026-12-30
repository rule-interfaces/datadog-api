public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueWatchReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueWatchReference.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .errorTrackingIssueWatch
        }

        private init(id: String, type: Datadog.IssueWatchReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueWatchReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueWatchReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueWatch = "error_tracking_issue_watch"
    }
}
