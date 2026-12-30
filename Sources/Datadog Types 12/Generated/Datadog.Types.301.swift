import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsContentBlock: Hashable, Sendable, JSON.Coded {
        public var alt: String?
        public var code: String?
        public var content: JSON?
        public var height: Int64?
        @Named("interactionType")
        public var interactionType: Datadog.LLMObsContentBlock.InteractionType?
        public var label: String?
        public var level: Datadog.LLMObsContentBlock.Level?
        @Named("tileDef")
        public var tileDef: JSON?
        @Named("timeFrame")
        public var timeFrame: Datadog.LLMObsContentBlockTimeFrame?
        @Named("traceId")
        public var traceId: String?
        public var type: Datadog.LLMObsContentBlock.TypeValue?
        public var url: String?

        public init(
            alt: String? = nil,
            code: String? = nil,
            content: JSON? = nil,
            height: Int64? = nil,
            interactionType: Datadog.LLMObsContentBlock.InteractionType? = nil,
            label: String? = nil,
            level: Datadog.LLMObsContentBlock.Level? = nil,
            tileDef: JSON? = nil,
            timeFrame: Datadog.LLMObsContentBlockTimeFrame? = nil,
            traceId: String? = nil,
            type: Datadog.LLMObsContentBlock.TypeValue? = nil,
            url: String? = nil
        ) {
            self.alt = alt
            self.code = code
            self.content = content
            self.height = height
            self.interactionType = interactionType
            self.label = label
            self.level = level
            self.tileDef = tileDef
            self.timeFrame = timeFrame
            self.traceId = traceId
            self.type = type
            self.url = url
        }
    }
}

extension Datadog.LLMObsContentBlock.InteractionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trace": .trace
            case "experiment_trace": .experimentTrace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trace: "trace"
        case .experimentTrace: "experiment_trace"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsContentBlock.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sm": .sm
            case "md": .md
            case "lg": .lg
            case "xl": .xl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sm: "sm"
        case .md: "md"
        case .lg: "lg"
        case .xl: "xl"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsContentBlock.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "markdown": .markdown
            case "header": .header
            case "text": .text
            case "json": .json
            case "image": .image
            case "univiz": .univiz
            case "llmobs_trace": .llmobsTrace
            case "frontend": .frontend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .markdown: "markdown"
        case .header: "header"
        case .text: "text"
        case .json: "json"
        case .image: "image"
        case .univiz: "univiz"
        case .llmobsTrace: "llmobs_trace"
        case .frontend: "frontend"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsContentBlock {
    public enum InteractionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trace
        case experimentTrace
        case other(String)
    }
}

extension Datadog.LLMObsContentBlock {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sm
        case md
        case lg
        case xl
        case other(String)
    }
}

extension Datadog.LLMObsContentBlock {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case markdown
        case header
        case text
        case json
        case image
        case univiz
        case llmobsTrace
        case frontend
        case other(String)
    }
}
