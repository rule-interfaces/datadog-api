public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNotificationChannelsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.NotificationChannelData]?

        public init(data: [Datadog.NotificationChannelData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannel: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NotificationChannelData?

        public init(data: Datadog.NotificationChannelData? = nil) {
            self.data = data
        }
    }
}
