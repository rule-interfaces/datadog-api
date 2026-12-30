public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormVersionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FormVersionData

        public init(data: Datadog.FormVersionData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ControlNotificationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ControlNotificationSettingsData

        public init(data: Datadog.ControlNotificationSettingsData) {
            self.data = data
        }
    }
}
