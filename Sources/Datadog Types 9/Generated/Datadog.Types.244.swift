public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleTagTransforms: Hashable, Sendable, JSON.Coded {
        public var tagKeyRename: [String: String]?
        public var tagValueTransforms: [String: Datadog.ArbitraryRuleTagValueTransform]?

        public init(tagKeyRename: [String: String]? = nil, tagValueTransforms: [String: Datadog.ArbitraryRuleTagValueTransform]? = nil) {
            self.tagKeyRename = tagKeyRename
            self.tagValueTransforms = tagValueTransforms
        }
    }
}
