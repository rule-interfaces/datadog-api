public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedUpdateResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: String?
        public var credentialSuffix: String?
        public var dashboardId: String?
        public var globalTime: Datadog.SecureEmbedGlobalTime?
        public var globalTimeSelectable: Bool?
        public var id: String?
        public var selectableTemplateVars: [Datadog.SecureEmbedSelectableTemplateVariable]?
        public var shareType: String?
        public var status: Datadog.SecureEmbedUpdateResponseAttributes.Status?
        public var title: String?
        public var token: String?
        public var url: String?
        public var viewingPreferences: Datadog.SecureEmbedViewingPreferences?

        public init(
            createdAt: String? = nil,
            credentialSuffix: String? = nil,
            dashboardId: String? = nil,
            globalTime: Datadog.SecureEmbedGlobalTime? = nil,
            globalTimeSelectable: Bool? = nil,
            id: String? = nil,
            selectableTemplateVars: [Datadog.SecureEmbedSelectableTemplateVariable]? = nil,
            shareType: String? = nil,
            status: Datadog.SecureEmbedUpdateResponseAttributes.Status? = nil,
            title: String? = nil,
            token: String? = nil,
            url: String? = nil,
            viewingPreferences: Datadog.SecureEmbedViewingPreferences? = nil
        ) {
            self.createdAt = createdAt
            self.credentialSuffix = credentialSuffix
            self.dashboardId = dashboardId
            self.globalTime = globalTime
            self.globalTimeSelectable = globalTimeSelectable
            self.id = id
            self.selectableTemplateVars = selectableTemplateVars
            self.shareType = shareType
            self.status = status
            self.title = title
            self.token = token
            self.url = url
            self.viewingPreferences = viewingPreferences
        }
    }
}

extension Datadog.SecureEmbedUpdateResponseAttributes.Status {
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

extension Datadog.SecureEmbedUpdateResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case paused
        case other(String)
    }
}
