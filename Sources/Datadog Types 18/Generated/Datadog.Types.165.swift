public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationChannelAttributes: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        public var config: Datadog.NotificationChannelConfig?

        public init(active: Bool? = nil, config: Datadog.NotificationChannelConfig? = nil) {
            self.active = active
            self.config = config
        }
    }
}
