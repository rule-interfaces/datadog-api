public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Csm.Onboarding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Serverless: Serverless.Interface, Sendable {
        public protocol Interface {
            var agents: DatadogContracts6.V2.Csm.Onboarding.Serverless.Agents { get }
        }
    }
}

extension DatadogContracts6.V2.Csm.Onboarding.Serverless: HTTP.Interface {}
