public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var search: String
        public var tagsExecution: String

        public init(search: String, tagsExecution: String) {
            self.search = search
            self.tagsExecution = tagsExecution
        }
    }
}
