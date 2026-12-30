public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SharedDashboardResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var embeddableDomains: [String]
        public var globalTimeSelectable: Bool
        public var invitees: [Datadog.SharedDashboardInvitee]
        public var selectableTemplateVars: [Datadog.SharedDashboardSelectableTemplateVariable]
        public var shareType: Datadog.SharedDashboardResponseAttributes.ShareType
        public var sharerDisabled: Bool
        public var status: Datadog.SharedDashboardResponseAttributes.Status
        public var title: String
        public var token: String
        public var url: String
        public var viewingPreferences: Datadog.SharedDashboardViewingPreferences
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var globalTime: JSON?
        public var lastAccessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            embeddableDomains: [String],
            globalTimeSelectable: Bool,
            invitees: [Datadog.SharedDashboardInvitee],
            selectableTemplateVars: [Datadog.SharedDashboardSelectableTemplateVariable],
            shareType: Datadog.SharedDashboardResponseAttributes.ShareType,
            sharerDisabled: Bool,
            status: Datadog.SharedDashboardResponseAttributes.Status,
            title: String,
            token: String,
            url: String,
            viewingPreferences: Datadog.SharedDashboardViewingPreferences,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            globalTime: JSON? = nil,
            lastAccessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.embeddableDomains = embeddableDomains
            self.globalTimeSelectable = globalTimeSelectable
            self.invitees = invitees
            self.selectableTemplateVars = selectableTemplateVars
            self.shareType = shareType
            self.sharerDisabled = sharerDisabled
            self.status = status
            self.title = title
            self.token = token
            self.url = url
            self.viewingPreferences = viewingPreferences
            self.expiration = expiration
            self.globalTime = globalTime
            self.lastAccessed = lastAccessed
        }
    }
}

extension Datadog.SharedDashboardResponseAttributes.ShareType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "invite": .invite
            case "embed": .embed
            case "secure-embed": .secureEmbed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .invite: "invite"
        case .embed: "embed"
        case .secureEmbed: "secure-embed"
        case .other(let value): value
        }
    }
}

extension Datadog.SharedDashboardResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "paused": .paused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .paused: "paused"
        case .other(let value): value
        }
    }
}

extension Datadog.SharedDashboardResponseAttributes {
    public enum ShareType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case invite
        case embed
        case secureEmbed
        case other(String)
    }
}

extension Datadog.SharedDashboardResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
