public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyService: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var tags: [String]?

        public init(id: String, tags: [String]? = nil) {
            self.id = id
            self.tags = tags
        }
    }
}
