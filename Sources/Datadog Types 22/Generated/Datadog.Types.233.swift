public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleMember: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ScheduleMember.TypeValue
        public var id: String?
        public var relationships: Datadog.ScheduleMemberRelationships?

        public init(id: String? = nil, relationships: Datadog.ScheduleMemberRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .members
        }

        private init(type: Datadog.ScheduleMember.TypeValue, id: String?, relationships: Datadog.ScheduleMemberRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.ScheduleMember.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScheduleMember {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case members
    }
}
