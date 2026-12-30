public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionMetadata: Hashable, Sendable, JSON.Coded {
        public var imageTag: String?
        public var service: String?
        public var shortImage: String?

        public init(imageTag: String? = nil, service: String? = nil, shortImage: String? = nil) {
            self.imageTag = imageTag
            self.service = service
            self.shortImage = shortImage
        }
    }
}
