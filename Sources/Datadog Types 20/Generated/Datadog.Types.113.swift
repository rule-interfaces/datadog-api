public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLinearIssueRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateLinearIssueRequestData.TypeValue
        public var attributes: Datadog.CreateLinearIssueRequestDataAttributes?
        public var relationships: Datadog.CreateLinearIssueRequestDataRelationships?

        public init(attributes: Datadog.CreateLinearIssueRequestDataAttributes? = nil, relationships: Datadog.CreateLinearIssueRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .linearIssues
        }

        private init(
            type: Datadog.CreateLinearIssueRequestData.TypeValue,
            attributes: Datadog.CreateLinearIssueRequestDataAttributes?,
            relationships: Datadog.CreateLinearIssueRequestDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.CreateLinearIssueRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateLinearIssueRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case linearIssues = "linear_issues"
    }
}
