public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPatternsConfigItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var evpQuery: String
        public var hierarchyDepth: Int32
        public var id: String
        public var minClusterSize: Int32
        public var name: String
        public var numRecords: Int32
        public var samplingRatio: Double
        public var scope: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var accountId: String?
        public var integrationProvider: String?
        public var modelName: String?
        public var template: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            evpQuery: String,
            hierarchyDepth: Int32,
            id: String,
            minClusterSize: Int32,
            name: String,
            numRecords: Int32,
            samplingRatio: Double,
            scope: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            accountId: String? = nil,
            integrationProvider: String? = nil,
            modelName: String? = nil,
            template: String? = nil
        ) {
            self.createdAt = createdAt
            self.evpQuery = evpQuery
            self.hierarchyDepth = hierarchyDepth
            self.id = id
            self.minClusterSize = minClusterSize
            self.name = name
            self.numRecords = numRecords
            self.samplingRatio = samplingRatio
            self.scope = scope
            self.updatedAt = updatedAt
            self.accountId = accountId
            self.integrationProvider = integrationProvider
            self.modelName = modelName
            self.template = template
        }
    }
}
