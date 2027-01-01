public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSettingAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.TeamPermissionSettingAttributes.Action?
        public var editable: Bool?
        public var options: [Datadog.TeamPermissionSettingAttributes.Options]?
        public var title: String?
        public var value: Datadog.TeamPermissionSettingAttributes.Value?

        public init(
            action: Datadog.TeamPermissionSettingAttributes.Action? = nil,
            editable: Bool? = nil,
            options: [Datadog.TeamPermissionSettingAttributes.Options]? = nil,
            title: String? = nil,
            value: Datadog.TeamPermissionSettingAttributes.Value? = nil
        ) {
            self.action = action
            self.editable = editable
            self.options = options
            self.title = title
            self.value = value
        }
    }
}

extension Datadog.TeamPermissionSettingAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manage_membership": .manageMembership
            case "edit": .edit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manageMembership: "manage_membership"
        case .edit: "edit"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamPermissionSettingAttributes.Options {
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

extension Datadog.TeamPermissionSettingAttributes.Value {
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

extension Datadog.TeamPermissionSettingAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manageMembership
        case edit
        case other(String)
    }
}

extension Datadog.TeamPermissionSettingAttributes {
    public enum Options: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admins
        case members
        case organization
        case userAccessManage
        case teamsManage
        case other(String)
    }
}

extension Datadog.TeamPermissionSettingAttributes {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admins
        case members
        case organization
        case userAccessManage
        case teamsManage
        case other(String)
    }
}
