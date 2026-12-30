public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum.Query {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insight: Insight.Interface, Sendable {
        public protocol Interface {
            var aggregatedLongTasks: DatadogContracts18.V2.Rum.Query.Insight.AggregatedLongTasks { get }
            var aggregatedWaterfall: DatadogContracts18.V2.Rum.Query.Insight.AggregatedWaterfall { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Query.Insight: HTTP.Interface {}
