public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayProcessor: Hashable, Sendable, JSON.Coded {
        public var operation: Datadog.LogsArrayProcessorOperation
        public let type: Datadog.LogsArrayProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(operation: Datadog.LogsArrayProcessorOperation, isEnabled: Bool? = nil, name: String? = nil) {
            self.operation = operation
            self.isEnabled = isEnabled
            self.name = name
            self.type = .arrayProcessor
        }

        private init(operation: Datadog.LogsArrayProcessorOperation, type: Datadog.LogsArrayProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.operation = operation
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.LogsArrayProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arrayProcessor = "array-processor"
    }
}
