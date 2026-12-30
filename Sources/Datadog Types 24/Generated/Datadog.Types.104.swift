public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamOnCallResponders: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamOnCallRespondersData?
        public var included: [Datadog.TeamOnCallRespondersIncluded]?

        public init(data: Datadog.TeamOnCallRespondersData? = nil, included: [Datadog.TeamOnCallRespondersIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
