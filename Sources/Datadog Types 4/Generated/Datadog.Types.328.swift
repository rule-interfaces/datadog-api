public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaCategoryMapperFallback: Hashable, Sendable, JSON.Coded {
        public var sources: [String: [String]]?
        public var values: [String: String]?

        public init(sources: [String: [String]]? = nil, values: [String: String]? = nil) {
            self.sources = sources
            self.values = values
        }
    }
}
