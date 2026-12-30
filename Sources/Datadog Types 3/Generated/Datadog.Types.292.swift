public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingServiceNowTicketResult: Hashable, Sendable, JSON.Coded {
        public var instanceName: String?
        public var sysId: String?
        public var sysTargetLink: String?
        public var sysTargetSysId: String?
        public var tableName: String?
        public var url: String?

        public init(instanceName: String? = nil, sysId: String? = nil, sysTargetLink: String? = nil, sysTargetSysId: String? = nil, tableName: String? = nil, url: String? = nil) {
            self.instanceName = instanceName
            self.sysId = sysId
            self.sysTargetLink = sysTargetLink
            self.sysTargetSysId = sysTargetSysId
            self.tableName = tableName
            self.url = url
        }
    }
}
