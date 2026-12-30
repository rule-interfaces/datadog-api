public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyConfigurationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SignalGroupingStrategyConfigurationAttributes
        public var id: String
        public let type: Datadog.SignalGroupingStrategyConfigurationData.TypeValue

        public init(attributes: Datadog.SignalGroupingStrategyConfigurationAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .signalGroupingStrategiesConfiguration
        }

        private init(attributes: Datadog.SignalGroupingStrategyConfigurationAttributes, id: String, type: Datadog.SignalGroupingStrategyConfigurationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SignalGroupingStrategyConfigurationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyConfigurationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalGroupingStrategiesConfiguration = "signal_grouping_strategies_configuration"
    }
}
