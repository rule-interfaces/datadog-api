public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_24
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserTeam]?
        public var included: [Datadog.UserTeamIncluded]?
        public var links: Datadog.TeamsResponseLinks?
        public var meta: Datadog.TeamsResponseMeta?

        public init(data: [Datadog.UserTeam]? = nil, included: [Datadog.UserTeamIncluded]? = nil, links: Datadog.TeamsResponseLinks? = nil, meta: Datadog.TeamsResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
