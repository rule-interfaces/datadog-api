public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineReferenceTableLookupProcessor: Hashable, Sendable, JSON.Coded {
        public var lookupEnrichmentTable: String
        public var source: String
        public var target: String
        public let type: Datadog.EventPipelineReferenceTableLookupProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(lookupEnrichmentTable: String, source: String, target: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.lookupEnrichmentTable = lookupEnrichmentTable
            self.source = source
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.type = .lookupProcessor
        }

        private init(lookupEnrichmentTable: String, source: String, target: String, type: Datadog.EventPipelineReferenceTableLookupProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.lookupEnrichmentTable = lookupEnrichmentTable
            self.source = source
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.EventPipelineReferenceTableLookupProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineReferenceTableLookupProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lookupProcessor = "lookup-processor"
    }
}
