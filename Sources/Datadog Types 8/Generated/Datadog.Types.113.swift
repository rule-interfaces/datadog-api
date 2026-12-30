public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamHierarchyLinkAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var provisionedBy: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, provisionedBy: String) {
            self.createdAt = createdAt
            self.provisionedBy = provisionedBy
        }
    }
}
