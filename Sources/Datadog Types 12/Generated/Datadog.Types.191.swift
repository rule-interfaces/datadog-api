public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTemplatesResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var templates: [Datadog.LLMObsPatternsTemplateItem]

        public init(templates: [Datadog.LLMObsPatternsTemplateItem]) {
            self.templates = templates
        }
    }
}
