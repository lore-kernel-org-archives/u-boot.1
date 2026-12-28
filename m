Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56757606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 05:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IGtEyBTs;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MhWBfThr;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lubnta4B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A888808C6;
	Mon, 28 Dec 2026 05:28:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Us9p6PpZU3V; Mon, 28 Dec 2026 05:28:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 642BE808C8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798435738;
	b=cUJLad9yAu1Ni+c3zjewLXUCh2JITMHKDKMkKbGlprI/5SLg6GhJd9UnqUpNOs2K8YC4
	 cBC+CmPygZ8Qpf/vzEWDh/JJe8yqTgXiESLulEPUCQVCZ5ZqcUNBxhx2R5YnSB44RQX6S
	 2iZk9P5kR+UmSMTnRD7PcaPMbNXvFe350llHS0rJ1I0bCTVtcNDDdtoIgjmVkvFdBpci/
	 AL1D5jBUUHYoKu5opY0D5RMRUFfMm7hK1HffDDCDmrmkf74ygZrEMe13ViwR79Vp+GmMd
	 P0rjw/tzhVTAtRa0HARG0w571Fgr+1uPPg/g9clG7ffBLMs9SkEkN8xVzzwBjAb8jDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798435738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/WEBm3JH0mW+30R7bozafT2oJ889KGUeVr/JvCL9GBo=;
	b=KXSH7ytRdU3ifXfLt09QiUpusGKz2aF7EocUQjKUMM/WV0Y1s8Z0ys4QIDm13H3fITOe
	 TKwQkgTyRVljAZ90Md+SAFMWZo63qF7H9mnp+UGbNdI91SlmD6gTnJFVl2FmSVPd+/4QR
	 Za601wnytu1uw9YugjAHbiSDdVfsFxovo1FkAg8JIwbAyE8o968xeV48dy38PyAqmpNR7
	 Y5LAR06uQ58msi9YWCOFCUMoTsP/faNhm+XxXiEVFAPzo7i+rvy1exgsalN3i4OFu0SNM
	 bczSaXz7uS1AT7cbPwoZ2wKT5Zgy0E+fri6lKs4wdmJPIdxTegrYyEHx67tTpgIPyfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798435738;
	bh=/WEBm3JH0mW+30R7bozafT2oJ889KGUeVr/JvCL9GBo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IGtEyBTslR/kxqxHdAtutQ+3Vdq9jEa3NK92Z11UGSlB1qpGOoPcj/s9MhyUbpDsr
	 IZCKbcNdbbMrgp8L3fGx5atWQsLEFaaqME+rSj2VdjVvpIyCF0W25LNiLJ/Zi1hgxn
	 dR+hkRhrdaUjCqd7N7MWe4DNLTSGxZWVfcLx8IMoZviffsC/bO5TvRLpp14Z11ADtd
	 zfQhrNYLC5O7aqv3+VuNxnR7lIfc6OdaD6MC9FONk2a3BvctzZjgG782iDLUedPZq3
	 4l9JgcjbTrD0Qa19sHKDa4048CpjqjB6T5iC4MMS3MbPrW+zxvZQEUyF78isrs4iZq
	 E8DbMQKx4L6Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 642BE808C8;
	Mon, 28 Dec 2026 05:28:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 99ED249E
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F4A760613
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fDz4YS3ACXOO for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 05:28:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 95FD6605EE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MhWBfThr; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=lubnta4B
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 95FD6605EE
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 05:28:56 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BS3oG7U1876005;
 Sun, 27 Dec 2026 23:28:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=/WEBm3JH0mW+30R7bozafT2oJ889KGUeVr/JvCL9G
 Bo=; b=MhWBfThrlLnxNrUy52qiQXgUytT1RZiCbVNSbuPlkItDF37Tdyy7y468t
 KZ0XoT3+EnB6/P8IKqJmWfufLhGomJvSbNznBKA2Qe+vfcqFe0LG57eF7hWe72Bw
 9ckd+4+0XxwE6YsmqEoZU9ugP4WGmXUGTIwedvGMiJR+aDk/mqGRlviVQ1gVUstA
 IhUWQC9zLlkNdnO8BM0BWbyJNSyMxDXWefNz+xpnZeod7GHCZMdrF00iEXPk7BcE
 DPIFD110U+vmBCSJOAgBmrcsT8USDGUFtZIs9cxEkmZXjXj3MRFWn/IPOTL5G0op
 bHkMI7XegQAjoUYFh4uR8CUTYnE4Q==
Received: from ph0pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11011069.outbound.protection.outlook.com [40.107.208.69])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jtyfr34p7-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sun, 27 Dec 2026 23:28:54 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/WEBm3JH0mW+30R7bozafT2oJ889KGUeVr/JvCL9GBo=;
 b=lubnta4B/PMVCaOxItondpTbmlSMpU19/ZqHeLMZTzz7DtKK/eswSqDtzC0JhxF0ZpeZ11j1Y1QYhDJ7r9xkNialhNB65EOQcWxFL+bGXZx4PE+vX3xhZCfY6Mhc1rXAuZeSFOdzsSFZ8gLNjjTBh3xN2PDIG/q/v1URM6ElMOE=
Received: from CY8PR10CA0009.namprd10.prod.outlook.com (2603:10b6:930:4f::20)
 by SA1PR10MB6494.namprd10.prod.outlook.com (2603:10b6:806:2b4::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 05:28:52 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:4f:cafe::97) by CY8PR10CA0009.outlook.office365.com
 (2603:10b6:930:4f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 05:28:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 05:28:51 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 23:28:36 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 27 Dec
 2026 23:28:36 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 27 Dec 2026 23:28:36 -0600
Received: from [10.249.128.25] ([10.249.128.25])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BS5SXee2278701;
 Sun, 27 Dec 2026 23:28:34 -0600
Message-ID: <ac48565f-4dba-4085-a99e-c630da4eea0c@ti.com>
Date: Mon, 28 Dec 2026 10:58:32 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] configs: am68_sk_a72_defconfig: Enable configs for
 PCIe Endpoint mode
To: Aksh Garg <a-garg7@ti.com>, <trini@konsulko.com>
CC: <m-chawdhry@ti.com>, <neil.armstrong@linaro.org>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
References: <20261222124755.2395174-1-a-garg7@ti.com>
 <20261222124755.2395174-3-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261222124755.2395174-3-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|SA1PR10MB6494:EE_
X-MS-Office365-Filtering-Correlation-Id: d1d29ed9-5e23-41bb-285c-08df64a374d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261021121427099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|261102123227099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: WmzvQukkbJ4du/0+GgSKOxfYO2P0skAIl4Z9k+xc2KmKo/ziFhI59/cHHFo5KvJ3Va+BZjGQvDvBUVP0YMsS2iRV3M11MiHpU5f9Sw5onZAFTIQYJyu3lbAYoyif9dlbhWLV/kmLh5XU/btn0F/t9R82bAvl5UdgOaZMbIQxJ9OajnJHakMzgsdWF/gexm/w9ooFh325g9XpjJI/Pdjv5jgxbvbVwOSNEg3aVaamCPlvFaiOIc6y20yQ8SP6T0ZL9kLIThp0guEI++hRYM19l0lykgEinQH59xliSMZccONf8xpu41J1rXRnKQtsJJjLuNgzobHl/reZEg18kP6c5Yhzn0XgvXDohZN6rQit8qwp7uoYdjmZTIe+X4cWf8dozBsuVrBsrukKrfIXuQSU7k1gN9pK/Z4xc09qmtHFWO9cAayHmNoeyA22Lst6N63gqmLzzJ6vypoluEzIz0I6mFGImCZ8hQhx9OZ07rnXZVzBPVfvk6hF2JCKvFtJlKT/xWXgXZPPrvyGLFLPg45eYY3M1NURH6hqGPEub9g0b3VjhFkMSfIuV3Qw/LWC8PSxqa+NCsZ+uMNfk4DB5AGAYUGUrG33O8uD/VjyQnOfU/OU5joVhz99BfYcW/qw7I/U0MJnXySXEPPI6j3eb1WybNG2p/t4eQoaoayMBAJHEoJkM7osPdiB82zTMZRw+5J7ekaAdD5FEokgjvuz6S4XwA==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(261102123227099003)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cCg0U58S0Qdk415pzACxUxUAh8mqzOcUibowpjHgUGkWEJbrPy5O5tYSKRapkzAOh7+HxnxwTrkTcBgL3iWD8cy/m69+6rkY/NClK4K/63/yLhTRW3rgb65XCLfIWLHedh0f6en8pNSDVSTjt7Z3SOzHxlT/ssNOT45kqZMgFzCaMYzmrfzr1zUTMlZbIy6SD4RMijP3OkBfCXMu55AR0G8+JD6HtNEQbAQHeUmelGt0fdpGv/07wZu1cTTTttjtyY6Bfsd5yeAMia4U/fVjOcwjeYxohuhOWCDRRsV2f72tu/GNvIb4MZrFBPjzv8XArZaRQRgFrxLxrqK3VqpQ6UqHFxKBjSx7IuKTp6Ltt+y77d/D8vbxDqSnBAdGHIUkhbxLJHAr6x3OIL1m0Gm6JHbGxqn1erCLTIM4G//RNdHo9SIFG/N17Hw0nGzTakpk
X-Exchange-RoutingPolicyChecked: giQV+eU+k3gsvYmwhlzoRybF6ldriSXigC06K11SYIX/sacN9xVIu5Sab6HtAPrphbgo2atEipswKzGFix0ZDz2t7gtYgxP5Hd9C5vdkG0044VH1p/N6WtvyZGUiLQmK/hatEbXaoV6lvEicS3IfWAyegugvOmisweI+S+707SBM0P6noChAhLHMFolo2inKSQ+z70ls37VfU5qyZKscL52/d2nCKc0t6aQ6aBEkAAqxLRTLT7kBqmNndFCg6+V5F6QctruLpUErC5o16WMVeAByyAkNQB1c93IPa9oru4okLBJ4aqVTo6fuo8NFPj85iyleZGfj6u5nfch1DEtupA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 05:28:51.1463 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d29ed9-5e23-41bb-285c-08df64a374d4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6494
X-Proofpoint-GUID: QUF0y1BiH-MFZlYlXf-QKOVs2tUGeTv_
X-Proofpoint-ORIG-GUID: QUF0y1BiH-MFZlYlXf-QKOVs2tUGeTv_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX4edYTMeSgT9Z
 w9wKf2zl6aduN+4NrQJnPFrKRo8TKQ7IUxrqD1UGJDN80hDTaB3PK95ISFh/TpZD8fiuOHTYPpc
 dkwIkgwKs4UpikhvB5XG6HMo3bfRhfU=
X-Authority-Analysis: v=2.4 cv=Y+JtIReN c=1 sm=1 tr=0 ts=6b31f396 cx=c_pps
 a=6F5B6RZBoOcbxKr4+OQwLg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=7XzZfE5eD9I0fqmtMyIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX6o9XS/vTWpDl
 nXguXGUhLyPIWvNLaRO9EXfPB5q6EPDnT58vTSqabW1HF7biwcF4BVgM3NPbkYNcXH0OT5JlEEJ
 g0ru+/Cc+Y7GJ3TRem0m1wLP5FLSL7BhYgnvPAag2jzr5oIY01k5huv93iSIqdoo5M67b3GM9zU
 mD0niGi2I3NYP3EuPq/tD2DL+SIFDJy6rQr0S3xLL3BQD6wb6D8+zf8T3NkJND3tXzE+NNsi9cB
 20YcDI8flx6+sRl9ytgcuh3pK2i/6VI841NNgCFXAOv9+x8K/pQiYbQFrZceMGko7ymRDgakv67
 6l4BuIT0KvPpijodlnlnu56dXrdlJac7v0rmGdb/yqq+dYocAPCbfv01yV7gEso2uJ8EWMBcZl+
 50YJWbCLqy6WxL5kCO/JuJ9Naq+lyllEV/wY6VJu1LPJkPC9NX2ama/eO0KpTkNBeAXqEHF2jfp
 UOU8ahFzaQfrOBUoj5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 spamscore=0 phishscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/26 6:17 PM, Aksh Garg wrote:

> TI's AM68 SoC has a single instance of PCIe Controller namely PCIe1, which
> is Cadence PCIe Controller. Enable corresponding configs to support PCIe
> Endpoint mode of operation on this instance.
>
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   configs/am68_sk_a72_defconfig | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/configs/am68_sk_a72_defconfig b/configs/am68_sk_a72_defconfig
> index e750614ba302..9ce0f105b26b 100644
> --- a/configs/am68_sk_a72_defconfig
> +++ b/configs/am68_sk_a72_defconfig
> @@ -8,3 +8,5 @@ CONFIG_TARGET_J721S2_A72_EVM=y
>   CONFIG_SPL_OF_LIST="ti/k3-am68-sk-base-board"
>   CONFIG_DEFAULT_DEVICE_TREE="ti/k3-am68-sk-base-board"
>   CONFIG_OF_LIST="ti/k3-am68-sk-base-board"
> +CONFIG_PCI_ENDPOINT=y
> +CONFIG_PCIE_CDNS_TI_EP=y
