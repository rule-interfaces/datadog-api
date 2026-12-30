public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Datadog.DashboardListItem.TypeValue
        public var author: Datadog.Creator?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var icon: String?
        public var integrationId: String?
        public var isFavorite: Bool?
        public var isReadOnly: Bool?
        public var isShared: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var popularity: Int32?
        public var tags: [String]?
        public var title: String?
        public var url: String?

        public init(
            id: String,
            type: Datadog.DashboardListItem.TypeValue,
            author: Datadog.Creator? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            icon: String? = nil,
            integrationId: String? = nil,
            isFavorite: Bool? = nil,
            isReadOnly: Bool? = nil,
            isShared: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            popularity: Int32? = nil,
            tags: [String]? = nil,
            title: String? = nil,
            url: String? = nil
        ) {
            self.id = id
            self.type = type
            self.author = author
            self.created = created
            self.icon = icon
            self.integrationId = integrationId
            self.isFavorite = isFavorite
            self.isReadOnly = isReadOnly
            self.isShared = isShared
            self.modified = modified
            self.popularity = popularity
            self.tags = tags
            self.title = title
            self.url = url
        }
    }
}

extension Datadog.DashboardListItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_timeboard": .customTimeboard
            case "custom_screenboard": .customScreenboard
            case "integration_screenboard": .integrationScreenboard
            case "integration_timeboard": .integrationTimeboard
            case "host_timeboard": .hostTimeboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customTimeboard: "custom_timeboard"
        case .customScreenboard: "custom_screenboard"
        case .integrationScreenboard: "integration_screenboard"
        case .integrationTimeboard: "integration_timeboard"
        case .hostTimeboard: "host_timeboard"
        case .other(let value): value
        }
    }
}

extension Datadog.DashboardListItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customTimeboard
        case customScreenboard
        case integrationScreenboard
        case integrationTimeboard
        case hostTimeboard
        case other(String)
    }
}
