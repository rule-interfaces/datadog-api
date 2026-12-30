public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyQueryDataStreams: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.TopologyQueryDataStreams.DataSource
        public var filters: [String]
        public var queryString: String?
        public var service: String?

        public init(filters: [String], queryString: String? = nil, service: String? = nil) {
            self.filters = filters
            self.queryString = queryString
            self.service = service
            self.dataSource = .dataStreams
        }

        private init(dataSource: Datadog.TopologyQueryDataStreams.DataSource, filters: [String], queryString: String?, service: String?) {
            self.dataSource = dataSource
            self.filters = filters
            self.queryString = queryString
            self.service = service
        }
    }
}

extension Datadog.TopologyQueryDataStreams.DataSource {
    public var description: String { rawValue }
}

extension Datadog.TopologyQueryDataStreams {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataStreams = "data_streams"
    }
}
