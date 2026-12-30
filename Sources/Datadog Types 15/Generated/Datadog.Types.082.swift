public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationError: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.ValidationErrorMeta
        public var title: String

        public init(meta: Datadog.ValidationErrorMeta, title: String) {
            self.meta = meta
            self.title = title
        }
    }
}
