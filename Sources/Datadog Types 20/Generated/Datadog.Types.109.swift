public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetachCaseRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DetachCaseRequestData.TypeValue
        public var id: String?
        public var relationships: Datadog.DetachCaseRequestDataRelationships?

        public init(id: String? = nil, relationships: Datadog.DetachCaseRequestDataRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .cases
        }

        private init(type: Datadog.DetachCaseRequestData.TypeValue, id: String?, relationships: Datadog.DetachCaseRequestDataRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.DetachCaseRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DetachCaseRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cases
    }
}
