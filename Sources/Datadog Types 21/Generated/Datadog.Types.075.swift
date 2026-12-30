public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgConnectionCreateAttributes
        public var relationships: Datadog.OrgConnectionCreateRelationships
        public let type: Datadog.OrgConnectionCreate.TypeValue

        public init(attributes: Datadog.OrgConnectionCreateAttributes, relationships: Datadog.OrgConnectionCreateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .orgConnection
        }

        private init(attributes: Datadog.OrgConnectionCreateAttributes, relationships: Datadog.OrgConnectionCreateRelationships, type: Datadog.OrgConnectionCreate.TypeValue) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgConnectionCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgConnectionCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgConnection = "org_connection"
    }
}
