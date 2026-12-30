public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GlobalOrgData]
        public var links: Datadog.GlobalOrgsLinks?
        public var meta: Datadog.GlobalOrgsMeta?

        public init(data: [Datadog.GlobalOrgData], links: Datadog.GlobalOrgsLinks? = nil, meta: Datadog.GlobalOrgsMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
