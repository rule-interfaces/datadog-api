import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeMonitorIncludedItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DowntimeMonitorIncludedItem.TypeValue.monitors)
        public let type: Datadog.DowntimeMonitorIncludedItem.TypeValue
        public var attributes: Datadog.DowntimeMonitorIncludedAttributes?
        public var id: Int64?

        public init(attributes: Datadog.DowntimeMonitorIncludedAttributes? = nil, id: Int64? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .monitors
        }

        private init(type: Datadog.DowntimeMonitorIncludedItem.TypeValue, attributes: Datadog.DowntimeMonitorIncludedAttributes?, id: Int64?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DowntimeMonitorIncludedItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeMonitorIncludedItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitors
    }
}
