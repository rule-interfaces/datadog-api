public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigSnapshot: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var evpQuery: String?
        public var hierarchyDepth: Int32?
        public var integrationProvider: String?
        public var modelName: String?
        public var numRecords: Int32?
        public var samplingRatio: Double?

        public init(
            accountId: String? = nil,
            evpQuery: String? = nil,
            hierarchyDepth: Int32? = nil,
            integrationProvider: String? = nil,
            modelName: String? = nil,
            numRecords: Int32? = nil,
            samplingRatio: Double? = nil
        ) {
            self.accountId = accountId
            self.evpQuery = evpQuery
            self.hierarchyDepth = hierarchyDepth
            self.integrationProvider = integrationProvider
            self.modelName = modelName
            self.numRecords = numRecords
            self.samplingRatio = samplingRatio
        }
    }
}
