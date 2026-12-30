public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyConfigurationUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SignalGroupingStrategyConfigurationUpdateAttributes
        public var id: String
        public let type: Datadog.SignalGroupingStrategyConfigurationUpdateData.TypeValue

        public init(attributes: Datadog.SignalGroupingStrategyConfigurationUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .signalGroupingStrategiesConfiguration
        }

        private init(attributes: Datadog.SignalGroupingStrategyConfigurationUpdateAttributes, id: String, type: Datadog.SignalGroupingStrategyConfigurationUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SignalGroupingStrategyConfigurationUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyConfigurationUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalGroupingStrategiesConfiguration = "signal_grouping_strategies_configuration"
    }
}
