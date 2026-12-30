public import Coder
public import Datadog_Types_1
public import Datadog_Types_22
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedLongTasksResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AggregatedLongTasksResponseAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AggregatedLongTasksResponseData.TypeValue

        public init(attributes: Datadog.AggregatedLongTasksResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .aggregatedLongTasks
        }

        private init(attributes: Datadog.AggregatedLongTasksResponseAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AggregatedLongTasksResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AggregatedLongTasksResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AggregatedLongTasksResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedLongTasks = "aggregated_long_tasks"
    }
}
