public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthHostIssuesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AgentHealthHostIssuesData

        public init(data: Datadog.AgentHealthHostIssuesData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUsersResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnonymizeUsersResponseData?

        public init(data: Datadog.AnonymizeUsersResponseData? = nil) {
            self.data = data
        }
    }
}
