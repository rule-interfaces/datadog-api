import Datadog_Contracts_1
import Datadog_Contracts_10
import Datadog_Contracts_11
import Datadog_Contracts_12
import Datadog_Contracts_13
import Datadog_Contracts_14
import Datadog_Contracts_15
import Datadog_Contracts_2
import Datadog_Contracts_3
import Datadog_Contracts_4
import Datadog_Contracts_5
import Datadog_Contracts_6
import Datadog_Contracts_7
import Datadog_Contracts_8
import Datadog_Contracts_9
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
