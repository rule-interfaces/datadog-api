public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesListResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var cursor: String?
        public var nextCursor: String?
        public var size: Int64?

        public init(cursor: String? = nil, nextCursor: String? = nil, size: Int64? = nil) {
            self.cursor = cursor
            self.nextCursor = nextCursor
            self.size = size
        }
    }
}
