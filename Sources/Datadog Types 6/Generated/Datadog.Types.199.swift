public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingRuleAddTagsTransformation: Hashable, Sendable, JSON.Coded {
        public var tags: [String]
        public let type: Datadog.RoutingRuleAddTagsTransformation.TypeValue

        public init(tags: [String]) {
            self.tags = tags
            self.type = .addTags
        }

        private init(tags: [String], type: Datadog.RoutingRuleAddTagsTransformation.TypeValue) {
            self.tags = tags
            self.type = type
        }
    }
}

extension Datadog.RoutingRuleAddTagsTransformation.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RoutingRuleAddTagsTransformation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addTags = "add_tags"
    }
}
