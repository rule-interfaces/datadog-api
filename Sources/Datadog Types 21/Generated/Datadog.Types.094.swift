public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MuteRuleDataResponse

        public init(data: Datadog.MuteRuleDataResponse) {
            self.data = data
        }
    }
}
