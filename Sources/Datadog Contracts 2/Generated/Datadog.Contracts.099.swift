public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Csm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Onboarding: Onboarding.Interface, Sendable {
        public protocol Interface {
            var agents: DatadogContracts2.V2.Csm.Onboarding.Agents { get }
            var coverageAnalysis: DatadogContracts2.V2.Csm.Onboarding.CoverageAnalysis { get }
            var serverless: DatadogContracts2.V2.Csm.Onboarding.Serverless { get }
        }
    }
}

extension DatadogContracts2.V2.Csm.Onboarding: HTTP.Interface {}
