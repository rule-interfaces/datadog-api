public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleTagValueTransform: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.ArbitraryRuleTagValueTransform.TypeValue
        public var `default`: String?
        public var map: [String: String]?
        public var pattern: String?
        public var replacement: String?
        public var target: String?

        public init(
            type: Datadog.ArbitraryRuleTagValueTransform.TypeValue,
            default: String? = nil,
            map: [String: String]? = nil,
            pattern: String? = nil,
            replacement: String? = nil,
            target: String? = nil
        ) {
            self.type = type
            self.`default` = `default`
            self.map = map
            self.pattern = pattern
            self.replacement = replacement
            self.target = target
        }
    }
}

extension Datadog.ArbitraryRuleTagValueTransform.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string_replace": .stringReplace
            case "regex_extract": .regexExtract
            case "regex_replace": .regexReplace
            case "lookup_map": .lookupMap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stringReplace: "string_replace"
        case .regexExtract: "regex_extract"
        case .regexReplace: "regex_replace"
        case .lookupMap: "lookup_map"
        case .other(let value): value
        }
    }
}

extension Datadog.ArbitraryRuleTagValueTransform {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stringReplace
        case regexExtract
        case regexReplace
        case lookupMap
        case other(String)
    }
}
