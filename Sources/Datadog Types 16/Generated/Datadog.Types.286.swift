public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelMetadata: Hashable, Sendable, JSON.Coded {
        public var capabilities: Datadog.AiGatewayModelCapabilities
        public var limits: Datadog.AiGatewayModelLimits
        public var modalities: Datadog.AiGatewayModelModalities
        public var source: Datadog.AiGatewayModelMetadataSource
        public var status: Datadog.AiGatewayModelMetadata.Status
        public var description: String?
        public var displayName: String?
        public var family: String?
        public var kind: Datadog.AiGatewayModelMetadata.Kind?
        public var knowledgeCutoff: String?
        public var lastUpdated: String?
        public var lifecycle: Datadog.AiGatewayModelMetadata.Lifecycle?
        public var openWeights: Bool?
        public var reasoning: Datadog.AiGatewayModelReasoning?
        public var referencePricing: [Datadog.AiGatewayModelReferencePrice]?
        public var releaseDate: String?
        public var retirementDate: String?

        public init(
            capabilities: Datadog.AiGatewayModelCapabilities,
            limits: Datadog.AiGatewayModelLimits,
            modalities: Datadog.AiGatewayModelModalities,
            source: Datadog.AiGatewayModelMetadataSource,
            status: Datadog.AiGatewayModelMetadata.Status,
            description: String? = nil,
            displayName: String? = nil,
            family: String? = nil,
            kind: Datadog.AiGatewayModelMetadata.Kind? = nil,
            knowledgeCutoff: String? = nil,
            lastUpdated: String? = nil,
            lifecycle: Datadog.AiGatewayModelMetadata.Lifecycle? = nil,
            openWeights: Bool? = nil,
            reasoning: Datadog.AiGatewayModelReasoning? = nil,
            referencePricing: [Datadog.AiGatewayModelReferencePrice]? = nil,
            releaseDate: String? = nil,
            retirementDate: String? = nil
        ) {
            self.capabilities = capabilities
            self.limits = limits
            self.modalities = modalities
            self.source = source
            self.status = status
            self.description = description
            self.displayName = displayName
            self.family = family
            self.kind = kind
            self.knowledgeCutoff = knowledgeCutoff
            self.lastUpdated = lastUpdated
            self.lifecycle = lifecycle
            self.openWeights = openWeights
            self.reasoning = reasoning
            self.referencePricing = referencePricing
            self.releaseDate = releaseDate
            self.retirementDate = retirementDate
        }
    }
}

extension Datadog.AiGatewayModelMetadata.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "language": .language
            case "embedding": .embedding
            case "image": .image
            case "audio": .audio
            case "decision": .decision
            case "reranking": .reranking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .language: "language"
        case .embedding: "embedding"
        case .image: "image"
        case .audio: "audio"
        case .decision: "decision"
        case .reranking: "reranking"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelMetadata.Lifecycle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "alpha": .alpha
            case "beta": .beta
            case "deprecated": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .alpha: "alpha"
        case .beta: "beta"
        case .deprecated: "deprecated"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelMetadata.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "partial": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .partial: "partial"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelMetadata {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case language
        case embedding
        case image
        case audio
        case decision
        case reranking
        case other(String)
    }
}

extension Datadog.AiGatewayModelMetadata {
    public enum Lifecycle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case alpha
        case beta
        case deprecated
        case other(String)
    }
}

extension Datadog.AiGatewayModelMetadata {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case partial
        case other(String)
    }
}
