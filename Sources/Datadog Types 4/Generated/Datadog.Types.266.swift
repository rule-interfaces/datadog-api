public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayProcessorOperationExtractKeyValue: Hashable, Sendable, JSON.Coded {
        public var keyToExtract: String
        public var source: String
        public let type: Datadog.LogsArrayProcessorOperationExtractKeyValue.TypeValue
        public var valueToExtract: String
        public var overrideOnConflict: Bool?
        public var target: String?

        public init(keyToExtract: String, source: String, valueToExtract: String, overrideOnConflict: Bool? = nil, target: String? = nil) {
            self.keyToExtract = keyToExtract
            self.source = source
            self.valueToExtract = valueToExtract
            self.overrideOnConflict = overrideOnConflict
            self.target = target
            self.type = .keyValue
        }

        private init(keyToExtract: String, source: String, type: Datadog.LogsArrayProcessorOperationExtractKeyValue.TypeValue, valueToExtract: String, overrideOnConflict: Bool?, target: String?) {
            self.keyToExtract = keyToExtract
            self.source = source
            self.type = type
            self.valueToExtract = valueToExtract
            self.overrideOnConflict = overrideOnConflict
            self.target = target
        }
    }
}

extension Datadog.LogsArrayProcessorOperationExtractKeyValue.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayProcessorOperationExtractKeyValue {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keyValue = "key-value"
    }
}
