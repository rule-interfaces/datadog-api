public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardSummaryDefinition: Hashable, Sendable, JSON.Coded {
        public var authorHandle: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var isReadOnly: Bool?
        public var layoutType: Datadog.DashboardSummaryDefinition.LayoutType?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var url: String?

        public init(
            authorHandle: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            isReadOnly: Bool? = nil,
            layoutType: Datadog.DashboardSummaryDefinition.LayoutType? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            url: String? = nil
        ) {
            self.authorHandle = authorHandle
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.isReadOnly = isReadOnly
            self.layoutType = layoutType
            self.modifiedAt = modifiedAt
            self.title = title
            self.url = url
        }
    }
}

extension Datadog.DashboardSummaryDefinition.LayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ordered": .ordered
            case "free": .free
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ordered: "ordered"
        case .free: "free"
        case .other(let value): value
        }
    }
}

extension Datadog.DashboardSummaryDefinition {
    public enum LayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ordered
        case free
        case other(String)
    }
}
