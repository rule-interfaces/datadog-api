public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunnelQuery: Hashable, Sendable, JSON.Coded {
        public let dataSource: Datadog.FunnelQuery.DataSource
        public var queryString: String
        public var steps: [Datadog.FunnelStep]

        public init(queryString: String, steps: [Datadog.FunnelStep]) {
            self.queryString = queryString
            self.steps = steps
            self.dataSource = .rum
        }

        private init(dataSource: Datadog.FunnelQuery.DataSource, queryString: String, steps: [Datadog.FunnelStep]) {
            self.dataSource = dataSource
            self.queryString = queryString
            self.steps = steps
        }
    }
}

extension Datadog.FunnelQuery.DataSource {
    public var description: String { rawValue }
}

extension Datadog.FunnelQuery {
    public enum DataSource: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rum
    }
}
