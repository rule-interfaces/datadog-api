public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPoliciesResponseMetaPage: Hashable, Sendable, JSON.Coded {
        public var firstNumber: Int64?
        public var lastNumber: Int64?
        public var nextNumber: Int64?
        public var number: Int64?
        public var prevNumber: Int64?
        public var size: Int64?
        public var total: Int64?
        public var type: String?

        public init(
            firstNumber: Int64? = nil,
            lastNumber: Int64? = nil,
            nextNumber: Int64? = nil,
            number: Int64? = nil,
            prevNumber: Int64? = nil,
            size: Int64? = nil,
            total: Int64? = nil,
            type: String? = nil
        ) {
            self.firstNumber = firstNumber
            self.lastNumber = lastNumber
            self.nextNumber = nextNumber
            self.number = number
            self.prevNumber = prevNumber
            self.size = size
            self.total = total
            self.type = type
        }
    }
}
