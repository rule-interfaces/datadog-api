public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON

extension Datadog {
    public enum ServiceDefinitionSchema: Hashable, Sendable, JSON.Coded {
        indirect case serviceDefinitionV1(Datadog.ServiceDefinitionV1)
        indirect case serviceDefinitionV2(Datadog.ServiceDefinitionV2)
        indirect case serviceDefinitionV2Dot1(Datadog.ServiceDefinitionV2Dot1)
        indirect case serviceDefinitionV2Dot2(Datadog.ServiceDefinitionV2Dot2)
        case other(JSON)
    }
}

extension Datadog.ServiceDefinitionSchema {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["schema-version"] == .string("v1") { return .serviceDefinitionV1(try Datadog.ServiceDefinitionV1.coder.parse(json: json)) }
                if json.isObject && json["schema-version"] == .string("v2") { return .serviceDefinitionV2(try Datadog.ServiceDefinitionV2.coder.parse(json: json)) }
                if json.isObject && json["schema-version"] == .string("v2.1") { return .serviceDefinitionV2Dot1(try Datadog.ServiceDefinitionV2Dot1.coder.parse(json: json)) }
                if json.isObject && json["schema-version"] == .string("v2.2") { return .serviceDefinitionV2Dot2(try Datadog.ServiceDefinitionV2Dot2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serviceDefinitionV1(let value): try Datadog.ServiceDefinitionV1.coder.json(value)
                case .serviceDefinitionV2(let value): try Datadog.ServiceDefinitionV2.coder.json(value)
                case .serviceDefinitionV2Dot1(let value): try Datadog.ServiceDefinitionV2Dot1.coder.json(value)
                case .serviceDefinitionV2Dot2(let value): try Datadog.ServiceDefinitionV2Dot2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
