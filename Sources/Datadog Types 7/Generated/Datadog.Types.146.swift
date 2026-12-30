public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SignalGroupingStrategyListPage: Hashable, Sendable, JSON.Coded {
        public var firstNumber: Int64
        public var lastNumber: Int64
        public var number: Int64
        public var size: Int64
        public var total: Int64
        public let type: Datadog.SignalGroupingStrategyListPage.TypeValue
        public var nextNumber: Int64?
        public var prevNumber: Int64?

        public init(firstNumber: Int64, lastNumber: Int64, number: Int64, size: Int64, total: Int64, nextNumber: Int64? = nil, prevNumber: Int64? = nil) {
            self.firstNumber = firstNumber
            self.lastNumber = lastNumber
            self.number = number
            self.size = size
            self.total = total
            self.nextNumber = nextNumber
            self.prevNumber = prevNumber
            self.type = .numberSize
        }

        private init(firstNumber: Int64, lastNumber: Int64, number: Int64, size: Int64, total: Int64, type: Datadog.SignalGroupingStrategyListPage.TypeValue, nextNumber: Int64?, prevNumber: Int64?) {
            self.firstNumber = firstNumber
            self.lastNumber = lastNumber
            self.number = number
            self.size = size
            self.total = total
            self.type = type
            self.nextNumber = nextNumber
            self.prevNumber = prevNumber
        }
    }
}

extension Datadog.SignalGroupingStrategyListPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SignalGroupingStrategyListPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberSize = "number_size"
    }
}
