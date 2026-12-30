public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCase: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueCaseAttributes
        public var id: String
        public let type: Datadog.IssueCase.TypeValue
        public var relationships: Datadog.IssueCaseRelationships?

        @inline(never)
        public init(attributes: Datadog.IssueCaseAttributes, id: String, relationships: Datadog.IssueCaseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .`case`
        }

        private init(attributes: Datadog.IssueCaseAttributes, id: String, type: Datadog.IssueCase.TypeValue, relationships: Datadog.IssueCaseRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.IssueCase.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueCase {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
