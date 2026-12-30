public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2DetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentV2Detail

        public init(data: Datadog.FleetDeploymentV2Detail) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderItemsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FolderItemData]

        public init(data: [Datadog.FolderItemData]) {
            self.data = data
        }
    }
}
