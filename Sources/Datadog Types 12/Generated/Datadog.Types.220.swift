public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsCategoryProcessorCategory: Hashable, Sendable, JSON.Coded {
        public var filter: Datadog.LogsFilter?
        public var name: String?

        public init(filter: Datadog.LogsFilter? = nil, name: String? = nil) {
            self.filter = filter
            self.name = name
        }
    }
}
