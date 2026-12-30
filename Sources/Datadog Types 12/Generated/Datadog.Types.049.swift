public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.JobCreateResponseData?

        public init(data: Datadog.JobCreateResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsExclusion: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var filter: Datadog.LogsExclusionFilter?
        public var isEnabled: Bool?

        public init(name: String, filter: Datadog.LogsExclusionFilter? = nil, isEnabled: Bool? = nil) {
            self.name = name
            self.filter = filter
            self.isEnabled = isEnabled
        }
    }
}
