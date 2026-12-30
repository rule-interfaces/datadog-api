public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var dataDate: String?
        public var orgName: String?
        public var publicId: String?
        public var resourceName: String?
        public var tags: [String: String]?
        public var timestamp: String?
        public var usageType: String?
        public var usageValue: Double?

        public init(
            dataDate: String? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            resourceName: String? = nil,
            tags: [String: String]? = nil,
            timestamp: String? = nil,
            usageType: String? = nil,
            usageValue: Double? = nil
        ) {
            self.dataDate = dataDate
            self.orgName = orgName
            self.publicId = publicId
            self.resourceName = resourceName
            self.tags = tags
            self.timestamp = timestamp
            self.usageType = usageType
            self.usageValue = usageValue
        }
    }
}
