public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachmentDataAttributes: Hashable, Sendable, JSON.Coded {
        public var attachment: Datadog.AttachmentDataAttributesAttachment?
        public var attachmentType: Datadog.AttachmentDataAttributes.AttachmentType?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attachment: Datadog.AttachmentDataAttributesAttachment? = nil,
            attachmentType: Datadog.AttachmentDataAttributes.AttachmentType? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attachment = attachment
            self.attachmentType = attachmentType
            self.modified = modified
        }
    }
}

extension Datadog.AttachmentDataAttributes.AttachmentType {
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

extension Datadog.AttachmentDataAttributes {
    public enum AttachmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postmortem
        case link
        case other(String)
    }
}
