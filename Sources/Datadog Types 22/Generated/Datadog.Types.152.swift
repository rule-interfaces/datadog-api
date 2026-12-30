public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ScheduleData.TypeValue
        public var attributes: Datadog.ScheduleDataAttributes?
        public var id: String?
        public var relationships: Datadog.ScheduleDataRelationships?

        public init(attributes: Datadog.ScheduleDataAttributes? = nil, id: String? = nil, relationships: Datadog.ScheduleDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .schedules
        }

        private init(type: Datadog.ScheduleData.TypeValue, attributes: Datadog.ScheduleDataAttributes?, id: String?, relationships: Datadog.ScheduleDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schedules
    }
}
