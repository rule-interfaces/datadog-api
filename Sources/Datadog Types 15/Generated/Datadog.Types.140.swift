public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Log: Hashable, Sendable, JSON.Coded {
        public var content: Datadog.LogContent?
        public var id: String?

        public init(content: Datadog.LogContent? = nil, id: String? = nil) {
            self.content = content
            self.id = id
        }
    }
}
