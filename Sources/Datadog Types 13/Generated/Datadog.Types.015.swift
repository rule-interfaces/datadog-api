public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.OrgAuthorizedClientUpdateData.TypeValue
        public var attributes: Datadog.OrgAuthorizedClientUpdateAttributes?

        public init(id: String, attributes: Datadog.OrgAuthorizedClientUpdateAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .orgAuthorizedClients
        }

        private init(id: String, type: Datadog.OrgAuthorizedClientUpdateData.TypeValue, attributes: Datadog.OrgAuthorizedClientUpdateAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.OrgAuthorizedClientUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgAuthorizedClientUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgAuthorizedClients = "org_authorized_clients"
    }
}
