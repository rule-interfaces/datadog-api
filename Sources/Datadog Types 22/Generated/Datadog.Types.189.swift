public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SignalGroupingStrategyAttributes
        public var id: String
        public let type: Datadog.SignalGroupingStrategyData.TypeValue
        public var links: Datadog.SignalGroupingStrategyLinks?

        public init(attributes: Datadog.SignalGroupingStrategyAttributes, id: String, links: Datadog.SignalGroupingStrategyLinks? = nil) {
            self.attributes = attributes
            self.id = id
            self.links = links
            self.type = .signalGroupingStrategies
        }

        private init(attributes: Datadog.SignalGroupingStrategyAttributes, id: String, type: Datadog.SignalGroupingStrategyData.TypeValue, links: Datadog.SignalGroupingStrategyLinks?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.links = links
        }
    }
}

extension Datadog.SignalGroupingStrategyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signalGroupingStrategies = "signal_grouping_strategies"
    }
}
