public import Datadog_Types_1
public import Datadog_Types_16
public import JSON

extension Datadog {
    public enum CloudflareCredentialsUpdate: Hashable, Sendable, JSON.Coded {
        indirect case cloudflareApiTokenUpdate(Datadog.CloudflareAPITokenUpdate)
        indirect case cloudflareGlobalApiTokenUpdate(Datadog.CloudflareGlobalAPITokenUpdate)
        case other(JSON)
    }
}

extension Datadog.CloudflareCredentialsUpdate {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("CloudflareAPIToken") { return .cloudflareApiTokenUpdate(try Datadog.CloudflareAPITokenUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CloudflareGlobalAPIToken") { return .cloudflareGlobalApiTokenUpdate(try Datadog.CloudflareGlobalAPITokenUpdate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .cloudflareApiTokenUpdate(let value): try Datadog.CloudflareAPITokenUpdate.coder.json(value)
                case .cloudflareGlobalApiTokenUpdate(let value): try Datadog.CloudflareGlobalAPITokenUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
