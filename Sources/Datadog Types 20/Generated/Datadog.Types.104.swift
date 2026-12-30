public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssigneeRequestData: Hashable, Sendable, JSON.Coded {
        public var relationships: Datadog.AssigneeRequestDataRelationships
        public let type: Datadog.AssigneeRequestData.TypeValue
        public var attributes: Datadog.AssigneeRequestDataAttributes?
        public var id: String?

        public init(relationships: Datadog.AssigneeRequestDataRelationships, attributes: Datadog.AssigneeRequestDataAttributes? = nil, id: String? = nil) {
            self.relationships = relationships
            self.attributes = attributes
            self.id = id
            self.type = .assignee
        }

        private init(relationships: Datadog.AssigneeRequestDataRelationships, type: Datadog.AssigneeRequestData.TypeValue, attributes: Datadog.AssigneeRequestDataAttributes?, id: String?) {
            self.relationships = relationships
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AssigneeRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AssigneeRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assignee
    }
}
