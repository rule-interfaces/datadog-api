public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct OrgAuthorizedClientAttributes: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var userCount: Int64
        public var lastExercised: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(disabled: Bool, userCount: Int64, lastExercised: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.disabled = disabled
            self.userCount = userCount
            self.lastExercised = lastExercised
        }
    }
}
