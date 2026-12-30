public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyConfigurationUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var values: JSON
        public var version: Int64?

        public init(values: JSON, version: Int64? = nil) {
            self.values = values
            self.version = version
        }
    }
}
