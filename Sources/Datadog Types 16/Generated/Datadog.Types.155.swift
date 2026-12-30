public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateNotificationChannelAttributes: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.CreateNotificationChannelConfig?

        public init(config: Datadog.CreateNotificationChannelConfig? = nil) {
            self.config = config
        }
    }
}
