import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAttachmentRequestDataAttributesAttachment: Hashable, Sendable, JSON.Coded {
        @Named("documentUrl")
        public var documentUrl: String?
        public var title: String?

        public init(documentUrl: String? = nil, title: String? = nil) {
            self.documentUrl = documentUrl
            self.title = title
        }
    }
}
