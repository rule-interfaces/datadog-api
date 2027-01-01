public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoverySessionInput: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.applicationId = applicationId
            self.sessionId = sessionId
        }
    }
}
