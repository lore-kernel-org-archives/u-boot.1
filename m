Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0786606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 13:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ilXxIlC3;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=K81FpGA0;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=WcaLK/I6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8551880DD3;
	Tue,  8 Dec 2026 13:15:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XlIf9lOFIHFt; Tue,  8 Dec 2026 13:15:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C3C0C80D81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796735722;
	b=HQ0ni87mXsY7AlL1aN89g+albn28E9sxd2KTNcsaThPBLCTuCn3xjBs6EEt2eLxw6niD
	 58fSmLsxs2LY32ZmgwJ/+b+Gl4BXA+zq47kEIkZzn304xSwT+UtKF7QP7lB79hd+3NecZ
	 Ln9BZ0pfWPoyXAombk5OIwi0Pi/O3qASygiez9owHI4WQHI5bLXbThO4eHnbEh0rkWY2w
	 gP6Zve9R95VeXHQatTagCy4TqBsqd1h+TtGnb8msEjHUyWOedvzL5Xijb5+sp8sd1sFCv
	 gSGGr06MCDIGGM6CsX0nZtEQ5xGAgUbnkPCqj1hzwcGMs4jYWab1u4J+yG80YEssTPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796735722;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FPwHRjsaWLvV99B+MnncH0apV1R9uxamRHytNH6BQw4=;
	b=djOMODqxj/EKFdXl5M3P7PKTpVcjja6zLimp6CYN5d395TLKyCQ9WYuumkytqfWLtDx2
	 OGFVSdT/qqWdNu+cJ2azV/BblxLpg1wNst4N1T5X/hD0kLuigUVOQOHGQ+gM8cibpDkKs
	 i1cZFCqJMWLUVngGpyZgPDXOCHomlut2cQBbKt88p+VouOkucBHOyAjw5whfMoaBcltLl
	 5CHCqdBy9CI19SUnmyZYuk92EOngZSxj9Qwk5OYriQ/ZNqg5LmKk2Zf3QMgj0K44yG5Pw
	 HpG3SdwinteTyl+VaNuwcaV2inF14zlgBiq6fzsj5x9thpIGbs0HTlk6LPvE0zhtdMw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796735721;
	bh=FPwHRjsaWLvV99B+MnncH0apV1R9uxamRHytNH6BQw4=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ilXxIlC3ipUtNVM2z9TMxdKOpWEnqEZ8glMTtc6Obm3BRk6OGY2As/8j562QhdVHa
	 ivwVonqIkz+rm90d2NOTJpu2GiJJPW2m5PFbKQSqEtqqoALaw6pQy66fAla6L2scvF
	 yuGGtOj3q8FE//QrL91WocBvNnpHv4ylounh1xRLXvCPxXr576LWBov1AZUuBCfnEA
	 kj6my83r3y5Q+Omj8H1IMpftQ62g/Mtm69QcXpPVQGV9ei5tFYXnTwo/kVeH66XNab
	 /Zbbe+QfgpUcJhK7SnPK8SnS+BNxcIfDW1ckD+hwDHQooaRT3MmDLeTWfusIxSJicn
	 hTXpJPgDsxfsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3C0C80D81;
	Tue,  8 Dec 2026 13:15:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 23AEB37D
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 159ED400C7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ShTwRaHGrg14 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 13:15:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1664E400AD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=K81FpGA0; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=WcaLK/I6
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1664E400AD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 13:15:18 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQaFv1842975;
 Tue, 8 Dec 2026 07:15:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=FPwHRjsaWLvV99B+MnncH0apV1R9uxamRHytNH6BQ
 w4=; b=K81FpGA03jPtEq2H7GWXy42Iy1BAMDAVlUxYWHecXziv81Cn2/QD1bNC+
 zIfh8+Zbqr1w899yxnk+Dz398EJUotht1Mujz51MhMdFql4SGL3uKJSarJpUItC3
 fQT/xecyMuAOjVKI1W/AVi+EKZByXInwDWfQe6i7G2fPOHh/WVJEAfZ/ePCYiudM
 8XgkWym9hav1n1GauPmeWIKelZrxElXQHh+yFz5EPHs++yCgLWhVvz0an1/pI4NM
 OYCmNf/KEtxNeMji4lYmx5kIDUvMPa5tWfnAFq8MAviW4J1E51bQlxEJbMruHJLk
 BnWr8rH9dGrcNmD4mx14wcN0Gwoog==
Received: from byapr05cu005.outbound.protection.outlook.com
 (mail-westusazon11010067.outbound.protection.outlook.com [52.101.85.67])
 by m0384305.ppops.net (PPS) with ESMTPS id 4je8cwarg4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 07:15:16 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FPwHRjsaWLvV99B+MnncH0apV1R9uxamRHytNH6BQw4=;
 b=WcaLK/I6xlzrGTm+H0AijLzAOA5apCGNszjBXaVH5HoTxCqceuIOHvaI5iNufFgSLiOaDlvcf1mGqe4VUh4NsD0rVvn3c3rngx9uoDDXxXLxJwlpsvL9R/rD8TW6uAlSG5jZfLMuCQ276aU7JRE/gq0dpSXStZNLSHEu7iiRSII=
Received: from BN0PR10CA0026.namprd10.prod.outlook.com (2603:10b6:408:143::21)
 by CYYPR10MB7608.namprd10.prod.outlook.com (2603:10b6:930:bb::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:15:08 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:408:143:cafe::61) by BN0PR10CA0026.outlook.office365.com
 (2603:10b6:408:143::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 13:15:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 13:15:07 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:20 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 07:14:20 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 07:14:20 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8DEBmn1181648;
 Tue, 8 Dec 2026 07:14:16 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v4 1/4] arm: mach-k3: am64x: Add PCIe device as a boot media
Date: Tue, 8 Dec 2026 18:44:07 +0530
Message-ID: <20261208131410.1155086-2-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208131410.1155086-1-a-garg7@ti.com>
References: <20261208131410.1155086-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|CYYPR10MB7608:EE_
X-MS-Office365-Filtering-Correlation-Id: fa27099c-67ac-45a1-010d-08df552d479f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Kip1luI+C0orcZFru2TMlAuXekwNrg2lGHdrlPeZ0WmqxpMYC7rCZkvz8/8f7rV73T6lVNZiW4KvqDe1nG7/4XRsJ9c7eOmcqeTHBKeL/ltup5ITs//shmoV1gCifFSHu6Bu16qt+lNO8LEtzUQW7nm2YGiKlus+16wL863gSgLTqSW/C1qp6G6CQWICuqlJAaZ214Fjs0g4GOe5xVwuSShcJWRylh/qZY3HD4wiP5BlJpQ7B8PMtuK7xlKefAU8LhVZWE3TdWSU7XB1Lop0LzzwP0Pc61MQ0tSi5UOjVfZ9mlPlduYzNbu7UtytHmFJ+5WGxDuOLU+GBxG1uQLM7XzL6mBZ8JsU07eDeJUWgP85o8yDO0a72dK69OLQoTlO6KV3yNsrYKLupD9+oHHxa+ryajuD7lYKjuOUsPp8RY+Y+Wh+QUBLPg1aQf7LDflvV7fLFcFIFMXKq2s/1J7nk6cWcRhdlb21NCb6uMQD7ZEBNLbdKZrXxgqEGBVfWTLxhySmNjDM5iVKUv/UoRVcTFC0gqtirl7c+ovWB1b9ArNpg5GzbhHK3SvBLXSpwxRR5An+ch0QdYq62Ng5euio3S0r32CkqEye/Cy0ZiUSkb4CswOjBC7LVPLw2rVSqPO7qfiUlDWT8T12z915xcBymGK+1rtkyOA+rT8+h3EZyoCN2AzmcH540Eorewn2n4SvCp/5L3se2Evv+RLnmAZ57w==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: FcZfuQg8UhYXqWLeewskz6n8UD2S4Ot6Dd5/Pz65nZIApd409wO9L+P3PuGGuNhsacZTM4ddwtO869v17f90vjyVJzPfRGJhZz1h557giLV0eg1aDFVOGt7R6/t8BJ8DixzvfyfxnIrVj0Gm6DfOTGkYLwIHJ+R+IfxLqobJCx1MRarz62b8NxmqdnPpTuhWPjlVhcSR/qmUXpiktLDx3MZ0anaJbh1XlbnVRoaDqMwyC5wFv5YXa036n59spY+nHawdRfPNM0vxk0Oh/o1Qc3ZzAeEtpkb5WfHsAUfXPOjnL1ryZUu0H26VK1chQODr5wtLMy8evEiSWd44i88/nG3xNOrwbtioJXIRqYfL9yUys/onQLs5EpUQ/ayd8zWDnIo7NhITribbF6Lc4WlBTTkrirBpIXxpcReZeEPrl2/5cjrOnIwou476fsC1uKP7
X-Exchange-RoutingPolicyChecked: LxBi/wYCx8RVhXhIP0LLk5utmxhrXqSYQp1Sr2AYpJqorXHh/QODNlAPDArv7pQtC63xQ20ivRjSolqrCANzbxADOyNkkFqx3icaSkYEuJ0VF9+NPi+Nfm6mLQ10NRVFJemugHBeyA8y/n2EfmamicmLkeA9veSL4bxjjpU6DEbL03ODldAKaGHrqQ+Re40nMbYAqIQ9TEt0DgHWcjkUdmEpiOVK4LhPK4Uk74ObyqxPMm+Sm9+8VRAPFndDctuKjxvGE1w+wDR2bWQ8U+lb7QluVK8dBL3sDFfK8dDRM74QLX7EkpHTwxPPTHBhjrNTzGRkWWuYswtJgY1pOJjzDg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:15:07.2134 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa27099c-67ac-45a1-010d-08df552d479f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR10MB7608
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX/rjBjdIbOyRv
 Al1shWTfwFNWPQj43ZQncHljNN+Vg6FMYbEYbFk3rH6+RMX5b384uylMZuQ/YmlE1NosM7Uxh9D
 dUdAEia+GRMJma5XjsBpQiafvMB+vIY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX+pmDTL+K3c37
 4H8JixW6eZzKVHjHKxwWmwZQcLpnwRsjgzw56kUZO+qJywA9mAf1m0NrMzKt094/clFxxMlGiyy
 wCzQ//J1adj3PkXjz1+YTIJmstgILPR2o2OhEzpC2EywAEa/jWSmRBHGTM57wgOntM7yWaNsGvP
 +5qEwJxGRF20Abe9xbCi3k5UfELrwbQpumefMi+uJlnAat3QkN5KdQH++EouIcIU/57R+i0XKyq
 7jnhijuzhFN4Li6QDxBzuwCOGJ8vV2ZJAwem/burBxQ8IDFClAKqqak9/GuGfra0+aNoK/tqiiB
 vnCnP+T6tr2ebLUBiDWNCD1mKDjeQfFGpVlpFNk/F89iAOWdCJxmFAR/DVqAVp4O3UmuVvelECa
 wupXa4MnT0Rpk3ScrYCFu64q6jj63LY68f36Y6RRU/Ph6UZMO5YFEJsFXBIM/79ISsC3pPa1HLQ
 KCUZineRjeDW+Zjs2zA==
X-Proofpoint-ORIG-GUID: P5EwyzYvUiDOxo5DAUuQdtvpsUXh8c-o
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b1802e4 cx=c_pps
 a=7HTsEC4o+G4Ts3XEwqQVug==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=uG9YL5eKw1TpY3yImNgA:9
X-Proofpoint-GUID: P5EwyzYvUiDOxo5DAUuQdtvpsUXh8c-o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080045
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hrushikesh Salunke <h-salunke@ti.com>

AM64X SoC supports PCIe boot, when PCIe controller is configured in
endpoint mode. Now U-Boot has support required for PCIe boot add PCIe
as a valid "bootmedia" to allow booting over PCIe on AM64X.

Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
Signed-off-by: Aksh Garg <a-garg7@ti.com>
Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>
---
 arch/arm/mach-k3/am64x/boot.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm/mach-k3/am64x/boot.c b/arch/arm/mach-k3/am64x/boot.c
index bf8e1a5cb445..ed74d06fa816 100644
--- a/arch/arm/mach-k3/am64x/boot.c
+++ b/arch/arm/mach-k3/am64x/boot.c
@@ -80,6 +80,9 @@ static u32 __get_primary_bootmedia(u32 main_devstat)
 			return BOOT_DEVICE_USB;
 		return BOOT_DEVICE_DFU;
 
+	case BOOT_DEVICE_PCIE:
+		return BOOT_DEVICE_PCIE;
+
 	case BOOT_DEVICE_NOBOOT:
 		return BOOT_DEVICE_RAM;
 	}
-- 
2.34.1

