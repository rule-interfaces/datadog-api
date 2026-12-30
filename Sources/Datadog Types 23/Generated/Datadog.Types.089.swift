public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgAuthorizedClientData

        public init(data: Datadog.OrgAuthorizedClientData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgConnection]
        public var meta: Datadog.OrgConnectionListResponseMeta?

        public init(data: [Datadog.OrgConnection], meta: Datadog.OrgConnectionListResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
