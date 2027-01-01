public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceItem: Hashable, Sendable, JSON.Coded {
        public var checksum: String
        public var confidence: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var explanation: String
        public var id: String
        public var ownerType: Datadog.OwnershipInferenceItem.OwnerType
        public var sources: [JSON]
        public var status: Datadog.OwnershipInferenceItem.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var evidenceVersions: [JSON]?
        public var primaryContactRef: String?

        public init(
            checksum: String,
            confidence: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            explanation: String,
            id: String,
            ownerType: Datadog.OwnershipInferenceItem.OwnerType,
            sources: [JSON],
            status: Datadog.OwnershipInferenceItem.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            evidenceVersions: [JSON]? = nil,
            primaryContactRef: String? = nil
        ) {
            self.checksum = checksum
            self.confidence = confidence
            self.createdAt = createdAt
            self.explanation = explanation
            self.id = id
            self.ownerType = ownerType
            self.sources = sources
            self.status = status
            self.updatedAt = updatedAt
            self.evidenceVersions = evidenceVersions
            self.primaryContactRef = primaryContactRef
        }
    }
}

extension Datadog.OwnershipInferenceItem.OwnerType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "team": .team
            case "service": .service
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .team: "team"
        case .service: "service"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.OwnershipInferenceItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "suggested": .suggested
            case "persisted": .persisted
            case "overridden": .overridden
            case "failed": .failed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suggested: "suggested"
        case .persisted: "persisted"
        case .overridden: "overridden"
        case .failed: "failed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.OwnershipInferenceItem {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case service
        case unknown
        case other(String)
    }
}

extension Datadog.OwnershipInferenceItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggested
        case persisted
        case overridden
        case failed
        case unknown
        case other(String)
    }
}
