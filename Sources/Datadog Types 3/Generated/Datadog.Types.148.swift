public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubOIDCClaimPatterns: Hashable, Sendable, JSON.Coded {
        public var sub: String
        public var actor: String?
        public var actorId: String?
        public var enterprise: String?
        public var enterpriseId: String?
        public var environment: String?
        public var eventName: String?
        public var jobWorkflowRef: String?
        public var ref: String?
        public var refType: String?
        public var repository: String?
        public var repositoryId: String?
        public var repositoryOwner: String?
        public var repositoryOwnerId: String?
        public var repositoryVisibility: String?
        public var runnerEnvironment: String?
        public var workflow: String?
        public var workflowRef: String?

        public init(
            sub: String,
            actor: String? = nil,
            actorId: String? = nil,
            enterprise: String? = nil,
            enterpriseId: String? = nil,
            environment: String? = nil,
            eventName: String? = nil,
            jobWorkflowRef: String? = nil,
            ref: String? = nil,
            refType: String? = nil,
            repository: String? = nil,
            repositoryId: String? = nil,
            repositoryOwner: String? = nil,
            repositoryOwnerId: String? = nil,
            repositoryVisibility: String? = nil,
            runnerEnvironment: String? = nil,
            workflow: String? = nil,
            workflowRef: String? = nil
        ) {
            self.sub = sub
            self.actor = actor
            self.actorId = actorId
            self.enterprise = enterprise
            self.enterpriseId = enterpriseId
            self.environment = environment
            self.eventName = eventName
            self.jobWorkflowRef = jobWorkflowRef
            self.ref = ref
            self.refType = refType
            self.repository = repository
            self.repositoryId = repositoryId
            self.repositoryOwner = repositoryOwner
            self.repositoryOwnerId = repositoryOwnerId
            self.repositoryVisibility = repositoryVisibility
            self.runnerEnvironment = runnerEnvironment
            self.workflow = workflow
            self.workflowRef = workflowRef
        }
    }
}
