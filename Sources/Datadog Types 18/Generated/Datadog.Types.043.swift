public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallTeamResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnCallTeamData

        public init(data: Datadog.OnCallTeamData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgConfigRead]

        public init(data: [Datadog.OrgConfigRead]) {
            self.data = data
        }
    }
}
