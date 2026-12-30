import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyNetworkQuery: Hashable, Sendable, JSON.Coded {
        public var dataSource: Datadog.SankeyNetworkQuery.DataSource
        public var groupBy: [String]
        public var limit: Int64
        @Absent(Datadog.SankeyNetworkQuery.Mode.target)
        public let mode: Datadog.SankeyNetworkQuery.Mode
        public var queryString: String
        public var compute: Datadog.SankeyNetworkQueryCompute?
        public var shouldExcludeMissing: Bool?
        public var sort: Datadog.SankeyNetworkQuerySort?

        public init(
            dataSource: Datadog.SankeyNetworkQuery.DataSource,
            groupBy: [String],
            limit: Int64,
            queryString: String,
            compute: Datadog.SankeyNetworkQueryCompute? = nil,
            shouldExcludeMissing: Bool? = nil,
            sort: Datadog.SankeyNetworkQuerySort? = nil
        ) {
            self.dataSource = dataSource
            self.groupBy = groupBy
            self.limit = limit
            self.queryString = queryString
            self.compute = compute
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
            self.mode = .target
        }

        private init(
            dataSource: Datadog.SankeyNetworkQuery.DataSource,
            groupBy: [String],
            limit: Int64,
            mode: Datadog.SankeyNetworkQuery.Mode,
            queryString: String,
            compute: Datadog.SankeyNetworkQueryCompute?,
            shouldExcludeMissing: Bool?,
            sort: Datadog.SankeyNetworkQuerySort?
        ) {
            self.dataSource = dataSource
            self.groupBy = groupBy
            self.limit = limit
            self.mode = mode
            self.queryString = queryString
            self.compute = compute
            self.shouldExcludeMissing = shouldExcludeMissing
            self.sort = sort
        }
    }
}

extension Datadog.SankeyNetworkQuery.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "network_device_flows": .networkDeviceFlows
            case "network": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .networkDeviceFlows: "network_device_flows"
        case .network: "network"
        case .other(let value): value
        }
    }
}

extension Datadog.SankeyNetworkQuery.Mode {
    public var description: String { rawValue }
}

extension Datadog.SankeyNetworkQuery {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case networkDeviceFlows
        case network
        case other(String)
    }
}

extension Datadog.SankeyNetworkQuery {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case target
    }
}
