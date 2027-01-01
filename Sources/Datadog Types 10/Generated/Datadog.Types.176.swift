public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceBaseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var agentKey: String?
        public var agentVersion: String?
        public var batteryCritical: Bool?
        public var batteryMaxCapacityPct: Int64?
        public var cpuCores: Int64?
        public var cpuLogicalProcessors: Int64?
        public var cpuModel: String?
        public var cpuUsage: Double?
        public var diskUsage: Double?
        public var employee: Datadog.DeviceEmployee?
        public var geoIp: Datadog.DeviceGeoIP?
        public var ipAddress: String?
        public var issues: [String]?
        public var kernelName: String?
        public var lastReboot: String?
        public var lastSeen: String?
        public var manufacturer: String?
        public var memUsage: Double?
        public var memoryTotalKb: Int64?
        public var modelName: String?
        public var modelNumber: String?
        public var os: String?
        public var osVersion: String?
        public var resourceId: String?
        public var serialNumber: String?
        public var status: Datadog.DeviceBaseDataAttributes.Status?
        public var type: String?
        public var uptime: Double?
        public var wlanBssid: String?
        public var wlanRssi: Double?
        public var wlanSsid: String?

        @inline(never)
        public init(
            agentKey: String? = nil,
            agentVersion: String? = nil,
            batteryCritical: Bool? = nil,
            batteryMaxCapacityPct: Int64? = nil,
            cpuCores: Int64? = nil,
            cpuLogicalProcessors: Int64? = nil,
            cpuModel: String? = nil,
            cpuUsage: Double? = nil,
            diskUsage: Double? = nil,
            employee: Datadog.DeviceEmployee? = nil,
            geoIp: Datadog.DeviceGeoIP? = nil,
            ipAddress: String? = nil,
            issues: [String]? = nil,
            kernelName: String? = nil,
            lastReboot: String? = nil,
            lastSeen: String? = nil,
            manufacturer: String? = nil,
            memUsage: Double? = nil,
            memoryTotalKb: Int64? = nil,
            modelName: String? = nil,
            modelNumber: String? = nil,
            os: String? = nil,
            osVersion: String? = nil,
            resourceId: String? = nil,
            serialNumber: String? = nil,
            status: Datadog.DeviceBaseDataAttributes.Status? = nil,
            type: String? = nil,
            uptime: Double? = nil,
            wlanBssid: String? = nil,
            wlanRssi: Double? = nil,
            wlanSsid: String? = nil
        ) {
            self.agentKey = agentKey
            self.agentVersion = agentVersion
            self.batteryCritical = batteryCritical
            self.batteryMaxCapacityPct = batteryMaxCapacityPct
            self.cpuCores = cpuCores
            self.cpuLogicalProcessors = cpuLogicalProcessors
            self.cpuModel = cpuModel
            self.cpuUsage = cpuUsage
            self.diskUsage = diskUsage
            self.employee = employee
            self.geoIp = geoIp
            self.ipAddress = ipAddress
            self.issues = issues
            self.kernelName = kernelName
            self.lastReboot = lastReboot
            self.lastSeen = lastSeen
            self.manufacturer = manufacturer
            self.memUsage = memUsage
            self.memoryTotalKb = memoryTotalKb
            self.modelName = modelName
            self.modelNumber = modelNumber
            self.os = os
            self.osVersion = osVersion
            self.resourceId = resourceId
            self.serialNumber = serialNumber
            self.status = status
            self.type = type
            self.uptime = uptime
            self.wlanBssid = wlanBssid
            self.wlanRssi = wlanRssi
            self.wlanSsid = wlanSsid
        }
    }
}

extension Datadog.DeviceBaseDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "healthy": .healthy
            case "degraded": .degraded
            case "critical": .critical
            case "inactive": .inactive
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthy: "healthy"
        case .degraded: "degraded"
        case .critical: "critical"
        case .inactive: "inactive"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.DeviceBaseDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case degraded
        case critical
        case inactive
        case unknown
        case other(String)
    }
}
