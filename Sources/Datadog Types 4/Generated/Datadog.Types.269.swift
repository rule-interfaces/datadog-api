public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayMapArithmeticSubProcessor: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var target: String
        public let type: Datadog.LogsArrayMapArithmeticSubProcessor.TypeValue
        public var isReplaceMissing: Bool?
        public var name: String?

        public init(expression: String, target: String, isReplaceMissing: Bool? = nil, name: String? = nil) {
            self.expression = expression
            self.target = target
            self.isReplaceMissing = isReplaceMissing
            self.name = name
            self.type = .arithmeticProcessor
        }

        private init(expression: String, target: String, type: Datadog.LogsArrayMapArithmeticSubProcessor.TypeValue, isReplaceMissing: Bool?, name: String?) {
            self.expression = expression
            self.target = target
            self.type = type
            self.isReplaceMissing = isReplaceMissing
            self.name = name
        }
    }
}

extension Datadog.LogsArrayMapArithmeticSubProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayMapArithmeticSubProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arithmeticProcessor = "arithmetic-processor"
    }
}
