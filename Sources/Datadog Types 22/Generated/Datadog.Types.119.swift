public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum AuthNMappingIncluded: Hashable, Sendable, JSON.Coded {
        indirect case samlAssertionAttribute(Datadog.SAMLAssertionAttribute)
        indirect case role(Datadog.Role)
        indirect case authNMappingTeam(Datadog.AuthNMappingTeam)
        case other(JSON)
    }
}

extension Datadog.AuthNMappingIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("saml_assertion_attributes") { return .samlAssertionAttribute(try Datadog.SAMLAssertionAttribute.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("roles") { return .role(try Datadog.Role.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("team") { return .authNMappingTeam(try Datadog.AuthNMappingTeam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .samlAssertionAttribute(let value): try Datadog.SAMLAssertionAttribute.coder.json(value)
                case .role(let value): try Datadog.Role.coder.json(value)
                case .authNMappingTeam(let value): try Datadog.AuthNMappingTeam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
