public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineCategoryProcessorCategory: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.EventPipelineFilter?
        public var name: String?

        public init(filter: Datadog.EventPipelineFilter? = nil, name: String? = nil) {
            self.filter = filter
            self.name = name
        }
    }
}
