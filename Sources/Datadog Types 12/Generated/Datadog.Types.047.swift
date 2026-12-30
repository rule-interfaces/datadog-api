public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleReorderResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MuteRuleReorderItem]

        public init(data: [Datadog.MuteRuleReorderItem]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteFindingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MuteFindingsResponseData?

        public init(data: Datadog.MuteFindingsResponseData? = nil) {
            self.data = data
        }
    }
}
