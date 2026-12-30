public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineClientIdentity: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineClientIdentityWithAllowlistFile(Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile)
        indirect case observabilityPipelineClientIdentityWithInlineAllowlist(Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineClientIdentity {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["allowlist_file"]) {
                    return .observabilityPipelineClientIdentityWithAllowlistFile(try Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["allowlist"]) {
                    return .observabilityPipelineClientIdentityWithInlineAllowlist(try Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineClientIdentityWithAllowlistFile(let value): try Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile.coder.json(value)
                case .observabilityPipelineClientIdentityWithInlineAllowlist(let value): try Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
