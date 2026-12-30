import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeRelationshipsMonitorData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DowntimeRelationshipsMonitorData.TypeValue.monitors)
        public let type: Datadog.DowntimeRelationshipsMonitorData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .monitors
        }

        private init(type: Datadog.DowntimeRelationshipsMonitorData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DowntimeRelationshipsMonitorData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeRelationshipsMonitorData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monitors
    }
}
