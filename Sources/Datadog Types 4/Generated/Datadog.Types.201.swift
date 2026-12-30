public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueRegression: Hashable, Sendable, JSON.Coded {
        public var regressedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var regressedAtVersion: String?

        public init(regressedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, resolvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, regressedAtVersion: String? = nil) {
            self.regressedAt = regressedAt
            self.resolvedAt = resolvedAt
            self.regressedAtVersion = regressedAtVersion
        }
    }
}
