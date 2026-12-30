public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfiguredSchedule: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfiguredScheduleTargetAttributes
        public var id: String
        public var relationships: Datadog.ConfiguredScheduleTargetRelationships
        public let type: Datadog.ConfiguredSchedule.TypeValue

        public init(attributes: Datadog.ConfiguredScheduleTargetAttributes, id: String, relationships: Datadog.ConfiguredScheduleTargetRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .scheduleTarget
        }

        private init(attributes: Datadog.ConfiguredScheduleTargetAttributes, id: String, relationships: Datadog.ConfiguredScheduleTargetRelationships, type: Datadog.ConfiguredSchedule.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.ConfiguredSchedule.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfiguredSchedule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduleTarget = "schedule_target"
    }
}
