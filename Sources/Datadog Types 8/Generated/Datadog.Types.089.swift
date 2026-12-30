public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleExemptionAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdByHandle: String?
        public var estimatedChangeInVolume: Int64?
        public var kind: String?
        public var missingIndexedTags: [String]?
        public var reason: String?
        public var volumeStatus: Datadog.TagIndexingRuleExemptionAttributes.VolumeStatus?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdByHandle: String? = nil,
            estimatedChangeInVolume: Int64? = nil,
            kind: String? = nil,
            missingIndexedTags: [String]? = nil,
            reason: String? = nil,
            volumeStatus: Datadog.TagIndexingRuleExemptionAttributes.VolumeStatus? = nil
        ) {
            self.createdAt = createdAt
            self.createdByHandle = createdByHandle
            self.estimatedChangeInVolume = estimatedChangeInVolume
            self.kind = kind
            self.missingIndexedTags = missingIndexedTags
            self.reason = reason
            self.volumeStatus = volumeStatus
        }
    }
}

extension Datadog.TagIndexingRuleExemptionAttributes.VolumeStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "unindexed_tags": .unindexedTags
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .unindexedTags: "unindexed_tags"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Datadog.TagIndexingRuleExemptionAttributes {
    public enum VolumeStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case unindexedTags
        case unavailable
        case other(String)
    }
}
