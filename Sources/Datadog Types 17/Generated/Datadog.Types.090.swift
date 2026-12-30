public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactedAccounts: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueImpactedAccountsAttributes
        public var id: String
        public let type: Datadog.IssueImpactedAccounts.TypeValue

        public init(attributes: Datadog.IssueImpactedAccountsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssueImpactedAccounts
        }

        private init(attributes: Datadog.IssueImpactedAccountsAttributes, id: String, type: Datadog.IssueImpactedAccounts.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueImpactedAccounts.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueImpactedAccounts {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueImpactedAccounts = "error_tracking_issue_impacted_accounts"
    }
}
