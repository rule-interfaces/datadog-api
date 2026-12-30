public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyDefinition: Hashable, Sendable, JSON.Coded {
        public var keyParts: [Datadog.SignalGroupingStrategyKeyPart]
        public var lookback: Int64
        public var matchingExpression: String
        public var queryTemplate: String

        public init(keyParts: [Datadog.SignalGroupingStrategyKeyPart], lookback: Int64, matchingExpression: String, queryTemplate: String) {
            self.keyParts = keyParts
            self.lookback = lookback
            self.matchingExpression = matchingExpression
            self.queryTemplate = queryTemplate
        }
    }
}
