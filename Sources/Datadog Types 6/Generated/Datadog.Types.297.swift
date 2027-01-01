public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleIndexTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var availableValues: [String]?
        public var defaults: [String]?
        public var name: String?
        public var prefix: String?

        public init(availableValues: [String]? = nil, defaults: [String]? = nil, name: String? = nil, prefix: String? = nil) {
            self.availableValues = availableValues
            self.defaults = defaults
            self.name = name
            self.prefix = prefix
        }
    }
}
