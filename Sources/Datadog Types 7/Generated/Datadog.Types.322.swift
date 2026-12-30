public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallResponderDataRelationshipsShiftsDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScheduleOnCallResponderDataRelationshipsShiftsDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .shifts
        }

        private init(id: String, type: Datadog.ScheduleOnCallResponderDataRelationshipsShiftsDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ScheduleOnCallResponderDataRelationshipsShiftsDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleOnCallResponderDataRelationshipsShiftsDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shifts
    }
}
