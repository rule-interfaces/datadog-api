public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansMetricUpdateCompute: Hashable, Sendable, JSON.Coded {
        public var includePercentiles: Bool?

        public init(includePercentiles: Bool? = nil) {
            self.includePercentiles = includePercentiles
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansFilterCreate: Hashable, Sendable, JSON.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}
