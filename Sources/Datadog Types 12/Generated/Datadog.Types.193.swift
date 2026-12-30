public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetDraftStateDataAttributes: Hashable, Sendable, JSON.Coded {
        public var draftingSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: Datadog.LLMObsDatasetDraftStateUser

        public init(draftingSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: Datadog.LLMObsDatasetDraftStateUser) {
            self.draftingSince = draftingSince
            self.user = user
        }
    }
}
