public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedSelectableTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var defaultValues: [String]?
        public var name: String?
        public var prefix: String?
        public var visibleTags: [String]?

        public init(defaultValues: [String]? = nil, name: String? = nil, prefix: String? = nil, visibleTags: [String]? = nil) {
            self.defaultValues = defaultValues
            self.name = name
            self.prefix = prefix
            self.visibleTags = visibleTags
        }
    }
}
