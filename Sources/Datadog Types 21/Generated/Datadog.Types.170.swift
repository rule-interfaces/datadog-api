public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverrideData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OverrideData.TypeValue
        public var attributes: Datadog.OverrideAttributes?
        public var relationships: Datadog.OverrideRelationships?

        public init(id: String, attributes: Datadog.OverrideAttributes? = nil, relationships: Datadog.OverrideRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .overrides
        }

        private init(id: String, type: Datadog.OverrideData.TypeValue, attributes: Datadog.OverrideAttributes?, relationships: Datadog.OverrideRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.OverrideData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OverrideData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overrides
    }
}
