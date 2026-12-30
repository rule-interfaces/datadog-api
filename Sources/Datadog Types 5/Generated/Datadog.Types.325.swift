public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFileEncoding: Hashable, Sendable, JSON.Coded {
        public var delimiter: String
        public var includesHeaders: Bool
        public let type: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding.TypeValue

        public init(delimiter: String, includesHeaders: Bool) {
            self.delimiter = delimiter
            self.includesHeaders = includesHeaders
            self.type = .csv
        }

        private init(delimiter: String, includesHeaders: Bool, type: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding.TypeValue) {
            self.delimiter = delimiter
            self.includesHeaders = includesHeaders
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileEncoding.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineEnrichmentTableFileEncoding {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case csv
    }
}
