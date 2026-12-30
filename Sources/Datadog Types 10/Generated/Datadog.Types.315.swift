import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentProperties: Hashable, Sendable, JSON.Coded {
        public var children: [Datadog.Component]?
        @Named("isVisible")
        public var isVisible: Datadog.ComponentPropertiesIsVisible?
        @Rest
        public var additional: [String: JSON]

        public init(children: [Datadog.Component]? = nil, isVisible: Datadog.ComponentPropertiesIsVisible? = nil, additional: [String: JSON] = [:]) {
            self.children = children
            self.isVisible = isVisible
            self.additional = additional
        }
    }
}
