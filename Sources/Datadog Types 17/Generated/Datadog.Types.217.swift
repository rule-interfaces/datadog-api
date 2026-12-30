public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var canManageAccess: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var description: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modifiedBy: String
        public var name: String
        public var ownedBy: String
        public var projectId: String
        public var restrictToAssignees: Bool
        public var restrictToReviewers: Bool
        public var annotationSchema: Datadog.LLMObsAnnotationSchema?
        public var reviewerEmails: [String]?

        public init(
            canManageAccess: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            description: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            modifiedBy: String,
            name: String,
            ownedBy: String,
            projectId: String,
            restrictToAssignees: Bool,
            restrictToReviewers: Bool,
            annotationSchema: Datadog.LLMObsAnnotationSchema? = nil,
            reviewerEmails: [String]? = nil
        ) {
            self.canManageAccess = canManageAccess
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.name = name
            self.ownedBy = ownedBy
            self.projectId = projectId
            self.restrictToAssignees = restrictToAssignees
            self.restrictToReviewers = restrictToReviewers
            self.annotationSchema = annotationSchema
            self.reviewerEmails = reviewerEmails
        }
    }
}
