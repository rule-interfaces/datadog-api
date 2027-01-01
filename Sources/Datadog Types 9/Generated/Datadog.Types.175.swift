public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var archiveId: String
        public var bytesScanned: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var eventsScanned: Int64
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var query: String
        public var status: Datadog.ArchiveSearchResponseAttributes.Status
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var expectedDuration: Int64?
        public var rehydration: Datadog.ArchiveSearchRehydration?
        public var resultsUrl: String?

        public init(
            archiveId: String,
            bytesScanned: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventsScanned: Int64,
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            query: String,
            status: Datadog.ArchiveSearchResponseAttributes.Status,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            expectedDuration: Int64? = nil,
            rehydration: Datadog.ArchiveSearchRehydration? = nil,
            resultsUrl: String? = nil
        ) {
            self.archiveId = archiveId
            self.bytesScanned = bytesScanned
            self.createdAt = createdAt
            self.eventsScanned = eventsScanned
            self.from = from
            self.name = name
            self.query = query
            self.status = status
            self.to = to
            self.completedAt = completedAt
            self.description = description
            self.expectedDuration = expectedDuration
            self.rehydration = rehydration
            self.resultsUrl = resultsUrl
        }
    }
}

extension Datadog.ArchiveSearchResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "QUOTA_REACHED": .quotaReached
            case "EXPIRED": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .quotaReached: "QUOTA_REACHED"
        case .expired: "EXPIRED"
        case .other(let value): value
        }
    }
}

extension Datadog.ArchiveSearchResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case cancelled
        case quotaReached
        case expired
        case other(String)
    }
}
