public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseCreateAttributes
        public let type: Datadog.CaseCreate.TypeValue
        public var relationships: Datadog.CaseCreateRelationships?

        public init(attributes: Datadog.CaseCreateAttributes, relationships: Datadog.CaseCreateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseCreateAttributes, type: Datadog.CaseCreate.TypeValue, relationships: Datadog.CaseCreateRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CaseCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
