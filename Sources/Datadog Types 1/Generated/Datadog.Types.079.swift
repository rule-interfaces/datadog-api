public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var createdBy: String?
        public var key: String?
        public var name: String?

        public init(created: String? = nil, createdBy: String? = nil, key: String? = nil, name: String? = nil) {
            self.created = created
            self.createdBy = createdBy
            self.key = key
            self.name = name
        }
    }
}
