public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct FolderAuthor: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var email: String?
        public var handle: String?
        public var icon: String?
        public var id: Int64?
        public var name: String?
        public var title: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var verified: Bool?

        public init(
            disabled: Bool? = nil,
            email: String? = nil,
            handle: String? = nil,
            icon: String? = nil,
            id: Int64? = nil,
            name: String? = nil,
            title: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            verified: Bool? = nil
        ) {
            self.disabled = disabled
            self.email = email
            self.handle = handle
            self.icon = icon
            self.id = id
            self.name = name
            self.title = title
            self.uuid = uuid
            self.verified = verified
        }
    }
}
