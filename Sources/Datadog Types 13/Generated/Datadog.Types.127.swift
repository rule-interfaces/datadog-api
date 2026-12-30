public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemTemplateAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var location: Datadog.PostmortemTemplateAttributesResponse.Location
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var confluencePostmortemSettings: Datadog.ConfluencePostmortemSettings?
        public var googleDocsPostmortemSettings: Datadog.GoogleDocsPostmortemSettings?
        public var isDefault: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            content: String,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            location: Datadog.PostmortemTemplateAttributesResponse.Location,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            confluencePostmortemSettings: Datadog.ConfluencePostmortemSettings? = nil,
            googleDocsPostmortemSettings: Datadog.GoogleDocsPostmortemSettings? = nil,
            isDefault: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.content = content
            self.created = created
            self.location = location
            self.modified = modified
            self.name = name
            self.confluencePostmortemSettings = confluencePostmortemSettings
            self.googleDocsPostmortemSettings = googleDocsPostmortemSettings
            self.isDefault = isDefault
        }
    }
}

extension Datadog.PostmortemTemplateAttributesResponse.Location {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "datadog_notebooks": .datadogNotebooks
            case "confluence": .confluence
            case "google_docs": .googleDocs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadogNotebooks: "datadog_notebooks"
        case .confluence: "confluence"
        case .googleDocs: "google_docs"
        case .other(let value): value
        }
    }
}

extension Datadog.PostmortemTemplateAttributesResponse {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadogNotebooks
        case confluence
        case googleDocs
        case other(String)
    }
}
