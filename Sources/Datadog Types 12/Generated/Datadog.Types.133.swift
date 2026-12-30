public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorUserTemplateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var monitorDefinition: JSON
        public var tags: [String]
        public var title: String
        public var description: String?
        public var templateVariables: [Datadog.MonitorUserTemplateTemplateVariablesItems]?

        public init(monitorDefinition: JSON, tags: [String], title: String, description: String? = nil, templateVariables: [Datadog.MonitorUserTemplateTemplateVariablesItems]? = nil) {
            self.monitorDefinition = monitorDefinition
            self.tags = tags
            self.title = title
            self.description = description
            self.templateVariables = templateVariables
        }
    }
}
