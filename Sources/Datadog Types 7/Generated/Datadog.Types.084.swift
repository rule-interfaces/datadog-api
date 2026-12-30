public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricFilter: Hashable, Sendable, JSON.Coded {
        public var query: String?

        public init(query: String? = nil) {
            self.query = query
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricGroupBy: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var tagName: String?

        public init(path: String, tagName: String? = nil) {
            self.path = path
            self.tagName = tagName
        }
    }
}
