public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchAttachmentRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PatchAttachmentRequestData.TypeValue
        public var attributes: Datadog.PatchAttachmentRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.PatchAttachmentRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .incidentAttachments
        }

        private init(type: Datadog.PatchAttachmentRequestData.TypeValue, attributes: Datadog.PatchAttachmentRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.PatchAttachmentRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchAttachmentRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentAttachments = "incident_attachments"
    }
}
