public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum SyntheticsBasicAuth: Hashable, Sendable, JSON.Coded {
        indirect case syntheticsBasicAuthWeb(Datadog.SyntheticsBasicAuthWeb)
        indirect case syntheticsBasicAuthSigv4(Datadog.SyntheticsBasicAuthSigv4)
        indirect case syntheticsBasicAuthNtlm(Datadog.SyntheticsBasicAuthNTLM)
        indirect case syntheticsBasicAuthDigest(Datadog.SyntheticsBasicAuthDigest)
        indirect case syntheticsBasicAuthOauthClient(Datadog.SyntheticsBasicAuthOauthClient)
        indirect case syntheticsBasicAuthOauthRop(Datadog.SyntheticsBasicAuthOauthROP)
        indirect case syntheticsBasicAuthJwt(Datadog.SyntheticsBasicAuthJWT)
        case other(JSON)
    }
}

extension Datadog.SyntheticsBasicAuth {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("oauth-client") { return .syntheticsBasicAuthOauthClient(try Datadog.SyntheticsBasicAuthOauthClient.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("oauth-rop") { return .syntheticsBasicAuthOauthRop(try Datadog.SyntheticsBasicAuthOauthROP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("jwt") { return .syntheticsBasicAuthJwt(try Datadog.SyntheticsBasicAuthJWT.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sigv4") { return .syntheticsBasicAuthSigv4(try Datadog.SyntheticsBasicAuthSigv4.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("digest") { return .syntheticsBasicAuthDigest(try Datadog.SyntheticsBasicAuthDigest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ntlm") { return .syntheticsBasicAuthNtlm(try Datadog.SyntheticsBasicAuthNTLM.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web") { return .syntheticsBasicAuthWeb(try Datadog.SyntheticsBasicAuthWeb.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .syntheticsBasicAuthWeb(let value): try Datadog.SyntheticsBasicAuthWeb.coder.json(value)
                case .syntheticsBasicAuthSigv4(let value): try Datadog.SyntheticsBasicAuthSigv4.coder.json(value)
                case .syntheticsBasicAuthNtlm(let value): try Datadog.SyntheticsBasicAuthNTLM.coder.json(value)
                case .syntheticsBasicAuthDigest(let value): try Datadog.SyntheticsBasicAuthDigest.coder.json(value)
                case .syntheticsBasicAuthOauthClient(let value): try Datadog.SyntheticsBasicAuthOauthClient.coder.json(value)
                case .syntheticsBasicAuthOauthRop(let value): try Datadog.SyntheticsBasicAuthOauthROP.coder.json(value)
                case .syntheticsBasicAuthJwt(let value): try Datadog.SyntheticsBasicAuthJWT.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
