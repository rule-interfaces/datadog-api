public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigUpsertRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var evpQuery: String
        public var hierarchyDepth: Int32
        public var name: String
        public var numRecords: Int32
        public var samplingRatio: Double
        public var accountId: String?
        public var configId: String?
        public var integrationProvider: String?
        public var minClusterSize: Int32?
        public var modelName: String?
        public var scope: String?
        public var template: String?

        public init(
            evpQuery: String,
            hierarchyDepth: Int32,
            name: String,
            numRecords: Int32,
            samplingRatio: Double,
            accountId: String? = nil,
            configId: String? = nil,
            integrationProvider: String? = nil,
            minClusterSize: Int32? = nil,
            modelName: String? = nil,
            scope: String? = nil,
            template: String? = nil
        ) {
            self.evpQuery = evpQuery
            self.hierarchyDepth = hierarchyDepth
            self.name = name
            self.numRecords = numRecords
            self.samplingRatio = samplingRatio
            self.accountId = accountId
            self.configId = configId
            self.integrationProvider = integrationProvider
            self.minClusterSize = minClusterSize
            self.modelName = modelName
            self.scope = scope
            self.template = template
        }
    }
}
