public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamPermissionSetting]?

        public init(data: [Datadog.TeamPermissionSetting]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPermissionSettingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamPermissionSetting?

        public init(data: Datadog.TeamPermissionSetting? = nil) {
            self.data = data
        }
    }
}
