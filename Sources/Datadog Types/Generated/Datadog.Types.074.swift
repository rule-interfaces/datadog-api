public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UserTeam?
        public var included: [Datadog.UserTeamIncluded]?

        public init(data: Datadog.UserTeam? = nil, included: [Datadog.UserTeamIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
