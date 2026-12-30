import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormUiDefinition: Hashable, Sendable, JSON.Coded {
        @Named("ui:order")
        public var uiOrder: [String]?
        @Named("ui:theme")
        public var uiTheme: Datadog.FormUiDefinitionUiTheme?
        @Rest
        public var additional: [String: JSON]

        public init(uiOrder: [String]? = nil, uiTheme: Datadog.FormUiDefinitionUiTheme? = nil, additional: [String: JSON] = [:]) {
            self.uiOrder = uiOrder
            self.uiTheme = uiTheme
            self.additional = additional
        }
    }
}
