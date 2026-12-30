public import Datadog_Types_1
public import Datadog_Types_16
public import JSON

extension Datadog {
    public enum AuthNMappingUpdateRelationships: Hashable, Sendable, JSON.Coded {
        indirect case authNMappingRelationshipToRole(Datadog.AuthNMappingRelationshipToRole)
        indirect case authNMappingRelationshipToTeam(Datadog.AuthNMappingRelationshipToTeam)
        case other(JSON)
    }
}

extension Datadog.AuthNMappingUpdateRelationships {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["role"]) { return .authNMappingRelationshipToRole(try Datadog.AuthNMappingRelationshipToRole.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["team"]) { return .authNMappingRelationshipToTeam(try Datadog.AuthNMappingRelationshipToTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authNMappingRelationshipToRole(let value): try Datadog.AuthNMappingRelationshipToRole.coder.json(value)
                case .authNMappingRelationshipToTeam(let value): try Datadog.AuthNMappingRelationshipToTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
