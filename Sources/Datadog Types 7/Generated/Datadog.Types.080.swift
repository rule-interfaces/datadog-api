public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRepositoryInfoRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var debugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var service: String?
        public var version: String?

        public init(debugId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, service: String? = nil, version: String? = nil) {
            self.debugId = debugId
            self.service = service
            self.version = version
        }
    }
}
