public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleLogGenerationSubscriptionAttributes: Hashable, Sendable, JSON.Coded {
        public var contentPackId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isActive: Bool
        public var status: Datadog.SampleLogGenerationSubscriptionAttributes.Status

        public init(
            contentPackId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            isActive: Bool,
            status: Datadog.SampleLogGenerationSubscriptionAttributes.Status
        ) {
            self.contentPackId = contentPackId
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.isActive = isActive
            self.status = status
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscribed": .subscribed
            case "renewed": .renewed
            case "unsubscribed": .unsubscribed
            case "no_active_subscription": .noActiveSubscription
            case "not_available": .notAvailable
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscribed: "subscribed"
        case .renewed: "renewed"
        case .unsubscribed: "unsubscribed"
        case .noActiveSubscription: "no_active_subscription"
        case .notAvailable: "not_available"
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Datadog.SampleLogGenerationSubscriptionAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscribed
        case renewed
        case unsubscribed
        case noActiveSubscription
        case notAvailable
        case active
        case expired
        case other(String)
    }
}
