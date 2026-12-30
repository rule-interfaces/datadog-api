public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ScheduleCreateRequestDataAttributes
        public let type: Datadog.ScheduleCreateRequestData.TypeValue
        public var relationships: Datadog.ScheduleCreateRequestDataRelationships?

        public init(attributes: Datadog.ScheduleCreateRequestDataAttributes, relationships: Datadog.ScheduleCreateRequestDataRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .schedules
        }

        private init(attributes: Datadog.ScheduleCreateRequestDataAttributes, type: Datadog.ScheduleCreateRequestData.TypeValue, relationships: Datadog.ScheduleCreateRequestDataRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
