public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayProcessorOperationAppend: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        public let type: Datadog.LogsArrayProcessorOperationAppend.TypeValue
        public var preserveSource: Bool?

        public init(source: String, target: String, preserveSource: Bool? = nil) {
            self.source = source
            self.target = target
            self.preserveSource = preserveSource
            self.type = .append
        }

        private init(source: String, target: String, type: Datadog.LogsArrayProcessorOperationAppend.TypeValue, preserveSource: Bool?) {
            self.source = source
            self.target = target
            self.type = type
            self.preserveSource = preserveSource
        }
    }
}

extension Datadog.LogsArrayProcessorOperationAppend.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayProcessorOperationAppend {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case append
    }
}
