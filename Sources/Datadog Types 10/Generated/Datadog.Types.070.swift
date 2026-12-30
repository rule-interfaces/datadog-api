public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardTemplateVariablePreset: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var templateVariables: [Datadog.DashboardTemplateVariablePresetValue]?

        public init(name: String? = nil, templateVariables: [Datadog.DashboardTemplateVariablePresetValue]? = nil) {
            self.name = name
            self.templateVariables = templateVariables
        }
    }
}
