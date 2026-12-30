public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAttachmentRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var attachment: Datadog.CreateAttachmentRequestDataAttributesAttachment?
        public var attachmentType: Datadog.CreateAttachmentRequestDataAttributes.AttachmentType?

        public init(attachment: Datadog.CreateAttachmentRequestDataAttributesAttachment? = nil, attachmentType: Datadog.CreateAttachmentRequestDataAttributes.AttachmentType? = nil) {
            self.attachment = attachment
            self.attachmentType = attachmentType
        }
    }
}

extension Datadog.CreateAttachmentRequestDataAttributes.AttachmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "postmortem": .postmortem
            case "link": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postmortem: "postmortem"
        case .link: "link"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateAttachmentRequestDataAttributes {
    public enum AttachmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postmortem
        case link
        case other(String)
    }
}
