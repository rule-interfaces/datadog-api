public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineArithmeticProcessor: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var target: String
        public let type: Datadog.EventPipelineArithmeticProcessor.TypeValue
        public var isEnabled: Bool?
        public var isReplaceMissing: Bool?
        public var name: String?

        public init(expression: String, target: String, isEnabled: Bool? = nil, isReplaceMissing: Bool? = nil, name: String? = nil) {
            self.expression = expression
            self.target = target
            self.isEnabled = isEnabled
            self.isReplaceMissing = isReplaceMissing
            self.name = name
            self.type = .arithmeticProcessor
        }

        private init(expression: String, target: String, type: Datadog.EventPipelineArithmeticProcessor.TypeValue, isEnabled: Bool?, isReplaceMissing: Bool?, name: String?) {
            self.expression = expression
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.isReplaceMissing = isReplaceMissing
            self.name = name
        }
    }
}

extension Datadog.EventPipelineArithmeticProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineArithmeticProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arithmeticProcessor = "arithmetic-processor"
    }
}
