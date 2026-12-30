public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SignalGroupingStrategyCreateAttributes
        public let type: Datadog.SignalGroupingStrategyCreateData.TypeValue

        public init(attributes: Datadog.SignalGroupingStrategyCreateAttributes) {
            self.attributes = attributes
            self.type = .signalGroupingStrategies
        }

        private init(attributes: Datadog.SignalGroupingStrategyCreateAttributes, type: Datadog.SignalGroupingStrategyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SignalGroupingStrategyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalGroupingStrategies = "signal_grouping_strategies"
    }
}
