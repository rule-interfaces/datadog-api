public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseView: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseViewAttributes
        public var id: String
        public let type: Datadog.CaseView.TypeValue
        public var relationships: Datadog.CaseViewRelationships?

        public init(attributes: Datadog.CaseViewAttributes, id: String, relationships: Datadog.CaseViewRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .view
        }

        private init(attributes: Datadog.CaseViewAttributes, id: String, type: Datadog.CaseView.TypeValue, relationships: Datadog.CaseViewRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.CaseView.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseView {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case view
    }
}
