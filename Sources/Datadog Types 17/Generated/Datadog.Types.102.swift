public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsTrafficSummaryV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ExperimentsTrafficSummaryV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsTrafficSummaryV2DTODataAttributes?

        public init(id: String, attributes: Datadog.ExperimentsTrafficSummaryV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .trafficSummary
        }

        private init(id: String, type: Datadog.ExperimentsTrafficSummaryV2DTOData.TypeValue, attributes: Datadog.ExperimentsTrafficSummaryV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsTrafficSummaryV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsTrafficSummaryV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trafficSummary = "traffic-summary"
    }
}
