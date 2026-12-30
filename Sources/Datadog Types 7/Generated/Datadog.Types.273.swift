public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallRespondersDataRelationshipsScheduleData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScheduleOnCallRespondersDataRelationshipsScheduleData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .schedules
        }

        private init(id: String, type: Datadog.ScheduleOnCallRespondersDataRelationshipsScheduleData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ScheduleOnCallRespondersDataRelationshipsScheduleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleOnCallRespondersDataRelationshipsScheduleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
