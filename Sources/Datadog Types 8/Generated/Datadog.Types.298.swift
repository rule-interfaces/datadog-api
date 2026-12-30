public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyQueryServiceMap: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.TopologyQueryServiceMap.DataSource
        public var filters: [String]
        public var service: String
        public var queryString: String?

        public init(filters: [String], service: String, queryString: String? = nil) {
            self.filters = filters
            self.service = service
            self.queryString = queryString
            self.dataSource = .serviceMap
        }

        private init(dataSource: Datadog.TopologyQueryServiceMap.DataSource, filters: [String], service: String, queryString: String?) {
            self.dataSource = dataSource
            self.filters = filters
            self.service = service
            self.queryString = queryString
        }
    }
}

extension Datadog.TopologyQueryServiceMap.DataSource {
    public var description: String { rawValue }
}

extension Datadog.TopologyQueryServiceMap {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceMap = "service_map"
    }
}
