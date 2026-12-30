public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueUpdateStateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueUpdateStateRequestDataAttributes
        public var id: String
        public let type: Datadog.IssueUpdateStateRequestData.TypeValue

        public init(attributes: Datadog.IssueUpdateStateRequestDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssue
        }

        private init(attributes: Datadog.IssueUpdateStateRequestDataAttributes, id: String, type: Datadog.IssueUpdateStateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueUpdateStateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueUpdateStateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssue = "error_tracking_issue"
    }
}
