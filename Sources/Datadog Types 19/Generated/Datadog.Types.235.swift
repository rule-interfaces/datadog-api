public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretRuleDataAttributes: Hashable, Sendable, JSON.Coded {
        public var defaultIncludedKeywords: [String]?
        public var description: String?
        public var license: String?
        public var matchValidation: Datadog.SecretRuleDataAttributesMatchValidation?
        public var name: String?
        public var pattern: String?
        public var priority: String?
        public var sdsId: String?
        public var validators: [String]?

        public init(
            defaultIncludedKeywords: [String]? = nil,
            description: String? = nil,
            license: String? = nil,
            matchValidation: Datadog.SecretRuleDataAttributesMatchValidation? = nil,
            name: String? = nil,
            pattern: String? = nil,
            priority: String? = nil,
            sdsId: String? = nil,
            validators: [String]? = nil
        ) {
            self.defaultIncludedKeywords = defaultIncludedKeywords
            self.description = description
            self.license = license
            self.matchValidation = matchValidation
            self.name = name
            self.pattern = pattern
            self.priority = priority
            self.sdsId = sdsId
            self.validators = validators
        }
    }
}
