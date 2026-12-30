public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackTemplateVariables: Hashable, Sendable, JSON.Coded {
        public var controlledByPowerpack: [Datadog.PowerpackTemplateVariableContents]?
        public var controlledExternally: [Datadog.PowerpackTemplateVariableContents]?

        public init(controlledByPowerpack: [Datadog.PowerpackTemplateVariableContents]? = nil, controlledExternally: [Datadog.PowerpackTemplateVariableContents]? = nil) {
            self.controlledByPowerpack = controlledByPowerpack
            self.controlledExternally = controlledExternally
        }
    }
}
