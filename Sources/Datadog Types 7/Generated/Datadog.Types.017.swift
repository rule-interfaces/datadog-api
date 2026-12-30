public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectableTemplateVariableItems: Hashable, Sendable, JSON.Coded {
        public var defaultValue: String?
        public var name: String?
        public var prefix: String?
        public var type: String?
        public var visibleTags: [String]?

        public init(defaultValue: String? = nil, name: String? = nil, prefix: String? = nil, type: String? = nil, visibleTags: [String]? = nil) {
            self.defaultValue = defaultValue
            self.name = name
            self.prefix = prefix
            self.type = type
            self.visibleTags = visibleTags
        }
    }
}
