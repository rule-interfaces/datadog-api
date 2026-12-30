import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullApplicationKey: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FullApplicationKey.TypeValue.applicationKeys)
        public let type: Datadog.FullApplicationKey.TypeValue
        public var attributes: Datadog.FullApplicationKeyAttributes?
        public var id: String?
        public var relationships: Datadog.ApplicationKeyRelationships?

        public init(attributes: Datadog.FullApplicationKeyAttributes? = nil, id: String? = nil, relationships: Datadog.ApplicationKeyRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .applicationKeys
        }

        private init(type: Datadog.FullApplicationKey.TypeValue, attributes: Datadog.FullApplicationKeyAttributes?, id: String?, relationships: Datadog.ApplicationKeyRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.FullApplicationKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FullApplicationKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationKeys = "application_keys"
    }
}
