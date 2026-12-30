public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlackIntegrationChannel: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.SlackIntegrationChannelDisplay?
        public var name: String?

        public init(display: Datadog.SlackIntegrationChannelDisplay? = nil, name: String? = nil) {
            self.display = display
            self.name = name
        }
    }
}
