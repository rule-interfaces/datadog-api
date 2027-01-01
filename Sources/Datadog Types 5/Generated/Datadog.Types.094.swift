public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateTemplateVariablesItems: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var availableValues: [String]?
        public var defaults: [String]?
        public var tagKey: String?

        public init(name: String, availableValues: [String]? = nil, defaults: [String]? = nil, tagKey: String? = nil) {
            self.name = name
            self.availableValues = availableValues
            self.defaults = defaults
            self.tagKey = tagKey
        }
    }
}
