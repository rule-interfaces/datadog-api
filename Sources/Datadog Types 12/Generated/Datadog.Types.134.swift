import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorDowntimeMatchResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonitorDowntimeMatchResponseData.TypeValue.downtimeMatch)
        public let type: Datadog.MonitorDowntimeMatchResponseData.TypeValue
        public var attributes: Datadog.MonitorDowntimeMatchResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.MonitorDowntimeMatchResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .downtimeMatch
        }

        private init(type: Datadog.MonitorDowntimeMatchResponseData.TypeValue, attributes: Datadog.MonitorDowntimeMatchResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonitorDowntimeMatchResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonitorDowntimeMatchResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtimeMatch = "downtime_match"
    }
}
