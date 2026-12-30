import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationMetaPage: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.PaginationMetaPage.TypeValue.offsetLimit)
        public let type: Datadog.PaginationMetaPage.TypeValue
        public var firstOffset: Int64?
        public var lastOffset: Int64?
        public var limit: Int64?
        public var nextOffset: Int64?
        public var offset: Int64?
        public var prevOffset: Int64?
        public var total: Int64?

        public init(firstOffset: Int64? = nil, lastOffset: Int64? = nil, limit: Int64? = nil, nextOffset: Int64? = nil, offset: Int64? = nil, prevOffset: Int64? = nil, total: Int64? = nil) {
            self.firstOffset = firstOffset
            self.lastOffset = lastOffset
            self.limit = limit
            self.nextOffset = nextOffset
            self.offset = offset
            self.prevOffset = prevOffset
            self.total = total
            self.type = .offsetLimit
        }

        private init(type: Datadog.PaginationMetaPage.TypeValue, firstOffset: Int64?, lastOffset: Int64?, limit: Int64?, nextOffset: Int64?, offset: Int64?, prevOffset: Int64?, total: Int64?) {
            self.type = type
            self.firstOffset = firstOffset
            self.lastOffset = lastOffset
            self.limit = limit
            self.nextOffset = nextOffset
            self.offset = offset
            self.prevOffset = prevOffset
            self.total = total
        }
    }
}

extension Datadog.PaginationMetaPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PaginationMetaPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offsetLimit = "offset_limit"
    }
}
