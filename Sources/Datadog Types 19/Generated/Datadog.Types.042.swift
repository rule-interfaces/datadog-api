public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatUserDataArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SeatUserData]?
        public var meta: Datadog.SeatUserMeta?

        public init(data: [Datadog.SeatUserData]? = nil, meta: Datadog.SeatUserMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityIaCCustomRuleData

        public init(data: Datadog.SecurityIaCCustomRuleData) {
            self.data = data
        }
    }
}
