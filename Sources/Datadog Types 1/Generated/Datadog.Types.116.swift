public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillConfig: Hashable, Sendable, JSON.Coded {
        public var exportName: String
        public var exportPath: String
        public var storageAccount: String
        public var storageContainer: String

        public init(exportName: String, exportPath: String, storageAccount: String, storageContainer: String) {
            self.exportName = exportName
            self.exportPath = exportPath
            self.storageAccount = storageAccount
            self.storageContainer = storageContainer
        }
    }
}
