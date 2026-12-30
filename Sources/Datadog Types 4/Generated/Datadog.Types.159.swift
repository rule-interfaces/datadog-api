public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct LLMObsProjectDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, description: String? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}
