public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct GovernanceControlAttributes: Hashable, Sendable, JSON.Coded {
        public var activeDetectionsCount: Int64
        public var category: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var description: String
        public var detectionParameters: JSON
        public var insights: [String]
        public var mitigatedDetectionsCount: Int64
        public var mitigationParameters: JSON
        public var mitigationType: String
        public var mitigations: [Datadog.GovernanceControlMitigationDefinition]
        public var name: String
        public var priority: String
        public var product: String
        public var resourceType: String
        public var resourceTypeDisplayName: String
        public var supportedDetectionParameters: [Datadog.GovernanceControlParameterDefinition]
        public var type: String
        public var lastDetectionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            activeDetectionsCount: Int64,
            category: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            description: String,
            detectionParameters: JSON,
            insights: [String],
            mitigatedDetectionsCount: Int64,
            mitigationParameters: JSON,
            mitigationType: String,
            mitigations: [Datadog.GovernanceControlMitigationDefinition],
            name: String,
            priority: String,
            product: String,
            resourceType: String,
            resourceTypeDisplayName: String,
            supportedDetectionParameters: [Datadog.GovernanceControlParameterDefinition],
            type: String,
            lastDetectionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.activeDetectionsCount = activeDetectionsCount
            self.category = category
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.detectionParameters = detectionParameters
            self.insights = insights
            self.mitigatedDetectionsCount = mitigatedDetectionsCount
            self.mitigationParameters = mitigationParameters
            self.mitigationType = mitigationType
            self.mitigations = mitigations
            self.name = name
            self.priority = priority
            self.product = product
            self.resourceType = resourceType
            self.resourceTypeDisplayName = resourceTypeDisplayName
            self.supportedDetectionParameters = supportedDetectionParameters
            self.type = type
            self.lastDetectionAt = lastDetectionAt
        }
    }
}
