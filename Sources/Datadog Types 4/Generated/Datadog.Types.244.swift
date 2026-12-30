public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsTopic: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hierarchyLevel: Int64
        public var id: String
        public var isValidated: Bool
        public var name: String
        public var parentTopicId: String
        public var pointCount: Int64
        public var runId: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            hierarchyLevel: Int64,
            id: String,
            isValidated: Bool,
            name: String,
            parentTopicId: String,
            pointCount: Int64,
            runId: String
        ) {
            self.createdAt = createdAt
            self.description = description
            self.firstSeenAt = firstSeenAt
            self.hierarchyLevel = hierarchyLevel
            self.id = id
            self.isValidated = isValidated
            self.name = name
            self.parentTopicId = parentTopicId
            self.pointCount = pointCount
            self.runId = runId
        }
    }
}
