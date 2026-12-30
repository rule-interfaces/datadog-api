public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingRelationships: Hashable, Sendable, JSON.Coded {
        public var role: Datadog.RelationshipToRole?
        public var samlAssertionAttribute: Datadog.RelationshipToSAMLAssertionAttribute?
        public var team: Datadog.RelationshipToTeam?

        public init(role: Datadog.RelationshipToRole? = nil, samlAssertionAttribute: Datadog.RelationshipToSAMLAssertionAttribute? = nil, team: Datadog.RelationshipToTeam? = nil) {
            self.role = role
            self.samlAssertionAttribute = samlAssertionAttribute
            self.team = team
        }
    }
}
