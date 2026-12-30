public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetVersion: Hashable, Sendable, JSON.Coded {
        public var first: String?
        public var last: String?

        public init(first: String? = nil, last: String? = nil) {
            self.first = first
            self.last = last
        }
    }
}
