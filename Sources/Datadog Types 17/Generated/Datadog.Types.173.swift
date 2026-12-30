public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueWatch: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueWatchAttributes
        public var id: String
        public let type: Datadog.IssueWatch.TypeValue

        public init(attributes: Datadog.IssueWatchAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssueWatch
        }

        private init(attributes: Datadog.IssueWatchAttributes, id: String, type: Datadog.IssueWatch.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueWatch.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueWatch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueWatch = "error_tracking_issue_watch"
    }
}
