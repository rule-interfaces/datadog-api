public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricOrigin: Hashable, Sendable, JSON.Coded {
        public var metricType: Int32?
        public var product: Int32?
        public var service: Int32?

        public init(metricType: Int32? = nil, product: Int32? = nil, service: Int32? = nil) {
            self.metricType = metricType
            self.product = product
            self.service = service
        }
    }
}
