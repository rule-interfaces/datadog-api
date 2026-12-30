public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSecurityFindingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityFindingsData]?
        public var links: Datadog.SecurityFindingsLinks?
        public var meta: Datadog.SecurityFindingsMeta?

        public init(data: [Datadog.SecurityFindingsData]? = nil, links: Datadog.SecurityFindingsLinks? = nil, meta: Datadog.SecurityFindingsMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
