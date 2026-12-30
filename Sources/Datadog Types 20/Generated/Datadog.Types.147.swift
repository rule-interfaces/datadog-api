public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Case: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseAttributes
        public var id: String
        public let type: Datadog.Case.TypeValue
        public var relationships: Datadog.CaseRelationships?

        @inline(never)
        public init(attributes: Datadog.CaseAttributes, id: String, relationships: Datadog.CaseRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseAttributes, id: String, type: Datadog.Case.TypeValue, relationships: Datadog.CaseRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.Case.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Case {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
