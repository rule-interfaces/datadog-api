public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStateChange: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueStateChangeAttributes
        public var id: String
        public let type: Datadog.IssueStateChange.TypeValue
        public var relationships: Datadog.IssueStateChangeRelationships?

        public init(attributes: Datadog.IssueStateChangeAttributes, id: String, relationships: Datadog.IssueStateChangeRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .errorTrackingIssueStateChange
        }

        private init(attributes: Datadog.IssueStateChangeAttributes, id: String, type: Datadog.IssueStateChange.TypeValue, relationships: Datadog.IssueStateChangeRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IssueStateChange.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueStateChange {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueStateChange = "error_tracking_issue_state_change"
    }
}
