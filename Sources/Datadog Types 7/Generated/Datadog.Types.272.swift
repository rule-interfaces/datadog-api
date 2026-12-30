public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallRespondersDataRelationshipsRespondersDataItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScheduleOnCallRespondersDataRelationshipsRespondersDataItems.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .scheduleOncallResponder
        }

        private init(id: String, type: Datadog.ScheduleOnCallRespondersDataRelationshipsRespondersDataItems.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ScheduleOnCallRespondersDataRelationshipsRespondersDataItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleOnCallRespondersDataRelationshipsRespondersDataItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleOncallResponder = "schedule_oncall_responder"
    }
}
