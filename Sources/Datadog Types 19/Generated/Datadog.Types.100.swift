public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocation: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var tags: [String]
        public var id: String?
        public var metadata: Datadog.SyntheticsPrivateLocationMetadata?
        public var secrets: Datadog.SyntheticsPrivateLocationSecrets?

        public init(
            description: String,
            name: String,
            tags: [String],
            id: String? = nil,
            metadata: Datadog.SyntheticsPrivateLocationMetadata? = nil,
            secrets: Datadog.SyntheticsPrivateLocationSecrets? = nil
        ) {
            self.description = description
            self.name = name
            self.tags = tags
            self.id = id
            self.metadata = metadata
            self.secrets = secrets
        }
    }
}
