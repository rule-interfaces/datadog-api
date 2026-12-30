public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamOnCallRespondersDataRelationshipsResponders: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamOnCallRespondersDataRelationshipsRespondersDataItems]?

        public init(data: [Datadog.TeamOnCallRespondersDataRelationshipsRespondersDataItems]? = nil) {
            self.data = data
        }
    }
}
