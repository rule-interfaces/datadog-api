public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2WellKnownSitesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OAuth2WellKnownSitesData

        public init(data: Datadog.OAuth2WellKnownSitesData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallTeamsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OnCallTeamData]

        public init(data: [Datadog.OnCallTeamData]) {
            self.data = data
        }
    }
}
