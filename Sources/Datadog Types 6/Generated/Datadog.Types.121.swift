public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessSummariesMetaPage: Hashable, Sendable, JSON.Coded {
        public var after: String?
        public var size: Int32?

        public init(after: String? = nil, size: Int32? = nil) {
            self.after = after
            self.size = size
        }
    }
}
