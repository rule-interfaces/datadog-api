public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_4
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVulnerabilitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Vulnerability]
        public var links: Datadog.Links?
        public var meta: Datadog.Metadata?

        public init(data: [Datadog.Vulnerability], links: Datadog.Links? = nil, meta: Datadog.Metadata? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
