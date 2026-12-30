public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachLinearIssueRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AttachLinearIssueRequestDataAttributes
        public var relationships: Datadog.AttachLinearIssueRequestDataRelationships
        public let type: Datadog.AttachLinearIssueRequestData.TypeValue

        public init(attributes: Datadog.AttachLinearIssueRequestDataAttributes, relationships: Datadog.AttachLinearIssueRequestDataRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .linearIssues
        }

        private init(
            attributes: Datadog.AttachLinearIssueRequestDataAttributes,
            relationships: Datadog.AttachLinearIssueRequestDataRelationships,
            type: Datadog.AttachLinearIssueRequestData.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.AttachLinearIssueRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AttachLinearIssueRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case linearIssues = "linear_issues"
    }
}
