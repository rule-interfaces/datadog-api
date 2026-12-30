public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var name: String?
        public var tags: [String: String]?

        public init(count: Int64? = nil, name: String? = nil, tags: [String: String]? = nil) {
            self.count = count
            self.name = name
            self.tags = tags
        }
    }
}
