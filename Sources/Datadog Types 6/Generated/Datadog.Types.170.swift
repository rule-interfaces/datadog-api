public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipFeedbackResultAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.OwnershipFeedbackResultAttributes.Action
        public var checksum: String
        public var newStatus: Datadog.OwnershipFeedbackResultAttributes.NewStatus
        public var ownerType: Datadog.OwnershipFeedbackResultAttributes.OwnerType
        public var previousStatus: Datadog.OwnershipFeedbackResultAttributes.PreviousStatus
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var primaryContactRef: String?

        public init(
            action: Datadog.OwnershipFeedbackResultAttributes.Action,
            checksum: String,
            newStatus: Datadog.OwnershipFeedbackResultAttributes.NewStatus,
            ownerType: Datadog.OwnershipFeedbackResultAttributes.OwnerType,
            previousStatus: Datadog.OwnershipFeedbackResultAttributes.PreviousStatus,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            primaryContactRef: String? = nil
        ) {
            self.action = action
            self.checksum = checksum
            self.newStatus = newStatus
            self.ownerType = ownerType
            self.previousStatus = previousStatus
            self.updatedAt = updatedAt
            self.primaryContactRef = primaryContactRef
        }
    }
}

extension Datadog.OwnershipFeedbackResultAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirm": .confirm
            case "reject": .reject
            case "correct": .correct
            case "persist": .persist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirm: "confirm"
        case .reject: "reject"
        case .correct: "correct"
        case .persist: "persist"
        case .other(let value): value
        }
    }
}

extension Datadog.OwnershipFeedbackResultAttributes.NewStatus {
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

extension Datadog.OwnershipFeedbackResultAttributes.OwnerType {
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

extension Datadog.OwnershipFeedbackResultAttributes.PreviousStatus {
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

extension Datadog.OwnershipFeedbackResultAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirm
        case reject
        case correct
        case persist
        case other(String)
    }
}

extension Datadog.OwnershipFeedbackResultAttributes {
    public enum NewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggested
        case persisted
        case overridden
        case failed
        case unknown
        case other(String)
    }
}

extension Datadog.OwnershipFeedbackResultAttributes {
    public enum OwnerType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case team
        case service
        case unknown
        case other(String)
    }
}

extension Datadog.OwnershipFeedbackResultAttributes {
    public enum PreviousStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suggested
        case persisted
        case overridden
        case failed
        case unknown
        case other(String)
    }
}
