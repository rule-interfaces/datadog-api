public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetEvent: Hashable, Sendable, JSON.Coded {
        public var q: String
        public var tagsExecution: String?

        public init(q: String, tagsExecution: String? = nil) {
            self.q = q
            self.tagsExecution = tagsExecution
        }
    }
}
