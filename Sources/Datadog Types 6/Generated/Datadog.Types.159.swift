public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCancelResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var cancelledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var cancelledBy: String
        public var discoveryStatus: Datadog.RUMRecoveryCancelResponseAttributes.DiscoveryStatus

        public init(cancelledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, cancelledBy: String, discoveryStatus: Datadog.RUMRecoveryCancelResponseAttributes.DiscoveryStatus) {
            self.cancelledAt = cancelledAt
            self.cancelledBy = cancelledBy
            self.discoveryStatus = discoveryStatus
        }
    }
}

extension Datadog.RUMRecoveryCancelResponseAttributes.DiscoveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "PENDING": .pending
            case "SLICING": .slicing
            case "DISCOVERED": .discovered
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .pending: "PENDING"
        case .slicing: "SLICING"
        case .discovered: "DISCOVERED"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRecoveryCancelResponseAttributes {
    public enum DiscoveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case pending
        case slicing
        case discovered
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
