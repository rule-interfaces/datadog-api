public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projectId: String
        public var annotationSchema: Datadog.LLMObsAnnotationSchema?
        public var description: String?
        public var restrictToAssignees: Bool?
        public var restrictToReviewers: Bool?
        public var reviewerEmails: [String]?

        public init(
            name: String,
            projectId: String,
            annotationSchema: Datadog.LLMObsAnnotationSchema? = nil,
            description: String? = nil,
            restrictToAssignees: Bool? = nil,
            restrictToReviewers: Bool? = nil,
            reviewerEmails: [String]? = nil
        ) {
            self.name = name
            self.projectId = projectId
            self.annotationSchema = annotationSchema
            self.description = description
            self.restrictToAssignees = restrictToAssignees
            self.restrictToReviewers = restrictToReviewers
            self.reviewerEmails = reviewerEmails
        }
    }
}
