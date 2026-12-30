public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern: Hashable, Sendable, JSON.Coded {
        public var options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPatternOptions
        public let type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern.TypeValue

        public init(options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPatternOptions) {
            self.options = options
            self.type = .library
        }

        private init(
            options: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPatternOptions,
            type: Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern.TypeValue
        ) {
            self.options = options
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSensitiveDataScannerProcessorLibraryPattern {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case library
    }
}
