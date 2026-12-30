public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Issue?
        public var included: [Datadog.IssueIncluded]?

        public init(data: Datadog.Issue? = nil, included: [Datadog.IssueIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelinesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EventPipelineData]

        public init(data: [Datadog.EventPipelineData]) {
            self.data = data
        }
    }
}
