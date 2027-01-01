public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipHistoryItem: Hashable, Sendable, JSON.Coded {
        public var checksum: String
        public var confidence: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var explanation: String
        public var id: Int64
        public var ownerType: Datadog.OwnershipHistoryItem.OwnerType
        public var resourceId: String
        public var sources: [JSON]
        public var status: Datadog.OwnershipHistoryItem.Status
        public var evidenceVersions: [JSON]?
        public var failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var failureReason: String?
        public var primaryContactRef: String?
        public var retrySchedule: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            checksum: String,
            confidence: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            explanation: String,
            id: Int64,
            ownerType: Datadog.OwnershipHistoryItem.OwnerType,
            resourceId: String,
            sources: [JSON],
            status: Datadog.OwnershipHistoryItem.Status,
            evidenceVersions: [JSON]? = nil,
            failedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            failureReason: String? = nil,
            primaryContactRef: String? = nil,
            retrySchedule: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.checksum = checksum
            self.confidence = confidence
            self.createdAt = createdAt
            self.explanation = explanation
            self.id = id
            self.ownerType = ownerType
            self.resourceId = resourceId
            self.sources = sources
            self.status = status
            self.evidenceVersions = evidenceVersions
            self.failedAt = failedAt
            self.failureReason = failureReason
            self.primaryContactRef = primaryContactRef
            self.retrySchedule = retrySchedule
        }
    }
}

extension Datadog.OwnershipHistoryItem.OwnerType {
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

extension Datadog.OwnershipHistoryItem.Status {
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

extension Datadog.OwnershipHistoryItem {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case service
        case unknown
        case other(String)
    }
}

extension Datadog.OwnershipHistoryItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggested
        case persisted
        case overridden
        case failed
        case unknown
        case other(String)
    }
}
