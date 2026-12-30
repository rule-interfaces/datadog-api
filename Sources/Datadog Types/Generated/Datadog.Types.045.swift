public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPowerpacksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.PowerpackData]?
        public var included: [Datadog.User]?
        public var links: Datadog.PowerpackResponseLinks?
        public var meta: Datadog.PowerpacksResponseMeta?

        public init(data: [Datadog.PowerpackData]? = nil, included: [Datadog.User]? = nil, links: Datadog.PowerpackResponseLinks? = nil, meta: Datadog.PowerpacksResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
