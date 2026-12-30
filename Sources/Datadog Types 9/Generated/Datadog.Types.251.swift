public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSLambdaForwarderConfigLogSourceConfig: Hashable, Sendable, JSON.Coded {
        public var tagFilters: [Datadog.AWSLogSourceTagFilter]?

        public init(tagFilters: [Datadog.AWSLogSourceTagFilter]? = nil) {
            self.tagFilters = tagFilters
        }
    }
}
