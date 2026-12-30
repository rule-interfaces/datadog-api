public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineParseXMLProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var field: String
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineParseXMLProcessor.TypeValue
        public var alwaysUseTextKey: Bool?
        public var attrPrefix: String?
        public var displayName: String?
        public var includeAttr: Bool?
        public var parseBool: Bool?
        public var parseNull: Bool?
        public var parseNumber: Bool?
        public var textKey: String?

        public init(
            enabled: Bool,
            field: String,
            id: String,
            include: String,
            alwaysUseTextKey: Bool? = nil,
            attrPrefix: String? = nil,
            displayName: String? = nil,
            includeAttr: Bool? = nil,
            parseBool: Bool? = nil,
            parseNull: Bool? = nil,
            parseNumber: Bool? = nil,
            textKey: String? = nil
        ) {
            self.enabled = enabled
            self.field = field
            self.id = id
            self.include = include
            self.alwaysUseTextKey = alwaysUseTextKey
            self.attrPrefix = attrPrefix
            self.displayName = displayName
            self.includeAttr = includeAttr
            self.parseBool = parseBool
            self.parseNull = parseNull
            self.parseNumber = parseNumber
            self.textKey = textKey
            self.type = .parseXml
        }

        private init(
            enabled: Bool,
            field: String,
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineParseXMLProcessor.TypeValue,
            alwaysUseTextKey: Bool?,
            attrPrefix: String?,
            displayName: String?,
            includeAttr: Bool?,
            parseBool: Bool?,
            parseNull: Bool?,
            parseNumber: Bool?,
            textKey: String?
        ) {
            self.enabled = enabled
            self.field = field
            self.id = id
            self.include = include
            self.type = type
            self.alwaysUseTextKey = alwaysUseTextKey
            self.attrPrefix = attrPrefix
            self.displayName = displayName
            self.includeAttr = includeAttr
            self.parseBool = parseBool
            self.parseNull = parseNull
            self.parseNumber = parseNumber
            self.textKey = textKey
        }
    }
}

extension Datadog.ObservabilityPipelineParseXMLProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineParseXMLProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parseXml = "parse_xml"
    }
}
