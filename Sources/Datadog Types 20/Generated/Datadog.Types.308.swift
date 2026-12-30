public import Datadog_Types_1
public import Datadog_Types_16
public import JSON

extension Datadog {
    public enum CloudflareCredentials: Hashable, Sendable, JSON.Coded {
        indirect case cloudflareApiToken(Datadog.CloudflareAPIToken)
        indirect case cloudflareGlobalApiToken(Datadog.CloudflareGlobalAPIToken)
        case other(JSON)
    }
}

extension Datadog.CloudflareCredentials {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CloudflareGlobalAPIToken") { return .cloudflareGlobalApiToken(try Datadog.CloudflareGlobalAPIToken.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CloudflareAPIToken") { return .cloudflareApiToken(try Datadog.CloudflareAPIToken.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflareApiToken(let value): try Datadog.CloudflareAPIToken.coder.json(value)
                case .cloudflareGlobalApiToken(let value): try Datadog.CloudflareGlobalAPIToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
