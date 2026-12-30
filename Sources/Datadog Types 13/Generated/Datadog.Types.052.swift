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
    public struct PostmortemTemplateAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var confluencePostmortemSettings: Datadog.ConfluencePostmortemSettings?
        public var content: String?
        public var googleDocsPostmortemSettings: Datadog.GoogleDocsPostmortemSettings?
        public var isDefault: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: Datadog.PostmortemTemplateAttributesRequest.Location?

        public init(
            name: String,
            confluencePostmortemSettings: Datadog.ConfluencePostmortemSettings? = nil,
            content: String? = nil,
            googleDocsPostmortemSettings: Datadog.GoogleDocsPostmortemSettings? = nil,
            isDefault: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: Datadog.PostmortemTemplateAttributesRequest.Location? = nil
        ) {
            self.name = name
            self.confluencePostmortemSettings = confluencePostmortemSettings
            self.content = content
            self.googleDocsPostmortemSettings = googleDocsPostmortemSettings
            self.isDefault = isDefault
            self.location = location
        }
    }
}

extension Datadog.PostmortemTemplateAttributesRequest.Location {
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

extension Datadog.PostmortemTemplateAttributesRequest {
    public enum Location: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadogNotebooks
        case confluence
        case googleDocs
        case other(String)
    }
}
