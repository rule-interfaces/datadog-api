public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var description: String?
        public var name: String?
        public var spec: Datadog.SignalGroupingStrategySpec?
        public var strategyType: String?

        public init(version: Int64, description: String? = nil, name: String? = nil, spec: Datadog.SignalGroupingStrategySpec? = nil, strategyType: String? = nil) {
            self.version = version
            self.description = description
            self.name = name
            self.spec = spec
            self.strategyType = strategyType
        }
    }
}
