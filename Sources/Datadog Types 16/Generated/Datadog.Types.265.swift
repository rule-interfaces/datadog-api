import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentGridProperties: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColor")
        public var backgroundColor: String?
        public var children: [Datadog.Component]?
        @Named("isVisible")
        public var isVisible: Datadog.ComponentGridPropertiesIsVisible?

        public init(backgroundColor: String? = nil, children: [Datadog.Component]? = nil, isVisible: Datadog.ComponentGridPropertiesIsVisible? = nil) {
            self.backgroundColor = backgroundColor
            self.children = children
            self.isVisible = isVisible
        }
    }
}
