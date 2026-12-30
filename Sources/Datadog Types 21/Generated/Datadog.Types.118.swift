import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialApplicationKey: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.PartialApplicationKey.TypeValue.applicationKeys)
        public let type: Datadog.PartialApplicationKey.TypeValue
        public var attributes: Datadog.PartialApplicationKeyAttributes?
        public var id: String?
        public var relationships: Datadog.ApplicationKeyRelationships?

        public init(attributes: Datadog.PartialApplicationKeyAttributes? = nil, id: String? = nil, relationships: Datadog.ApplicationKeyRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .applicationKeys
        }

        private init(type: Datadog.PartialApplicationKey.TypeValue, attributes: Datadog.PartialApplicationKeyAttributes?, id: String?, relationships: Datadog.ApplicationKeyRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.PartialApplicationKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PartialApplicationKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationKeys = "application_keys"
    }
}
