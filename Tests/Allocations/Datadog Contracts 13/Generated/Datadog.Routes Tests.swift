#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_13
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts13.V2.Integrations.Cloudflare.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.List.route) }
            Self.record("DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Create.route) }
            Self.record("DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Get.route) }
            Self.record("DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Update.route) }
            Self.record("DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Cloudflare.Accounts.Delete.route) }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.List.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Create.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Get.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Update.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Resources.Delete.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Get.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.ConfluentCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.List.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Create.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Get.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Update.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Services.Delete.route)
            }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.List.route) }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Create.route) }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Get.route) }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Update.route) }
            Self.record("DatadogContracts13.V2.Integrations.Fastly.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Fastly.Accounts.Delete.route) }
            Self.record("DatadogContracts13.V2.Integrations.Okta.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Okta.Accounts.List.route) }
            Self.record("DatadogContracts13.V2.Integrations.Okta.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Okta.Accounts.Create.route) }
            Self.record("DatadogContracts13.V2.Integrations.Okta.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Okta.Accounts.Get.route) }
            Self.record("DatadogContracts13.V2.Integrations.Okta.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Okta.Accounts.Update.route) }
            Self.record("DatadogContracts13.V2.Integrations.Okta.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.Okta.Accounts.Delete.route) }
            Self.record("DatadogContracts13.V2.Integrations.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.Integrations.List.route) }
            Self.record("DatadogContracts13.V2.IpAllowlist.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.IpAllowlist.Get.route) }
            Self.record("DatadogContracts13.V2.IpAllowlist.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.IpAllowlist.Update.route) }
            Self.record("DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.List.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Get.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueId.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueId.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueIdInteractionId.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.GetQueueIdInteractionId.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.Run.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Run.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.Run.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Run.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Get.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Replace.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Create.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Update.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Delete.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Delete.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experimentation.Analytics.Create.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experimentation.Search.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.Run.route", expected: 2) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experimentation.SimpleSearch.Run.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.Delete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.Delete.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.Events.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.Events.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Create.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.Events.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Experiments.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Experiments.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Integrations.Accounts.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Integrations.Models.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Integrations.Models.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Integrations.Inference.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Integrations.Inference.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Projects.Delete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Projects.Delete.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Projects.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Projects.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Projects.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Projects.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Projects.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Projects.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Create.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Get.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Update.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Versions.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Prompts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Prompts.Delete.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Spans.Events.Search.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Spans.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Spans.Events.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryClusteredPoints.List.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Latest.Get.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Replace.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryConfigs.Delete.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Get.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Status.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Create.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryRuns.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTemplates.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTemplates.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.WithClusterPoints.List.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.TopicDiscoveryTopics.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Delete.Run.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Delete.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Lock.Update.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Unlock.Update.route)
            }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Get.route", expected: 5) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.DraftState.Get.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Export.Run.route", expected: 5) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Export.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Delete.Run.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Delete.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Records.List.route", expected: 5) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Create.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Update.route", expected: 5) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Records.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Versions.List.route", expected: 5) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Versions.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.List.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Create.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Create.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Update.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Update.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.BatchUpdate.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.BatchUpdate.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Clone.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Clone.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V1.Datasets.Restore.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V1.Datasets.Restore.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V2.Experiments.Events.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V2.Experiments.Events.List.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.Run.route", expected: 4) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V2.Datasets.Records.Upload.Run.route) }
            Self.record("DatadogContracts13.V2.LlmObs.V3.Experiments.Events.List.route", expected: 3) { Benchmark.consume(DatadogContracts13.V2.LlmObs.V3.Experiments.Events.List.route) }
        }
    }
#endif
