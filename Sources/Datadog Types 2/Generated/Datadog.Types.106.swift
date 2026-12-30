public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagAttributes: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var value: String

        public init(sources: [String], value: String) {
            self.sources = sources
            self.value = value
        }
    }
}
