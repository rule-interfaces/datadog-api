public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerMetadata: Hashable, Sendable, JSON.Coded {
        public var addedAt: Int64?
        public var addedBy: String?
        public var addedByName: String?
        public var modifiedAt: Int64?
        public var modifiedBy: String?
        public var modifiedByName: String?

        public init(addedAt: Int64? = nil, addedBy: String? = nil, addedByName: String? = nil, modifiedAt: Int64? = nil, modifiedBy: String? = nil, modifiedByName: String? = nil) {
            self.addedAt = addedAt
            self.addedBy = addedBy
            self.addedByName = addedByName
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifiedByName = modifiedByName
        }
    }
}
