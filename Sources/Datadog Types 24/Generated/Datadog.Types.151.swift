public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamConnection]?
        public var meta: Datadog.ConnectionsResponseMeta?

        public init(data: [Datadog.TeamConnection]? = nil, meta: Datadog.ConnectionsResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSyncResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamSyncData]?

        public init(data: [Datadog.TeamSyncData]? = nil) {
            self.data = data
        }
    }
}
