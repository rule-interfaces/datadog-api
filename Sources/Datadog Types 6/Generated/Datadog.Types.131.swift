public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigMeta: Hashable, Sendable, JSON.Coded {
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedBy: String

        public init(updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedBy: String) {
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
