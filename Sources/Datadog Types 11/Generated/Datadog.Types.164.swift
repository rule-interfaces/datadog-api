public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkEndpointConfigGroup: Hashable, Sendable, JSON.Coded {
        public var role: Datadog.GpuBenchmarkEndpointConfigGroup.Role
        public var settings: [Datadog.GpuBenchmarkEndpointConfigSetting]
        public var blockSize: Int32?
        public var dataParallel: Int32?
        public var expertParallel: Int32?
        public var gpuMemoryUtilization: Double?
        public var gpuModel: String?
        public var gpusPerReplica: Int32?
        public var image: String?
        public var instanceType: String?
        public var kvCacheDtype: String?
        public var kvCacheSizeTokens: Int64?
        public var kvOffloading: String?
        public var maxBatchedTokens: Int32?
        public var maxModelLen: Int32?
        public var maxNumSeqs: Int32?
        public var pipelineParallel: Int32?
        public var prefixCaching: Bool?
        public var quantization: String?
        public var replicas: Int32?
        public var speculativeDecoding: String?
        public var tensorParallel: Int32?

        public init(
            role: Datadog.GpuBenchmarkEndpointConfigGroup.Role,
            settings: [Datadog.GpuBenchmarkEndpointConfigSetting],
            blockSize: Int32? = nil,
            dataParallel: Int32? = nil,
            expertParallel: Int32? = nil,
            gpuMemoryUtilization: Double? = nil,
            gpuModel: String? = nil,
            gpusPerReplica: Int32? = nil,
            image: String? = nil,
            instanceType: String? = nil,
            kvCacheDtype: String? = nil,
            kvCacheSizeTokens: Int64? = nil,
            kvOffloading: String? = nil,
            maxBatchedTokens: Int32? = nil,
            maxModelLen: Int32? = nil,
            maxNumSeqs: Int32? = nil,
            pipelineParallel: Int32? = nil,
            prefixCaching: Bool? = nil,
            quantization: String? = nil,
            replicas: Int32? = nil,
            speculativeDecoding: String? = nil,
            tensorParallel: Int32? = nil
        ) {
            self.role = role
            self.settings = settings
            self.blockSize = blockSize
            self.dataParallel = dataParallel
            self.expertParallel = expertParallel
            self.gpuMemoryUtilization = gpuMemoryUtilization
            self.gpuModel = gpuModel
            self.gpusPerReplica = gpusPerReplica
            self.image = image
            self.instanceType = instanceType
            self.kvCacheDtype = kvCacheDtype
            self.kvCacheSizeTokens = kvCacheSizeTokens
            self.kvOffloading = kvOffloading
            self.maxBatchedTokens = maxBatchedTokens
            self.maxModelLen = maxModelLen
            self.maxNumSeqs = maxNumSeqs
            self.pipelineParallel = pipelineParallel
            self.prefixCaching = prefixCaching
            self.quantization = quantization
            self.replicas = replicas
            self.speculativeDecoding = speculativeDecoding
            self.tensorParallel = tensorParallel
        }
    }
}

extension Datadog.GpuBenchmarkEndpointConfigGroup.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aggregated": .aggregated
            case "prefill": .prefill
            case "decode": .decode
            case "frontend": .frontend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aggregated: "aggregated"
        case .prefill: "prefill"
        case .decode: "decode"
        case .frontend: "frontend"
        case .other(let value): value
        }
    }
}

extension Datadog.GpuBenchmarkEndpointConfigGroup {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aggregated
        case prefill
        case decode
        case frontend
        case other(String)
    }
}
