public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageTargetRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.OnCallPageTargetRelationshipData.TypeValue

        public init(id: String, type: Datadog.OnCallPageTargetRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OnCallPageTargetRelationshipData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "teams": .teams
            case "users": .users
            case "cross_org_handles": .crossOrgHandles
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .teams: "teams"
        case .users: "users"
        case .crossOrgHandles: "cross_org_handles"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageTargetRelationshipData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case teams
        case users
        case crossOrgHandles
        case other(String)
    }
}
