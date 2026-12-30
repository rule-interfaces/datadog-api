public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsFilter: Hashable, Sendable, JSON.Coded {
        public var query: String?

        public init(query: String? = nil) {
            self.query = query
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsPipelinesOrder: Hashable, Sendable, JSON.Coded {
        public var pipelineIds: [String]

        public init(pipelineIds: [String]) {
            self.pipelineIds = pipelineIds
        }
    }
}
