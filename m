Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC09606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 12:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eYV39xDA;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Vf/uct3B;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OopXhexQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B043F80E25;
	Tue, 22 Dec 2026 12:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WF7KzgAUhr0q; Tue, 22 Dec 2026 12:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A4F0D80DF4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797943732;
	b=C85l+UzKzdPotwG3hqNGRNPB+fvhB47L6K+ZFlM5MX79ibM6Cq6yZT9oiSM2DZhCfa8K
	 0MBbgib0EmRf2+xR4Gg+9Tv2XvsEA6BFM/+0UAHMb29/VwHWVeu0jpVv1WNRop22AgS4c
	 GMFC/csutikicq3st2Kmw4oWGS3r5stwoUF1TIKyrBgy0Ijn0slA4dUsRBTlhckp+35yT
	 tLxcqJNW2G0+2k1qMqDdxmVf2BrqbdxUclm1ILEOz22aerHxDuHHfQvqQyZR2VDrQtljL
	 wUnPGbaesYfpFgJn6jYhFclYWPtwZLRphX0laBA74m6OVJ45p1BlY86vufWPH0YYXJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797943732;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Yg/DI7YnPdlQh9mBVvm0uJ+2JabVNjJF2I4VQ1h8/m4=;
	b=pBb4O4F0lwvxp1CQyXzdz9A0UcAIikjxML6mOIF5ciYPS4UFKjZo4NpTzgJu/+x8wNRx
	 SVS+a4cVgm5K7FpwTGHXplb5llUf/0LHv/s8KG1F3eQyQh8L37EYNBuczfvrVvJ93zWGg
	 F+2JnDW7iqunjKw/2RKaG1n6+ShtuKB3agDVQoHVehHxzjeXCvCf/BYeywWx2728uuzsf
	 cF9ZillyWr1FugifjIHMy8kMyzWG01N1xynxn4hEc9tb2iSFYtA08zUvsjIk4ChRNTaqd
	 HgEykefP75FbzX5ua2UFUz0TVcfARcyQmc+SIa+NRPvZX9Kleva6oUCun9DKwDdHprQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797943732;
	bh=Yg/DI7YnPdlQh9mBVvm0uJ+2JabVNjJF2I4VQ1h8/m4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eYV39xDAUnXvpO6WfTEPfjAmfhIrIgtwh/k/3Jo6rVKQeb0PZiVRTg68cdk4afchY
	 YIWToa4pgHRmCWPxr8OEsPV6QD4d1iT8dB6EkiBWM/1A0zLUxVGkpDZ1EOZxncj2oH
	 eDnL1EHlJ5Ns4HGsKZXSPVedHF4RV9JC91siQEkpI2hBBZ4/8ohwAKcl6nhmxiR30C
	 ybiJAWBSee5weyaXVQkMqaIaGA2Je977IE2dL9ka9YM7VLq+U7S5wNxSnYZFShQAqM
	 zraTlQWhed6OuoxRvHfIaMR6m6mMCrFZWHj4zqLkwJAxPuT733j+ISpU0mllRHGA2k
	 WPHGHGQVOjnhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A4F0D80DF4;
	Tue, 22 Dec 2026 12:48:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E0C7535E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C6EEB4046C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKQHf4xUND-6 for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 12:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D08A540435
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=Vf/uct3B; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=OopXhexQ
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D08A540435
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 12:48:48 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BMCaDI83603573;
 Tue, 22 Dec 2026 06:48:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=Yg/DI7YnPdlQh9mBVvm0uJ+2JabVNjJF2I4VQ1h8/
 m4=; b=Vf/uct3BT/u4rt2C3xqRE9GhQ71DCO94oBJ52dbvEfzLKsQMI9Iz6Yhiv
 qSy8CwbsyaSnU2Yt/tAjdk9032YrN5lqr7pxpiY6kpwBewhVg4exJjrlK3L4U24g
 ikBFtqDT0lHVwYupA+bALJOQb+mlSyDAUMUPoEFM7R4mUY+AdwHZ/OO0YzAAczPs
 CSfqlwfLNiIvLHJAws0gZ25N1sIBqWJOq8Rt87OgPnrhx93X2VPgfelzkhY2AXg/
 +LQG8TCmKy7U/bhhnZ8eqhw0PCWxpUvIdrML9OW5EElashSEesQ2zM3aCN66Nept
 roP/7WNsAeGlZ5F5O4W5dYJpnf3wA==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010043.outbound.protection.outlook.com [52.101.56.43])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jqmvjs9up-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 22 Dec 2026 06:48:46 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Yg/DI7YnPdlQh9mBVvm0uJ+2JabVNjJF2I4VQ1h8/m4=;
 b=OopXhexQze/WJWCsSOi6eGvuTNT7aP6sKNf/OyDdKKKajjtHpKOLLKb2xqDxRJM1EIIRt2TZI0lfECp2HQ0t1jkQ0sC65/AgTDvTUcbCdQC3dMMEKcqA7AjkTmR/0XPGl/htQDxxnAV1Kc1yIJn5m1iNQjKcZTCzr002TK5nHxE=
Received: from BL1PR13CA0153.namprd13.prod.outlook.com (2603:10b6:208:2bd::8)
 by LV8PR10MB7944.namprd10.prod.outlook.com (2603:10b6:408:208::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:48:42 +0000
Received: from IA0PEPF00000045.namprd04.prod.outlook.com
 (2603:10b6:208:2bd:cafe::49) by BL1PR13CA0153.outlook.office365.com
 (2603:10b6:208:2bd::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 12:48:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF00000045.mail.protection.outlook.com (10.167.249.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 12:48:40 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:48:02 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 22 Dec
 2026 06:48:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 22 Dec 2026 06:48:01 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BMClu0U3099977;
 Tue, 22 Dec 2026 06:47:59 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <neil.armstrong@linaro.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH 1/2] pci_endpoint: pci_cdns_ti_ep: Enable PCIe Endpoint mode
 in AM68 SoC
Date: Tue, 22 Dec 2026 18:17:54 +0530
Message-ID: <20261222124755.2395174-2-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222124755.2395174-1-a-garg7@ti.com>
References: <20261222124755.2395174-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000045:EE_|LV8PR10MB7944:EE_
X-MS-Office365-Filtering-Correlation-Id: bba8a295-83a8-42a2-1b05-08df6029e7bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|10067099003|261009223027099003|261021121427099003|18002099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info: 7pT/eg08oDOGFWz8tXB6NRnbHH1bmgFEvy/f+vqy1pSNiX30zYj1isADsLER6GkRt0vlwsVfA8+JCMCxauCIwi6GcUGqPhnB/7LDLYpmK6zXqgxHnLhdMisUXApdyM9ecYp41aD1+7T6FY+TP8kvjAp26lESAG0V1H77kucDjdheGWeFM71UEVY6dua15jOyj1z1KryCtfpo/uUzL0ISkOG+hpuxhgqQwFLQbUGFq0XZstLx0x13GzoNu90BnHeLYuN4UH7fAFf2vmIIpvWsqv8KAlYf6k1APLzEdm+LfOaGAjoEbq6MWAQWDiUsNs08cIWWwObiSqoSOx4b36Xl7PRF1vh2iDQ2nmxcPwa9TM3ZFqXBA+PnVGsSGeVLyMYqYq3iUSZFjShd6+vU043KAF5R1wpNWjNiq0o+u2ihqD1uXMUXQAELTldZPjGlwKAnR1m93pl8qx8gX3GKoe0FXRZP9f7r7AbClibi7HH/LmWcHnahRNZkqRUsKlC+TVT6+5mx1zEnZ4HatZQmccLZvApTVIwW0OtxAEc8S3hbcJoOlR307pebDSnBWcG02Hasxghe6sGP0v+GsollaLr9qsLQnoxVLSW+LSMK/K4X1bapiAc3tJHX9zumdrw6flboyj0hnDgObzRnnsmXgmwkdCRxj/WZ3kJcuiEbqv8nkKRgcYBwLZegIr61ufd3Sv1gt8tgGnAew0seFqG3rdPPVQ==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(18002099003)(261102123227099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YZCoJ1BSgo7S9boWpmXGyh1djy5ojw+l9ScMSS3EFvvUIlmdVItqW6My25tqGN+7U3ef+egCNMW+1P/wK4PY8Y59u79GyWTh67gvxIngxHVxgJTfc9+cD0ZBiKHfqUy2/CWWKoFMql/bu57U7LNtrfLBuUz4Kod5HzJoupweD1LOWQxwGT57xlNvqtmH8d43jr7GyicKY+k6Bcs4D4j+lolOV3tHO63bTPhRKSLRcOnr8FiNBC2cY0y8zTjxWkwxh9ITcDGiDA5WPYu7uCkbSzk9dD/DsbzOBYXsAqs81cxR10vwUUvCPZyfKbYpzEVxGWlpxh1fTFsxbimfpnBWRRF1zrRcJw6SqVUOaPvLGkaaMx/US94l6wpuLHhyNyQGhByMxB2+jfrej/0ZPglqPrLavNAqmiI6+dUY/ExFZjhhIHRkGYMY8VRZQuzhid1C
X-Exchange-RoutingPolicyChecked: hHD5lzOv5w0RlNPM1NWCpSm5crH0LP2m3sjdmSNsKQytPo1AHSU1fu592L6I80Z0kc3pI0TC5MoS860LNjv5M2zeiN4k6sSBQTi9fiJGeEewVOho2OajiMdI/WtzQvtCRPwDDtOQbNstJxlyEiOAvMew+g4LQKKEgFGLoQSFTS91+DhLgthWo2WJjpqrNAvU7MfM8GDQ/W5fOFxLshqoja3alIY3jsJvN3cne+CGF1VZh75kCBPwTf6/tVwaVsSxo2nfIR0Zm/Ks9l/v9hk+MOGhIz6N+pP/T8IFxzL39kcUbSJf5ryyaSCj7Y9Whos3rMQsqy0rX2gtI0jQZxX0VQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:48:40.6382 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bba8a295-83a8-42a2-1b05-08df6029e7bb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000045.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7944
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXwafyIh5ur7Mb
 2UBIrdYl2wrUcGmInNaB3brO2gwXJX0kysWuD2KmN9vh3ulosl5eHSY6MkxYk7UbidSs/W2UPTF
 NPOxGtFvj6g4SgI8WrwxxfotJRnrB+g=
X-Authority-Analysis: v=2.4 cv=YLIKWhGx c=1 sm=1 tr=0 ts=6b2a71ae cx=c_pps
 a=vO6zNWk7R+xgFy8KGItNOQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=sozttTNsAAAA:8 a=EccrYtRewiDmVj5U3FAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzNCBTYWx0ZWRfXyaEndgTYBzdp
 Uw5kNt8uA0uOn8eldNDinOGrpfKWrnVI+Dl2EqMCz4NNXXcobdM3GuKbgID0OGfI4bj1qWUwvJi
 JquWO2dBNy+4a/pvL3G4imKvS+Y6i3I0eNeux8qw4oMLlVuUPIq1a0vwyqbTwc/d4hfPFiMMoaK
 s5WsQdXRMs1BejmbOgXr3VResSiduKy1zHPMD55g74gs40vIGVD8RLYWYXSoBaoV8lI1rubDFbx
 /skj+tOXHl2tv0KBOCdJardUlA3abJFRkGWC8Hj6bgwY4nRUyViHSjU5QM0eNwQzFgEjutEucfq
 NbmmP7K8pyYcYCqiPxhIdGiMNo4/ei5qZeSt2DlUvsIqWhp+V+nMbschXdCDLV9HLw9aasVqcjF
 B+o/bfeW8Itw4MuJgQTjuiqDBLU5HkLQF/9/YlHgyeulAfGitD4iHu5SKLju2MlqqEE8qU+RVpA
 OzbA/T3y0fvKpq+modw==
X-Proofpoint-ORIG-GUID: XLfXRS9htAsLbw5oCI9LZGy5OpXnQE2z
X-Proofpoint-GUID: XLfXRS9htAsLbw5oCI9LZGy5OpXnQE2z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 bulkscore=0
 suspectscore=0 malwarescore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220034
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI's AM68 SoC has single instance of PCIe Controller namely PCIe1, which
is Cadence PCIe Controller. Add support to configure PCIe1 in Endpoint
mode of operation.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 drivers/pci_endpoint/pcie_cdns_ti_ep.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci_endpoint/pcie_cdns_ti_ep.c b/drivers/pci_endpoint/pcie_cdns_ti_ep.c
index 021bd73a3835..b4973b9145e5 100644
--- a/drivers/pci_endpoint/pcie_cdns_ti_ep.c
+++ b/drivers/pci_endpoint/pcie_cdns_ti_ep.c
@@ -402,6 +402,10 @@ static const struct pcie_cdns_ti_ep_data j784s4_pcie_ep_data = {
 	.max_lanes = 4,
 };
 
+static const struct pcie_cdns_ti_ep_data j721e_pcie_ep_data = {
+	.max_lanes = 2,
+};
+
 static const struct udevice_id pcie_cdns_ti_ep_ids[] = {
 	{
 		.compatible = "ti,am64-pcie-ep",
@@ -411,6 +415,10 @@ static const struct udevice_id pcie_cdns_ti_ep_ids[] = {
 		.compatible = "ti,j784s4-pcie-ep",
 		.data = (ulong)&j784s4_pcie_ep_data,
 	},
+	{
+		.compatible = "ti,j721e-pcie-ep",
+		.data = (ulong)&j721e_pcie_ep_data,
+	},
 	{},
 };
 
-- 
2.34.1

