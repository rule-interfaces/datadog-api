public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrg: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var publicId: String?
        public var subdomain: String?

        public init(name: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, publicId: String? = nil, subdomain: String? = nil) {
            self.name = name
            self.uuid = uuid
            self.publicId = publicId
            self.subdomain = subdomain
        }
    }
}
