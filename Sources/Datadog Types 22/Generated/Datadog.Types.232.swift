public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleOnCallResponderData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ScheduleOnCallResponderData.TypeValue
        public var attributes: Datadog.ScheduleOnCallResponderDataAttributes?
        public var id: String?
        public var relationships: Datadog.ScheduleOnCallResponderDataRelationships?

        public init(attributes: Datadog.ScheduleOnCallResponderDataAttributes? = nil, id: String? = nil, relationships: Datadog.ScheduleOnCallResponderDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .scheduleOncallResponder
        }

        private init(
            type: Datadog.ScheduleOnCallResponderData.TypeValue,
            attributes: Datadog.ScheduleOnCallResponderDataAttributes?,
            id: String?,
            relationships: Datadog.ScheduleOnCallResponderDataRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleOnCallResponderData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleOnCallResponderData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleOncallResponder = "schedule_oncall_responder"
    }
}
