public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetIntegrationDetailsV2: Hashable, Sendable, JSON.Coded {
        public var dataType: String?
        public var errorMessages: [String]?
        public var initConfig: String?
        public var instanceConfig: String?
        public var isCustomCheck: Bool?
        public var isDefault: Bool?
        public var isInit: Bool?
        public var logConfig: String?
        public var name: String?
        public var podCount: Int64?
        public var sourceIndex: Int64?
        public var sourcePath: String?
        public var type: String?

        public init(
            dataType: String? = nil,
            errorMessages: [String]? = nil,
            initConfig: String? = nil,
            instanceConfig: String? = nil,
            isCustomCheck: Bool? = nil,
            isDefault: Bool? = nil,
            isInit: Bool? = nil,
            logConfig: String? = nil,
            name: String? = nil,
            podCount: Int64? = nil,
            sourceIndex: Int64? = nil,
            sourcePath: String? = nil,
            type: String? = nil
        ) {
            self.dataType = dataType
            self.errorMessages = errorMessages
            self.initConfig = initConfig
            self.instanceConfig = instanceConfig
            self.isCustomCheck = isCustomCheck
            self.isDefault = isDefault
            self.isInit = isInit
            self.logConfig = logConfig
            self.name = name
            self.podCount = podCount
            self.sourceIndex = sourceIndex
            self.sourcePath = sourcePath
            self.type = type
        }
    }
}
