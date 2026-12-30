public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebookAuthor: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var name: String?
        public var status: String?
        public var title: String?
        public var verified: Bool?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabled: Bool? = nil,
            email: String? = nil,
            handle: String? = nil,
            icon: String? = nil,
            name: String? = nil,
            status: String? = nil,
            title: String? = nil,
            verified: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.disabled = disabled
            self.email = email
            self.handle = handle
            self.icon = icon
            self.name = name
            self.status = status
            self.title = title
            self.verified = verified
        }
    }
}
