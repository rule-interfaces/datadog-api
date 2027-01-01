public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineGrokParser: Hashable, Sendable, JSON.Coded {
        public var grok: Datadog.EventPipelineGrokParserRules
        public var source: String
        public let type: Datadog.EventPipelineGrokParser.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var samples: [String]?

        public init(grok: Datadog.EventPipelineGrokParserRules, source: String, isEnabled: Bool? = nil, name: String? = nil, samples: [String]? = nil) {
            self.grok = grok
            self.source = source
            self.isEnabled = isEnabled
            self.name = name
            self.samples = samples
            self.type = .grokParser
        }

        private init(grok: Datadog.EventPipelineGrokParserRules, source: String, type: Datadog.EventPipelineGrokParser.TypeValue, isEnabled: Bool?, name: String?, samples: [String]?) {
            self.grok = grok
            self.source = source
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.samples = samples
        }
    }
}

extension Datadog.EventPipelineGrokParser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineGrokParser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grokParser = "grok-parser"
    }
}
