public import Coder
public import Datadog_Types_1
public import Datadog_Types_13
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var key: String
        public var status: Datadog.OnCallPageDataAttributes.Status
        public var tags: [String]
        public var title: String
        public var urgency: Datadog.OnCallPageDataAttributes.Urgency
        public var acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var commentCount: Int64?
        public var escalationPolicyUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var liveCall: Datadog.OnCallPageLiveCall?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var releaseAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var releaseOrigin: Datadog.OnCallPageDataAttributes.ReleaseOrigin?
        public var respondersAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var services: [String]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            key: String,
            status: Datadog.OnCallPageDataAttributes.Status,
            tags: [String],
            title: String,
            urgency: Datadog.OnCallPageDataAttributes.Urgency,
            acknowledgedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            commentCount: Int64? = nil,
            escalationPolicyUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            liveCall: Datadog.OnCallPageLiveCall? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            releaseAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            releaseOrigin: Datadog.OnCallPageDataAttributes.ReleaseOrigin? = nil,
            respondersAddedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            services: [String]? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.key = key
            self.status = status
            self.tags = tags
            self.title = title
            self.urgency = urgency
            self.acknowledgedAt = acknowledgedAt
            self.closedAt = closedAt
            self.commentCount = commentCount
            self.escalationPolicyUuid = escalationPolicyUuid
            self.liveCall = liveCall
            self.modifiedAt = modifiedAt
            self.releaseAt = releaseAt
            self.releaseOrigin = releaseOrigin
            self.respondersAddedAt = respondersAddedAt
            self.services = services
        }
    }
}

extension Datadog.OnCallPageDataAttributes.ReleaseOrigin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ack_timeout": .ackTimeout
            case "team_rules_active_hours": .teamRulesActiveHours
            case "manual_snooze": .manualSnooze
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ackTimeout: "ack_timeout"
        case .teamRulesActiveHours: "team_rules_active_hours"
        case .manualSnooze: "manual_snooze"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "triggered": .triggered
            case "acknowledged": .acknowledged
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triggered: "triggered"
        case .acknowledged: "acknowledged"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageDataAttributes.Urgency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageDataAttributes {
    public enum ReleaseOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ackTimeout
        case teamRulesActiveHours
        case manualSnooze
        case other(String)
    }
}

extension Datadog.OnCallPageDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triggered
        case acknowledged
        case resolved
        case other(String)
    }
}

extension Datadog.OnCallPageDataAttributes {
    public enum Urgency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case other(String)
    }
}
