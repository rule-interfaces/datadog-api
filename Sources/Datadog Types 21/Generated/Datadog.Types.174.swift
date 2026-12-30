public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgAuthorizedClientAttributes
        public var id: String
        public var relationships: Datadog.OrgAuthorizedClientRelationships
        public let type: Datadog.OrgAuthorizedClientData.TypeValue

        public init(attributes: Datadog.OrgAuthorizedClientAttributes, id: String, relationships: Datadog.OrgAuthorizedClientRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgAuthorizedClients
        }

        private init(attributes: Datadog.OrgAuthorizedClientAttributes, id: String, relationships: Datadog.OrgAuthorizedClientRelationships, type: Datadog.OrgAuthorizedClientData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgAuthorizedClientData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgAuthorizedClientData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgAuthorizedClients = "org_authorized_clients"
    }
}
