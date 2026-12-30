public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabPageMetaPage: Hashable, Sendable, JSON.Coded {
        public var number: Int64
        public var size: Int64
        public var total: Int64
        public var firstNumber: Int64?
        public var lastNumber: Int64?
        public var nextNumber: Int64?
        public var prevNumber: Int64?
        public var type: String?

        public init(number: Int64, size: Int64, total: Int64, firstNumber: Int64? = nil, lastNumber: Int64? = nil, nextNumber: Int64? = nil, prevNumber: Int64? = nil, type: String? = nil) {
            self.number = number
            self.size = size
            self.total = total
            self.firstNumber = firstNumber
            self.lastNumber = lastNumber
            self.nextNumber = nextNumber
            self.prevNumber = prevNumber
            self.type = type
        }
    }
}
