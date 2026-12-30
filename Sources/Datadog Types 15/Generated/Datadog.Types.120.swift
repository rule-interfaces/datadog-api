public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSetting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamPermissionSetting.TypeValue
        public var attributes: Datadog.TeamPermissionSettingAttributes?

        public init(id: String, attributes: Datadog.TeamPermissionSettingAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .teamPermissionSettings
        }

        private init(id: String, type: Datadog.TeamPermissionSetting.TypeValue, attributes: Datadog.TeamPermissionSettingAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TeamPermissionSetting.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamPermissionSetting {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamPermissionSettings = "team_permission_settings"
    }
}
