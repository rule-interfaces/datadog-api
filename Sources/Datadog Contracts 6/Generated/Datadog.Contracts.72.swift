public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Csm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Onboarding: Onboarding.Interface, Sendable {
        public protocol Interface {
            var agents: DatadogContracts6.V2.Csm.Onboarding.Agents { get }
            var coverageAnalysis: DatadogContracts6.V2.Csm.Onboarding.CoverageAnalysis { get }
            var serverless: DatadogContracts6.V2.Csm.Onboarding.Serverless { get }
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding: HTTP.Interface {}
