public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ScheduleListItem.TypeValue
        public var attributes: Datadog.ScheduleDataAttributes?
        public var relationships: Datadog.ScheduleListItemRelationships?

        public init(id: String, attributes: Datadog.ScheduleDataAttributes? = nil, relationships: Datadog.ScheduleListItemRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .schedules
        }

        private init(id: String, type: Datadog.ScheduleListItem.TypeValue, attributes: Datadog.ScheduleDataAttributes?, relationships: Datadog.ScheduleListItemRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleListItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleListItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
