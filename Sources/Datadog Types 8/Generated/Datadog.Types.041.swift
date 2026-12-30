public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSettingUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var value: Datadog.TeamPermissionSettingUpdateAttributes.Value?

        public init(value: Datadog.TeamPermissionSettingUpdateAttributes.Value? = nil) {
            self.value = value
        }
    }
}

extension Datadog.TeamPermissionSettingUpdateAttributes.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admins": .admins
            case "members": .members
            case "organization": .organization
            case "user_access_manage": .userAccessManage
            case "teams_manage": .teamsManage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admins: "admins"
        case .members: "members"
        case .organization: "organization"
        case .userAccessManage: "user_access_manage"
        case .teamsManage: "teams_manage"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamPermissionSettingUpdateAttributes {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admins
        case members
        case organization
        case userAccessManage
        case teamsManage
        case other(String)
    }
}
