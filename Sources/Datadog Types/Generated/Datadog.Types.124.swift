public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowListItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WorkflowListItemAttributes
        public let type: Datadog.WorkflowListItem.TypeValue
        public var id: String?
        public var relationships: Datadog.WorkflowDataRelationships?

        public init(attributes: Datadog.WorkflowListItemAttributes, id: String? = nil, relationships: Datadog.WorkflowDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .workflows
        }

        private init(attributes: Datadog.WorkflowListItemAttributes, type: Datadog.WorkflowListItem.TypeValue, id: String?, relationships: Datadog.WorkflowDataRelationships?) {
            self.attributes = attributes
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.WorkflowListItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WorkflowListItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflows
    }
}
