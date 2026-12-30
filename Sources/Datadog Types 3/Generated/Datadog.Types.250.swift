public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicySlackScopeRule: Hashable, Sendable, JSON.Coded {
        public var channelNameSelectors: [String]

        public init(channelNameSelectors: [String]) {
            self.channelNameSelectors = channelNameSelectors
        }
    }
}
