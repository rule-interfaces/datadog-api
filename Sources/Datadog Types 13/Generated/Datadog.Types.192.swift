public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageLiveCall: Hashable, Sendable, JSON.Coded {
        public var callOver: Datadog.OnCallPageLiveCallOver?

        public init(callOver: Datadog.OnCallPageLiveCallOver? = nil) {
            self.callOver = callOver
        }
    }
}
