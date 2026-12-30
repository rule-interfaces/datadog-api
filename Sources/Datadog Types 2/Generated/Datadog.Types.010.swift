public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var availableValues: [String]?
        public var `default`: String?
        public var defaults: [String]?
        public var prefix: String?
        public var type: String?

        public init(name: String, availableValues: [String]? = nil, default: String? = nil, defaults: [String]? = nil, prefix: String? = nil, type: String? = nil) {
            self.name = name
            self.availableValues = availableValues
            self.`default` = `default`
            self.defaults = defaults
            self.prefix = prefix
            self.type = type
        }
    }
}
