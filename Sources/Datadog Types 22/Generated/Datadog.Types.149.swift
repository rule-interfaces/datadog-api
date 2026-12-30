public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallRespondersData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ScheduleOnCallRespondersData.TypeValue
        public var attributes: Datadog.ScheduleOnCallRespondersDataAttributes?
        public var id: String?
        public var relationships: Datadog.ScheduleOnCallRespondersDataRelationships?

        public init(attributes: Datadog.ScheduleOnCallRespondersDataAttributes? = nil, id: String? = nil, relationships: Datadog.ScheduleOnCallRespondersDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .scheduleOncallResponders
        }

        private init(
            type: Datadog.ScheduleOnCallRespondersData.TypeValue,
            attributes: Datadog.ScheduleOnCallRespondersDataAttributes?,
            id: String?,
            relationships: Datadog.ScheduleOnCallRespondersDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleOnCallRespondersData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleOnCallRespondersData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleOncallResponders = "schedule_oncall_responders"
    }
}
