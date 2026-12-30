public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetSchedule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetScheduleAttributes
        public var id: String
        public let type: Datadog.FleetSchedule.TypeValue

        public init(attributes: Datadog.FleetScheduleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .schedule
        }

        private init(attributes: Datadog.FleetScheduleAttributes, id: String, type: Datadog.FleetSchedule.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetSchedule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetSchedule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedule
    }
}
