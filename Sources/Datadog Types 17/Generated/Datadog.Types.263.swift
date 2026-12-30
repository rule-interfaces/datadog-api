public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationItemResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var id: String
        public var interactionId: String
        public var labelValues: [Datadog.LLMObsAnnotationLabelValueResponse]
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedBy: String
        public var annotator: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            id: String,
            interactionId: String,
            labelValues: [Datadog.LLMObsAnnotationLabelValueResponse],
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: String,
            annotator: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.id = id
            self.interactionId = interactionId
            self.labelValues = labelValues
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.annotator = annotator
        }
    }
}
