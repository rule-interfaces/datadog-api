public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsHierarchyLinksResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var firstNumber: Int64?
        public var firstOffset: Int64?
        public var lastNumber: Int64?
        public var lastOffset: Int64?
        public var limit: Int64?
        public var nextNumber: Int64?
        public var nextOffset: Int64?
        public var number: Int64?
        public var offset: Int64?
        public var prevNumber: Int64?
        public var prevOffset: Int64?
        public var size: Int64?
        public var total: Int64?
        public var type: String?

        public init(
            firstNumber: Int64? = nil,
            firstOffset: Int64? = nil,
            lastNumber: Int64? = nil,
            lastOffset: Int64? = nil,
            limit: Int64? = nil,
            nextNumber: Int64? = nil,
            nextOffset: Int64? = nil,
            number: Int64? = nil,
            offset: Int64? = nil,
            prevNumber: Int64? = nil,
            prevOffset: Int64? = nil,
            size: Int64? = nil,
            total: Int64? = nil,
            type: String? = nil
        ) {
            self.firstNumber = firstNumber
            self.firstOffset = firstOffset
            self.lastNumber = lastNumber
            self.lastOffset = lastOffset
            self.limit = limit
            self.nextNumber = nextNumber
            self.nextOffset = nextOffset
            self.number = number
            self.offset = offset
            self.prevNumber = prevNumber
            self.prevOffset = prevOffset
            self.size = size
            self.total = total
            self.type = type
        }
    }
}
