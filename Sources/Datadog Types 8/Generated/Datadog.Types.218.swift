public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientRelationshipOAuth2ClientData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UserAuthorizedClientRelationshipOAuth2ClientData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .oauth2Clients
        }

        private init(id: String, type: Datadog.UserAuthorizedClientRelationshipOAuth2ClientData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UserAuthorizedClientRelationshipOAuth2ClientData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserAuthorizedClientRelationshipOAuth2ClientData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2Clients = "oauth2_clients"
    }
}
