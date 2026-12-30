public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ScheduleUpdateRequestDataAttributes
        public var id: String
        public let type: Datadog.ScheduleUpdateRequestData.TypeValue
        public var relationships: Datadog.ScheduleUpdateRequestDataRelationships?

        public init(attributes: Datadog.ScheduleUpdateRequestDataAttributes, id: String, relationships: Datadog.ScheduleUpdateRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .schedules
        }

        private init(
            attributes: Datadog.ScheduleUpdateRequestDataAttributes,
            id: String,
            type: Datadog.ScheduleUpdateRequestData.TypeValue,
            relationships: Datadog.ScheduleUpdateRequestDataRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
