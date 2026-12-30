public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedUsers: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueImpactedUsersAttributes
        public var id: String
        public let type: Datadog.IssueImpactedUsers.TypeValue

        public init(attributes: Datadog.IssueImpactedUsersAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssueImpactedUsers
        }

        private init(attributes: Datadog.IssueImpactedUsersAttributes, id: String, type: Datadog.IssueImpactedUsers.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueImpactedUsers.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueImpactedUsers {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueImpactedUsers = "error_tracking_issue_impacted_users"
    }
}
