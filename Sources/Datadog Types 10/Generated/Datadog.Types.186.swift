public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var deviceType: String?
        public var integration: String?
        public var interfaceStatuses: Datadog.DeviceAttributesInterfaceStatuses?
        public var ipAddress: String?
        public var location: String?
        public var model: String?
        public var name: String?
        public var osHostname: String?
        public var osName: String?
        public var osVersion: String?
        public var pingStatus: String?
        public var productName: String?
        public var serialNumber: String?
        public var status: String?
        public var subnet: String?
        public var sysObjectId: String?
        public var tags: [String]?
        public var vendor: String?
        public var version: String?

        public init(
            description: String? = nil,
            deviceType: String? = nil,
            integration: String? = nil,
            interfaceStatuses: Datadog.DeviceAttributesInterfaceStatuses? = nil,
            ipAddress: String? = nil,
            location: String? = nil,
            model: String? = nil,
            name: String? = nil,
            osHostname: String? = nil,
            osName: String? = nil,
            osVersion: String? = nil,
            pingStatus: String? = nil,
            productName: String? = nil,
            serialNumber: String? = nil,
            status: String? = nil,
            subnet: String? = nil,
            sysObjectId: String? = nil,
            tags: [String]? = nil,
            vendor: String? = nil,
            version: String? = nil
        ) {
            self.description = description
            self.deviceType = deviceType
            self.integration = integration
            self.interfaceStatuses = interfaceStatuses
            self.ipAddress = ipAddress
            self.location = location
            self.model = model
            self.name = name
            self.osHostname = osHostname
            self.osName = osName
            self.osVersion = osVersion
            self.pingStatus = pingStatus
            self.productName = productName
            self.serialNumber = serialNumber
            self.status = status
            self.subnet = subnet
            self.sysObjectId = sysObjectId
            self.tags = tags
            self.vendor = vendor
            self.version = version
        }
    }
}
