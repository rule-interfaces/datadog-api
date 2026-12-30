public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelMetadataSource: Hashable, Sendable, JSON.Coded {
        public var matchedBy: Datadog.AiGatewayModelMetadataSource.MatchedBy
        public var modelId: String
        public var name: String
        public var provider: String
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revision: String?

        public init(
            matchedBy: Datadog.AiGatewayModelMetadataSource.MatchedBy,
            modelId: String,
            name: String,
            provider: String,
            observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revision: String? = nil
        ) {
            self.matchedBy = matchedBy
            self.modelId = modelId
            self.name = name
            self.provider = provider
            self.observedAt = observedAt
            self.revision = revision
        }
    }
}

extension Datadog.AiGatewayModelMetadataSource.MatchedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "override": .override
            case "wire_id": .wireId
            case "canonical_id": .canonicalId
            case "wire_id_date_suffix": .wireIdDateSuffix
            case "canonical_model": .canonicalModel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .override: "override"
        case .wireId: "wire_id"
        case .canonicalId: "canonical_id"
        case .wireIdDateSuffix: "wire_id_date_suffix"
        case .canonicalModel: "canonical_model"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelMetadataSource {
    public enum MatchedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case override
        case wireId
        case canonicalId
        case wireIdDateSuffix
        case canonicalModel
        case other(String)
    }
}
