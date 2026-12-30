public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var commitHash: String
        public var libraries: [Datadog.McpScanRequestDataAttributesLibrariesItems]
        public var resourceName: String

        public init(commitHash: String, libraries: [Datadog.McpScanRequestDataAttributesLibrariesItems], resourceName: String) {
            self.commitHash = commitHash
            self.libraries = libraries
            self.resourceName = resourceName
        }
    }
}
