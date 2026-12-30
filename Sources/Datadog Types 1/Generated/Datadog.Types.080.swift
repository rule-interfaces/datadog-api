public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKey: Hashable, Sendable, JSON.Coded {
        public var hash: String?
        public var name: String?
        public var owner: String?

        public init(hash: String? = nil, name: String? = nil, owner: String? = nil) {
            self.hash = hash
            self.name = name
            self.owner = owner
        }
    }
}
