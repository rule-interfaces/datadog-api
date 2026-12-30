public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CommitmentsListItem: Hashable, Sendable, JSON.Coded {
        indirect case commitmentsAwsEc2RiCommitment(Datadog.CommitmentsAwsEC2RICommitment)
        indirect case commitmentsAwsRdsriCommitment(Datadog.CommitmentsAwsRDSRICommitment)
        indirect case commitmentsAwsElasticacheRiCommitment(Datadog.CommitmentsAwsElasticacheRICommitment)
        indirect case commitmentsAwsSpCommitment(Datadog.CommitmentsAwsSPCommitment)
        indirect case commitmentsAzureVmriCommitment(Datadog.CommitmentsAzureVMRICommitment)
        indirect case commitmentsAzureComputeSpCommitment(Datadog.CommitmentsAzureComputeSPCommitment)
        indirect case commitmentsAzurePrePurchasePlanCommitment(Datadog.CommitmentsAzurePrePurchasePlanCommitment)
        indirect case commitmentsGcpFlexCudCommitment(Datadog.CommitmentsGcpFlexCUDCommitment)
        case other(JSON)
    }
}

extension Datadog.CommitmentsListItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["commitment_id", "instance_type", "offering_class", "operating_system", "purchase_option", "region"]) {
                    return .commitmentsAwsEc2RiCommitment(try Datadog.CommitmentsAwsEC2RICommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["benefit_name", "commitment_id", "instance_type", "meter_sub_category", "region", "status"]) {
                    return .commitmentsAzureVmriCommitment(try Datadog.CommitmentsAzureVMRICommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["commitment_id", "database_engine", "instance_type", "purchase_option", "region"]) {
                    return .commitmentsAwsRdsriCommitment(try Datadog.CommitmentsAwsRDSRICommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["cache_engine", "commitment_id", "instance_type", "purchase_option", "region"]) {
                    return .commitmentsAwsElasticacheRiCommitment(try Datadog.CommitmentsAwsElasticacheRICommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["commitment_id", "purchase_option", "savings_plan_type"]) {
                    return .commitmentsAwsSpCommitment(try Datadog.CommitmentsAwsSPCommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["benefit_name", "commitment_id", "status"]) {
                    return .commitmentsAzureComputeSpCommitment(try Datadog.CommitmentsAzureComputeSPCommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["commitment_id", "name", "type"]) {
                    return .commitmentsAzurePrePurchasePlanCommitment(try Datadog.CommitmentsAzurePrePurchasePlanCommitment.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["commitment_id"]) { return .commitmentsGcpFlexCudCommitment(try Datadog.CommitmentsGcpFlexCUDCommitment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commitmentsAwsEc2RiCommitment(let value): try Datadog.CommitmentsAwsEC2RICommitment.coder.json(value)
                case .commitmentsAwsRdsriCommitment(let value): try Datadog.CommitmentsAwsRDSRICommitment.coder.json(value)
                case .commitmentsAwsElasticacheRiCommitment(let value): try Datadog.CommitmentsAwsElasticacheRICommitment.coder.json(value)
                case .commitmentsAwsSpCommitment(let value): try Datadog.CommitmentsAwsSPCommitment.coder.json(value)
                case .commitmentsAzureVmriCommitment(let value): try Datadog.CommitmentsAzureVMRICommitment.coder.json(value)
                case .commitmentsAzureComputeSpCommitment(let value): try Datadog.CommitmentsAzureComputeSPCommitment.coder.json(value)
                case .commitmentsAzurePrePurchasePlanCommitment(let value): try Datadog.CommitmentsAzurePrePurchasePlanCommitment.coder.json(value)
                case .commitmentsGcpFlexCudCommitment(let value): try Datadog.CommitmentsGcpFlexCUDCommitment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
