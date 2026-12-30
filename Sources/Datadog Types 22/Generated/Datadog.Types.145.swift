import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryWithRelationships: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RestrictionQueryWithRelationships.TypeValue.logsRestrictionQueries)
        public let type: Datadog.RestrictionQueryWithRelationships.TypeValue
        public var attributes: Datadog.RestrictionQueryAttributes?
        public var id: String?
        public var relationships: Datadog.UserRelationships?

        public init(attributes: Datadog.RestrictionQueryAttributes? = nil, id: String? = nil, relationships: Datadog.UserRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .logsRestrictionQueries
        }

        private init(type: Datadog.RestrictionQueryWithRelationships.TypeValue, attributes: Datadog.RestrictionQueryAttributes?, id: String?, relationships: Datadog.UserRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.RestrictionQueryWithRelationships.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RestrictionQueryWithRelationships {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsRestrictionQueries = "logs_restriction_queries"
    }
}
