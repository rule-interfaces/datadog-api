public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteSearchResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var suites: [Datadog.SyntheticsSuite]?
        public var total: Int32?

        public init(suites: [Datadog.SyntheticsSuite]? = nil, total: Int32? = nil) {
            self.suites = suites
            self.total = total
        }
    }
}
