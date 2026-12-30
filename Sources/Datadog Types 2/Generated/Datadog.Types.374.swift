public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3APISpecInterfaceDefinition: Hashable, Sendable, JSON.Coded {
        public var definition: JSON

        public init(definition: JSON) {
            self.definition = definition
        }
    }
}
