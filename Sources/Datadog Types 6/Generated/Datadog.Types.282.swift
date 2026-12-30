public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToAccessTokenOwnerData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.RelationshipToAccessTokenOwnerData.TypeValue

        public init(id: String, type: Datadog.RelationshipToAccessTokenOwnerData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RelationshipToAccessTokenOwnerData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "service_account": .serviceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .serviceAccount: "service_account"
        case .other(let value): value
        }
    }
}

extension Datadog.RelationshipToAccessTokenOwnerData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case serviceAccount
        case other(String)
    }
}
