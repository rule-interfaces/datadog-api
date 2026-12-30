public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientRelationshipUserAuthorizedClientsData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .userAuthorizedClients
        }

        private init(id: String, type: Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgAuthorizedClientRelationshipUserAuthorizedClientsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAuthorizedClients = "user_authorized_clients"
    }
}
