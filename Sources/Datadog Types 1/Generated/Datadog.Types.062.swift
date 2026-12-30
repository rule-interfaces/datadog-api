public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var truncated: Bool?

        public init(truncated: Bool? = nil) {
            self.truncated = truncated
        }
    }
}
