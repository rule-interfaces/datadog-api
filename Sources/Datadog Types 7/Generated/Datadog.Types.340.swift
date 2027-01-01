public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOQuery: Hashable, Sendable, JSON.Coded {
        public var denominator: String?
        public var metrics: [String]?
        public var numerator: String?

        public init(denominator: String? = nil, metrics: [String]? = nil, numerator: String? = nil) {
            self.denominator = denominator
            self.metrics = metrics
            self.numerator = numerator
        }
    }
}
