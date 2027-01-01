public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiMultistep: ApiMultistep.Interface, Sendable {
        public protocol Interface {
            var subtests: DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics.ApiMultistep: HTTP.Interface {}
