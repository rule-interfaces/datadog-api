public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetListQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.DatasetListQuery.DataSource
        public var datasetId: String
        public let datasetProvider: Datadog.DatasetListQuery.DatasetProvider
        public var filter: String?
        public var limit: Int64?
        public var sort: Datadog.DatasetListQuerySort?

        public init(datasetId: String, filter: String? = nil, limit: Int64? = nil, sort: Datadog.DatasetListQuerySort? = nil) {
            self.datasetId = datasetId
            self.filter = filter
            self.limit = limit
            self.sort = sort
            self.dataSource = .dataset
            self.datasetProvider = .ddsqlQuery
        }

        private init(
            dataSource: Datadog.DatasetListQuery.DataSource,
            datasetId: String,
            datasetProvider: Datadog.DatasetListQuery.DatasetProvider,
            filter: String?,
            limit: Int64?,
            sort: Datadog.DatasetListQuerySort?
        ) {
            self.dataSource = dataSource
            self.datasetId = datasetId
            self.datasetProvider = datasetProvider
            self.filter = filter
            self.limit = limit
            self.sort = sort
        }
    }
}

extension Datadog.DatasetListQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.DatasetListQuery.DatasetProvider {
    public var description: String { rawValue }
}

extension Datadog.DatasetListQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}

extension Datadog.DatasetListQuery {
    public enum DatasetProvider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ddsqlQuery = "ddsql_query"
    }
}
