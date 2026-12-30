public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostsFileUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var aiProvider: Bool

        public init(aiProvider: Bool) {
            self.aiProvider = aiProvider
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescriptionUpsertRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var cloud: String?

        public init(description: String, cloud: String? = nil) {
            self.description = description
            self.cloud = cloud
        }
    }
}
