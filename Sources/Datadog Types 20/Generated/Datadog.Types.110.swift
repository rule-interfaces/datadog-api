public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachCaseRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AttachCaseRequestData.TypeValue
        public var relationships: Datadog.AttachCaseRequestDataRelationships?

        public init(id: String, relationships: Datadog.AttachCaseRequestDataRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .cases
        }

        private init(id: String, type: Datadog.AttachCaseRequestData.TypeValue, relationships: Datadog.AttachCaseRequestDataRelationships?) {
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.AttachCaseRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AttachCaseRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cases
    }
}
