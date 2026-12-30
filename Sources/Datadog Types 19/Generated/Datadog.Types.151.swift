public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spec: Datadog.SignalGroupingStrategySpec
        public var description: String?
        public var strategyType: String?

        public init(name: String, spec: Datadog.SignalGroupingStrategySpec, description: String? = nil, strategyType: String? = nil) {
            self.name = name
            self.spec = spec
            self.description = description
            self.strategyType = strategyType
        }
    }
}
