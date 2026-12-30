public import Coder
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_2
public import Datadog_Types_7
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension DatadogContracts22.V1.Dashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Public: Public.Interface, Sendable {
        public protocol Interface {
            var invitation: DatadogContracts22.V1.Dashboard.Public.Invitation { get }
            func create(_ request: DatadogContracts22.V1.Dashboard.Public.Request.Create) async throws(Datadog.Failure) -> Datadog.SharedDashboard
            func get(token: String) async throws(Datadog.Failure) -> Datadog.SharedDashboard
            func update(token: String, _ request: DatadogContracts22.V1.Dashboard.Public.Request.Update) async throws(Datadog.Failure) -> Datadog.SharedDashboard
            func delete(token: String) async throws(Datadog.Failure) -> Datadog.DeleteSharedDashboardResponse
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Public: HTTP.Interface {}

extension DatadogContracts22.V1.Dashboard.Public.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dashboard/public"
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Public.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dashboard/public"
        \.token
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/dashboard/public"
        \.token
        HTTP.Body.json(DatadogContracts22.V1.Dashboard.Public.Request.Update.self)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dashboard/public"
        \.token
    }
}

extension DatadogContracts22.V1.Dashboard.Public {
    public enum Request {}
}

extension DatadogContracts22.V1.Dashboard.Public.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dashboardId: String
        public var dashboardType: DatadogContracts22.V1.Dashboard.Public.Request.Create.DashboardType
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
        public var shareType: DatadogContracts22.V1.Dashboard.Public.Request.Create.ShareType?
        public var status: DatadogContracts22.V1.Dashboard.Public.Request.Create.Status?
        public var title: String?
        public var token: String?
        public var viewingPreferences: Datadog.ViewingPreferences?

        public init(
            dashboardId: String,
            dashboardType: DatadogContracts22.V1.Dashboard.Public.Request.Create.DashboardType,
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
            shareType: DatadogContracts22.V1.Dashboard.Public.Request.Create.ShareType? = nil,
            status: DatadogContracts22.V1.Dashboard.Public.Request.Create.Status? = nil,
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

extension DatadogContracts22.V1.Dashboard.Public.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var embeddableDomains: [String]?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var globalTime: Datadog.SharedDashboardUpdateRequestGlobalTime?
        public var globalTimeSelectableEnabled: Bool?
        public var invitees: [Datadog.SharedDashboardInviteesItems]?
        public var selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]?
        public var shareList: [String]?
        public var shareType: DatadogContracts22.V1.Dashboard.Public.Request.Update.ShareType?
        public var status: DatadogContracts22.V1.Dashboard.Public.Request.Update.Status?
        public var title: String?
        public var viewingPreferences: Datadog.ViewingPreferences?

        public init(
            embeddableDomains: [String]? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            globalTime: Datadog.SharedDashboardUpdateRequestGlobalTime? = nil,
            globalTimeSelectableEnabled: Bool? = nil,
            invitees: [Datadog.SharedDashboardInviteesItems]? = nil,
            selectableTemplateVars: [Datadog.SelectableTemplateVariableItems]? = nil,
            shareList: [String]? = nil,
            shareType: DatadogContracts22.V1.Dashboard.Public.Request.Update.ShareType? = nil,
            status: DatadogContracts22.V1.Dashboard.Public.Request.Update.Status? = nil,
            title: String? = nil,
            viewingPreferences: Datadog.ViewingPreferences? = nil
        ) {
            self.embeddableDomains = embeddableDomains
            self.expiration = expiration
            self.globalTime = globalTime
            self.globalTimeSelectableEnabled = globalTimeSelectableEnabled
            self.invitees = invitees
            self.selectableTemplateVars = selectableTemplateVars
            self.shareList = shareList
            self.shareType = shareType
            self.status = status
            self.title = title
            self.viewingPreferences = viewingPreferences
        }
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Request.Create.DashboardType {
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

extension DatadogContracts22.V1.Dashboard.Public.Request.Create.ShareType {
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

extension DatadogContracts22.V1.Dashboard.Public.Request.Create.Status {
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

extension DatadogContracts22.V1.Dashboard.Public.Request.Create {
    public enum DashboardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customTimeboard
        case customScreenboard
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Request.Create {
    public enum ShareType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case invite
        case embed
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Request.Update.ShareType {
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

extension DatadogContracts22.V1.Dashboard.Public.Request.Update.Status {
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

extension DatadogContracts22.V1.Dashboard.Public.Request.Update {
    public enum ShareType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case invite
        case embed
        case other(String)
    }
}

extension DatadogContracts22.V1.Dashboard.Public.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
