public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3DatadogPerformance: Hashable, Sendable, JSON.Coded {
        public var tags: [String]?

        public init(tags: [String]? = nil) {
            self.tags = tags
        }
    }
}
