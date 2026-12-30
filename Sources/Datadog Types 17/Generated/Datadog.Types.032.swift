public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceControlDetectionData

        public init(data: Datadog.GovernanceControlDetectionData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceNotificationSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceNotificationSettingsData

        public init(data: Datadog.GovernanceNotificationSettingsData) {
            self.data = data
        }
    }
}
