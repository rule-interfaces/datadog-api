public import Datadog_Contracts_10
public import Datadog_Contracts_11
public import Datadog_Contracts_12
public import Datadog_Contracts_13
public import Datadog_Contracts_14
public import Datadog_Contracts_15
public import Datadog_Contracts_16
public import Datadog_Contracts_17
public import Datadog_Contracts_18
public import Datadog_Contracts_19
public import Datadog_Contracts_20
public import Datadog_Contracts_21
public import Datadog_Contracts_22
public import Datadog_Contracts_23
public import Datadog_Contracts_24
public import Datadog_Contracts_25
public import Datadog_Contracts_3
public import Datadog_Contracts_4
public import Datadog_Contracts_5
public import Datadog_Contracts_6
public import Datadog_Contracts_7
public import Datadog_Contracts_8
public import Datadog_Contracts_9
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var unstable: DatadogContracts.API.Unstable { get }
            var v2: DatadogContracts.API.V2 { get }
            var ipRanges: DatadogContracts.API.IpRanges { get }
            var v1: DatadogContracts.API.V1 { get }
        }
    }
}

extension DatadogContracts.API: HTTP.Interface {}
