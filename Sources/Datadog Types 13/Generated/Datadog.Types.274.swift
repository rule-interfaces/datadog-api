public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookMarkdownCellAttributes: Hashable, Sendable, JSON.Coded {
        public var definition: Datadog.NotebookMarkdownCellDefinition

        public init(definition: Datadog.NotebookMarkdownCellDefinition) {
            self.definition = definition
        }
    }
}
