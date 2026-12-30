public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentProtocolRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var migrationMetadata: JSON?

        public init(name: String, description: String? = nil, migrationMetadata: JSON? = nil) {
            self.name = name
            self.description = description
            self.migrationMetadata = migrationMetadata
        }
    }
}
