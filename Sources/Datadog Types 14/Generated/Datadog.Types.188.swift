public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategySpec: Hashable, Sendable, JSON.Coded {
        public var condition: String
        public var keyParts: [Datadog.SignalGroupingStrategySpecKeyPart]
        public var related: Datadog.SignalGroupingRelatedSignals
        public var triggering: Datadog.SignalGroupingSignalSelection

        public init(condition: String, keyParts: [Datadog.SignalGroupingStrategySpecKeyPart], related: Datadog.SignalGroupingRelatedSignals, triggering: Datadog.SignalGroupingSignalSelection) {
            self.condition = condition
            self.keyParts = keyParts
            self.related = related
            self.triggering = triggering
        }
    }
}
