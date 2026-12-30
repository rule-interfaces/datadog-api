public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemCellAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.PostmortemCellDefinition

        public init(definition: Datadog.PostmortemCellDefinition) {
            self.definition = definition
        }
    }
}
