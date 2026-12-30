public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToServiceAccountData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RelationshipToServiceAccountData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .serviceAccount
        }

        private init(id: String, type: Datadog.RelationshipToServiceAccountData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToServiceAccountData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RelationshipToServiceAccountData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceAccount = "service_account"
    }
}
