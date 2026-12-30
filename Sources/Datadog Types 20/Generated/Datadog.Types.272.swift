public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafCustomRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var blocking: Bool
        public var conditions: [Datadog.ApplicationSecurityWafCustomRuleCondition]
        public var enabled: Bool
        public var name: String
        public var tags: Datadog.ApplicationSecurityWafCustomRuleTags
        public var action: Datadog.ApplicationSecurityWafCustomRuleAction?
        public var expireAtSeconds: Int64?
        public var metadata: Datadog.ApplicationSecurityWafCustomRuleMetadata?
        public var output: Datadog.ApplicationSecurityWafCustomRuleOutput?
        public var pathGlob: String?
        public var policies: [Datadog.ApplicationSecurityWafCustomRulePolicy]?
        public var scope: [Datadog.ApplicationSecurityWafCustomRuleScope]?
        public var transformers: [Datadog.ApplicationSecurityWafCustomRuleAttributes.Transformers]?

        public init(
            blocking: Bool,
            conditions: [Datadog.ApplicationSecurityWafCustomRuleCondition],
            enabled: Bool,
            name: String,
            tags: Datadog.ApplicationSecurityWafCustomRuleTags,
            action: Datadog.ApplicationSecurityWafCustomRuleAction? = nil,
            expireAtSeconds: Int64? = nil,
            metadata: Datadog.ApplicationSecurityWafCustomRuleMetadata? = nil,
            output: Datadog.ApplicationSecurityWafCustomRuleOutput? = nil,
            pathGlob: String? = nil,
            policies: [Datadog.ApplicationSecurityWafCustomRulePolicy]? = nil,
            scope: [Datadog.ApplicationSecurityWafCustomRuleScope]? = nil,
            transformers: [Datadog.ApplicationSecurityWafCustomRuleAttributes.Transformers]? = nil
        ) {
            self.blocking = blocking
            self.conditions = conditions
            self.enabled = enabled
            self.name = name
            self.tags = tags
            self.action = action
            self.expireAtSeconds = expireAtSeconds
            self.metadata = metadata
            self.output = output
            self.pathGlob = pathGlob
            self.policies = policies
            self.scope = scope
            self.transformers = transformers
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleAttributes.Transformers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "keys_only": .keysOnly
            case "values_only": .valuesOnly
            case "lowercase": .lowercase
            case "remove_nulls": .removeNulls
            case "compress_whitespace": .compressWhitespace
            case "normalize_path": .normalizePath
            case "normalize_path_win": .normalizePathWin
            case "url_decode": .urlDecode
            case "url_decode_iis": .urlDecodeIis
            case "css_decode": .cssDecode
            case "js_decode": .jsDecode
            case "html_entity_decode": .htmlEntityDecode
            case "base64_decode": .base64Decode
            case "base64url_decode": .base64urlDecode
            case "base64_encode": .base64Encode
            case "shell_unescape": .shellUnescape
            case "url_basename": .urlBasename
            case "url_path": .urlPath
            case "url_querystring": .urlQuerystring
            case "remove_comments": .removeComments
            case "unicode_normalize": .unicodeNormalize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .keysOnly: "keys_only"
        case .valuesOnly: "values_only"
        case .lowercase: "lowercase"
        case .removeNulls: "remove_nulls"
        case .compressWhitespace: "compress_whitespace"
        case .normalizePath: "normalize_path"
        case .normalizePathWin: "normalize_path_win"
        case .urlDecode: "url_decode"
        case .urlDecodeIis: "url_decode_iis"
        case .cssDecode: "css_decode"
        case .jsDecode: "js_decode"
        case .htmlEntityDecode: "html_entity_decode"
        case .base64Decode: "base64_decode"
        case .base64urlDecode: "base64url_decode"
        case .base64Encode: "base64_encode"
        case .shellUnescape: "shell_unescape"
        case .urlBasename: "url_basename"
        case .urlPath: "url_path"
        case .urlQuerystring: "url_querystring"
        case .removeComments: "remove_comments"
        case .unicodeNormalize: "unicode_normalize"
        case .other(let value): value
        }
    }
}

extension Datadog.ApplicationSecurityWafCustomRuleAttributes {
    public enum Transformers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case keysOnly
        case valuesOnly
        case lowercase
        case removeNulls
        case compressWhitespace
        case normalizePath
        case normalizePathWin
        case urlDecode
        case urlDecodeIis
        case cssDecode
        case jsDecode
        case htmlEntityDecode
        case base64Decode
        case base64urlDecode
        case base64Encode
        case shellUnescape
        case urlBasename
        case urlPath
        case urlQuerystring
        case removeComments
        case unicodeNormalize
        case other(String)
    }
}
