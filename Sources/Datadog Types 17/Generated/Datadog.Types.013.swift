public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSnoozeRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueSnoozeRequestDataAttributes
        public var id: String
        public let type: Datadog.IssueSnoozeRequestData.TypeValue

        public init(attributes: Datadog.IssueSnoozeRequestDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssue
        }

        private init(attributes: Datadog.IssueSnoozeRequestDataAttributes, id: String, type: Datadog.IssueSnoozeRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueSnoozeRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueSnoozeRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssue = "error_tracking_issue"
    }
}
