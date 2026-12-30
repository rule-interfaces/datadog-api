public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSettingUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamPermissionSettingUpdate.TypeValue
        public var attributes: Datadog.TeamPermissionSettingUpdateAttributes?

        public init(attributes: Datadog.TeamPermissionSettingUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .teamPermissionSettings
        }

        private init(type: Datadog.TeamPermissionSettingUpdate.TypeValue, attributes: Datadog.TeamPermissionSettingUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.TeamPermissionSettingUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamPermissionSettingUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamPermissionSettings = "team_permission_settings"
    }
}
