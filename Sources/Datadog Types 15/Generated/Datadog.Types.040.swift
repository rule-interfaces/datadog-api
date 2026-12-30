public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedLongTasksRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AggregatedLongTasksRequestAttributes
        public let type: Datadog.AggregatedLongTasksRequestData.TypeValue

        public init(attributes: Datadog.AggregatedLongTasksRequestAttributes) {
            self.attributes = attributes
            self.type = .aggregatedLongTasks
        }

        private init(attributes: Datadog.AggregatedLongTasksRequestAttributes, type: Datadog.AggregatedLongTasksRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AggregatedLongTasksRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AggregatedLongTasksRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedLongTasks = "aggregated_long_tasks"
    }
}
