public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WorkflowDataAttributes
        public let type: Datadog.WorkflowData.TypeValue
        public var id: String?
        public var relationships: Datadog.WorkflowDataRelationships?

        public init(attributes: Datadog.WorkflowDataAttributes, id: String? = nil, relationships: Datadog.WorkflowDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .workflows
        }

        private init(attributes: Datadog.WorkflowDataAttributes, type: Datadog.WorkflowData.TypeValue, id: String?, relationships: Datadog.WorkflowDataRelationships?) {
            self.attributes = attributes
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.WorkflowData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WorkflowData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflows
    }
}
