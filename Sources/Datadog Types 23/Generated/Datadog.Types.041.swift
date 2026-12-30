public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemAttachmentRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PostmortemAttachmentRequestAttributes
        public let type: Datadog.PostmortemAttachmentRequestData.TypeValue

        public init(attributes: Datadog.PostmortemAttachmentRequestAttributes) {
            self.attributes = attributes
            self.type = .incidentAttachments
        }

        private init(attributes: Datadog.PostmortemAttachmentRequestAttributes, type: Datadog.PostmortemAttachmentRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PostmortemAttachmentRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PostmortemAttachmentRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentAttachments = "incident_attachments"
    }
}
