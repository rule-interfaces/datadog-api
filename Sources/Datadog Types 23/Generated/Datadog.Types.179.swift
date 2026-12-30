public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issue: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueAttributes
        public var id: String
        public let type: Datadog.Issue.TypeValue
        public var relationships: Datadog.IssueRelationships?

        public init(attributes: Datadog.IssueAttributes, id: String, relationships: Datadog.IssueRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .issue
        }

        private init(attributes: Datadog.IssueAttributes, id: String, type: Datadog.Issue.TypeValue, relationships: Datadog.IssueRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.Issue.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Issue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issue
    }
}
