public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayProcessorOperationLength: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String
        public let type: Datadog.LogsArrayProcessorOperationLength.TypeValue

        public init(source: String, target: String) {
            self.source = source
            self.target = target
            self.type = .length
        }

        private init(source: String, target: String, type: Datadog.LogsArrayProcessorOperationLength.TypeValue) {
            self.source = source
            self.target = target
            self.type = type
        }
    }
}

extension Datadog.LogsArrayProcessorOperationLength.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayProcessorOperationLength {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case length
    }
}
