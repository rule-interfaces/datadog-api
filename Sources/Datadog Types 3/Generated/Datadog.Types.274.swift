public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetConfigurationFileV2: Hashable, Sendable, JSON.Coded {
        public var agentHash: String?
        public var fileContent: String?
        public var filePath: String?
        public var filename: String?

        public init(agentHash: String? = nil, fileContent: String? = nil, filePath: String? = nil, filename: String? = nil) {
            self.agentHash = agentHash
            self.fileContent = fileContent
            self.filePath = filePath
            self.filename = filename
        }
    }
}
