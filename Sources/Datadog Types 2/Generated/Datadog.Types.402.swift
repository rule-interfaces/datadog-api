public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfiguredScheduleTarget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ConfiguredScheduleTarget.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .scheduleTarget
        }

        private init(id: String, type: Datadog.ConfiguredScheduleTarget.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ConfiguredScheduleTarget.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfiguredScheduleTarget {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleTarget = "schedule_target"
    }
}
