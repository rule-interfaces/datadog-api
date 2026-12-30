public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var rules: [Datadog.ObservabilityPipelineSensitiveDataScannerProcessorRule]
        public let type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, rules: [Datadog.ObservabilityPipelineSensitiveDataScannerProcessorRule], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.rules = rules
            self.displayName = displayName
            self.type = .sensitiveDataScanner
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            rules: [Datadog.ObservabilityPipelineSensitiveDataScannerProcessorRule],
            type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessor.TypeValue,
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.rules = rules
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScanner = "sensitive_data_scanner"
    }
}
