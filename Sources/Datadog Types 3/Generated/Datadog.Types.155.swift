public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineLookupProcessor: Hashable, Sendable, JSON.Coded {
        public var lookupTable: [String]
        public var source: String
        public var target: String
        public let type: Datadog.EventPipelineLookupProcessor.TypeValue
        public var defaultLookup: String?
        public var isEnabled: Bool?
        public var name: String?

        public init(lookupTable: [String], source: String, target: String, defaultLookup: String? = nil, isEnabled: Bool? = nil, name: String? = nil) {
            self.lookupTable = lookupTable
            self.source = source
            self.target = target
            self.defaultLookup = defaultLookup
            self.isEnabled = isEnabled
            self.name = name
            self.type = .lookupProcessor
        }

        private init(lookupTable: [String], source: String, target: String, type: Datadog.EventPipelineLookupProcessor.TypeValue, defaultLookup: String?, isEnabled: Bool?, name: String?) {
            self.lookupTable = lookupTable
            self.source = source
            self.target = target
            self.type = type
            self.defaultLookup = defaultLookup
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.EventPipelineLookupProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineLookupProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lookupProcessor = "lookup-processor"
    }
}
