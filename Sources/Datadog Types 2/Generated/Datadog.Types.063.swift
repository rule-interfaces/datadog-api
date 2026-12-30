public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var headers: [String]
        public var partCount: Int32
        public var partSize: Int64
        public var tableName: String

        public init(headers: [String], partCount: Int32, partSize: Int64, tableName: String) {
            self.headers = headers
            self.partCount = partCount
            self.partSize = partSize
            self.tableName = tableName
        }
    }
}
