public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scorecard: Scorecard.Interface, Sendable {
        public protocol Interface {
            var campaigns: DatadogContracts18.V2.Scorecard.Campaigns { get }
            var outcomes: DatadogContracts18.V2.Scorecard.Outcomes { get }
            var rules: DatadogContracts18.V2.Scorecard.Rules { get }
            var scorecards: DatadogContracts18.V2.Scorecard.Scorecards { get }
            var scores: DatadogContracts18.V2.Scorecard.Scores { get }
        }
    }
}

extension DatadogContracts18.V2.Scorecard: HTTP.Interface {}
