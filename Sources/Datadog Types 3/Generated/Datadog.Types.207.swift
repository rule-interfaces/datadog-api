public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgUser: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(handle: String, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.handle = handle
            self.uuid = uuid
        }
    }
}
