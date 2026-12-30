public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardSelectableTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var allowAnyValue: Bool
        public var defaultValues: [String]
        public var name: String
        public var prefix: String
        public var type: String
        public var visibleTags: [String]

        public init(allowAnyValue: Bool, defaultValues: [String], name: String, prefix: String, type: String, visibleTags: [String]) {
            self.allowAnyValue = allowAnyValue
            self.defaultValues = defaultValues
            self.name = name
            self.prefix = prefix
            self.type = type
            self.visibleTags = visibleTags
        }
    }
}
