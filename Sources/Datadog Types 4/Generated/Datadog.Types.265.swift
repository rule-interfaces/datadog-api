public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayProcessorOperationSelect: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var source: String
        public var target: String
        public let type: Datadog.LogsArrayProcessorOperationSelect.TypeValue
        public var valueToExtract: String

        public init(filter: String, source: String, target: String, valueToExtract: String) {
            self.filter = filter
            self.source = source
            self.target = target
            self.valueToExtract = valueToExtract
            self.type = .select
        }

        private init(filter: String, source: String, target: String, type: Datadog.LogsArrayProcessorOperationSelect.TypeValue, valueToExtract: String) {
            self.filter = filter
            self.source = source
            self.target = target
            self.type = type
            self.valueToExtract = valueToExtract
        }
    }
}

extension Datadog.LogsArrayProcessorOperationSelect.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayProcessorOperationSelect {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case select
    }
}
