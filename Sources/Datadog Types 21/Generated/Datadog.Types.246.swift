public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookTemplateVariable: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var availableValues: [String]?
        public var availableValuesQuery: Datadog.NotebookTemplateVariableAvailableValuesQuery?
        public var dataSourceMappings: [String: String]?
        public var `default`: String?
        public var defaults: [String]?
        public var placement: String?
        public var prefix: String?
        public var type: String?

        public init(
            name: String,
            availableValues: [String]? = nil,
            availableValuesQuery: Datadog.NotebookTemplateVariableAvailableValuesQuery? = nil,
            dataSourceMappings: [String: String]? = nil,
            default: String? = nil,
            defaults: [String]? = nil,
            placement: String? = nil,
            prefix: String? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.availableValues = availableValues
            self.availableValuesQuery = availableValuesQuery
            self.dataSourceMappings = dataSourceMappings
            self.`default` = `default`
            self.defaults = defaults
            self.placement = placement
            self.prefix = prefix
            self.type = type
        }
    }
}
