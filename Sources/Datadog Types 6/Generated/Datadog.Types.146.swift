public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricFilter: Hashable, Sendable, JSON.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMMetricGroupBy: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var tagName: String?

        public init(path: String, tagName: String? = nil) {
            self.path = path
            self.tagName = tagName
        }
    }
}
