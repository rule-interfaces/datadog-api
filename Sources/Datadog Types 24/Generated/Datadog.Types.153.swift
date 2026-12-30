public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Team]?
        public var included: [Datadog.TeamIncluded]?
        public var links: Datadog.TeamsResponseLinks?
        public var meta: Datadog.TeamsResponseMeta?

        public init(data: [Datadog.Team]? = nil, included: [Datadog.TeamIncluded]? = nil, links: Datadog.TeamsResponseLinks? = nil, meta: Datadog.TeamsResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
