public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SignalGroupingStrategyUpdateAttributes
        public var id: String
        public let type: Datadog.SignalGroupingStrategyUpdateData.TypeValue

        public init(attributes: Datadog.SignalGroupingStrategyUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .signalGroupingStrategies
        }

        private init(attributes: Datadog.SignalGroupingStrategyUpdateAttributes, id: String, type: Datadog.SignalGroupingStrategyUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SignalGroupingStrategyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalGroupingStrategies = "signal_grouping_strategies"
    }
}
