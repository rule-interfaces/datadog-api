import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPipelinesResponseMeta: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64?

        public init(totalCount: Int64? = nil) {
            self.totalCount = totalCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRowsResponseLinks: Hashable, Sendable, JSON.Coded {
        public var first: String
        public var `self`: String
        public var next: String?

        public init(first: String, self _self: String, next: String? = nil) {
            self.first = first
            self.`self` = _self
            self.next = next
        }
    }
}
