public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_7
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboard: Hashable, Sendable, JSON.Coded {
        public var dashboardId: String
        public var dashboardType: Datadog.SharedDashboard.DashboardType
        public var author: Datadog.SharedDashboardAuthor?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var embeddableDomains: [String]?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var globalTime: Datadog.DashboardGlobalTime?
        public var globalTimeSelectableEnabled: Bool?
        public var invitees: [Datadog.SharedDashboardInviteesItems]?
        public var lastAccessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publicUrl: String?
        public var selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]?
        public var shareList: [String]?
        public var shareType: Datadog.SharedDashboard.ShareType?
        public var status: Datadog.SharedDashboard.Status?
        public var title: String?
        public var token: String?
        public var viewingPreferences: Datadog.ViewingPreferences?

        public init(
            dashboardId: String,
            dashboardType: Datadog.SharedDashboard.DashboardType,
            author: Datadog.SharedDashboardAuthor? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            embeddableDomains: [String]? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            globalTime: Datadog.DashboardGlobalTime? = nil,
            globalTimeSelectableEnabled: Bool? = nil,
            invitees: [Datadog.SharedDashboardInviteesItems]? = nil,
            lastAccessed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publicUrl: String? = nil,
            selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]? = nil,
            shareList: [String]? = nil,
            shareType: Datadog.SharedDashboard.ShareType? = nil,
            status: Datadog.SharedDashboard.Status? = nil,
            title: String? = nil,
            token: String? = nil,
            viewingPreferences: Datadog.ViewingPreferences? = nil
        ) {
            self.dashboardId = dashboardId
            self.dashboardType = dashboardType
            self.author = author
            self.created = created
            self.embeddableDomains = embeddableDomains
            self.expiration = expiration
            self.globalTime = globalTime
            self.globalTimeSelectableEnabled = globalTimeSelectableEnabled
            self.invitees = invitees
            self.lastAccessed = lastAccessed
            self.publicUrl = publicUrl
            self.selectableTemplateVars = selectableTemplateVars
            self.shareList = shareList
            self.shareType = shareType
            self.status = status
            self.title = title
            self.token = token
            self.viewingPreferences = viewingPreferences
        }
    }
}

extension Datadog.SharedDashboard.DashboardType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_timeboard": .customTimeboard
            case "custom_screenboard": .customScreenboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customTimeboard: "custom_timeboard"
        case .customScreenboard: "custom_screenboard"
        case .other(let value): value
        }
    }
}

extension Datadog.SharedDashboard.ShareType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "invite": .invite
            case "embed": .embed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .invite: "invite"
        case .embed: "embed"
        case .other(let value): value
        }
    }
}

extension Datadog.SharedDashboard.Status {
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

extension Datadog.SharedDashboard {
    public enum DashboardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customTimeboard
        case customScreenboard
        case other(String)
    }
}

extension Datadog.SharedDashboard {
    public enum ShareType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case invite
        case embed
        case other(String)
    }
}

extension Datadog.SharedDashboard {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
