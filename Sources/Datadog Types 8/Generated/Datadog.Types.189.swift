public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct TeamHierarchyMembersNumberPage: Hashable, Sendable, JSON.Coded {
        public var firstNumber: Int64
        public var number: Int64
        public var size: Int64
        public var total: Int64
        public let type: Datadog.TeamHierarchyMembersNumberPage.TypeValue
        public var lastNumber: Int64?
        public var nextNumber: Int64?
        public var prevNumber: Int64?

        public init(firstNumber: Int64, number: Int64, size: Int64, total: Int64, lastNumber: Int64? = nil, nextNumber: Int64? = nil, prevNumber: Int64? = nil) {
            self.firstNumber = firstNumber
            self.number = number
            self.size = size
            self.total = total
            self.lastNumber = lastNumber
            self.nextNumber = nextNumber
            self.prevNumber = prevNumber
            self.type = .numberSize
        }

        private init(firstNumber: Int64, number: Int64, size: Int64, total: Int64, type: Datadog.TeamHierarchyMembersNumberPage.TypeValue, lastNumber: Int64?, nextNumber: Int64?, prevNumber: Int64?) {
            self.firstNumber = firstNumber
            self.number = number
            self.size = size
            self.total = total
            self.type = type
            self.lastNumber = lastNumber
            self.nextNumber = nextNumber
            self.prevNumber = prevNumber
        }
    }
}

extension Datadog.TeamHierarchyMembersNumberPage.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamHierarchyMembersNumberPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberSize = "number_size"
    }
}
