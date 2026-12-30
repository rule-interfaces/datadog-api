public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var tags: [String: String]?

        public init(count: Int64? = nil, tags: [String: String]? = nil) {
            self.count = count
            self.tags = tags
        }
    }
}
