Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65452606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 08:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ri3FxD/9;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LocugDX+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=P4BQyTsG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC2C6606B8;
	Tue,  8 Dec 2026 08:51:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ngwVNr3I6vMF; Tue,  8 Dec 2026 08:51:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B2EEA605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796719914;
	b=MRFXB5RWlGV1ZFX/SQ47bOHBrYdxRDbz0t9RwWxslsmKSomswYIOp3KRnnHr2tH0mQOM
	 NQGSq8UtG6KksWWHXtLDkM/dSsi9gaJWnrhy3AzBW6LIS8csMHF1r/BXZZ8SR8Rg6Sk4o
	 zTJDRjHMI5R72Wy1inuJY/Sy6iXzh4zhTK0ck7uSBybRY2SvJskY62oio1apptTzbbYRZ
	 GvdSCW10NtueoVsuEDhuaniQcndUklM1rSy5PjE5aieqnFHh8nG+BfIft3pXi9F2wXd5K
	 6h1p6Ozqv0KfMFBUeHaQQ0ouC/8XqZIcaxewkjTh5+zmQ5aGkUSGrbwNSQZcFOgmIeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796719914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Fpe7rBAOuitWvahZwo9+gl/TS4E2zlKY/hogjBvw2YI=;
	b=R4PDk3rpANWGmwB5GttxAcM9h5x7V3HkVBDikro01pix/N7PXo7ypUoG1iXDRgcV8rph
	 CHggylb4SHsgSTgxMp+05d/XDiMFX19Unw1J/DSpXPn9pkylQNF+iI342VlkAUxBpQNBe
	 dMtETm9GGm9JDoxQsA492n2RIcfbWTr6PrN/QfMNIJQ7iqyEeLw/IhCrFWSxa7jXj96C0
	 ynNzbG2jU3VTcIP27ubph/13/sU7VsS65uLfutCzdjoAU51Y/ucqSitH6LmN+6cLD+0gJ
	 mkDJOINCareNLFpYWK/7Df2ABWsONucJ9oM1qRY4Y3ZNtqu8uU765QN/XfYuN2pxVhg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796719914;
	bh=Fpe7rBAOuitWvahZwo9+gl/TS4E2zlKY/hogjBvw2YI=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ri3FxD/9bn6CjSRQDA22kFYFdwUmbeA3ATOQNWDnA3TMyc/kTtoNP95v32NHmh/Q5
	 UkJvbhHBb1gQea3NSSD+oRUrHshZqiDdfZdoYxlddXnFq9sRNBTMGeTAct/QnSPEAJ
	 mI8bWpIBT5kw1RErUrQq2NvWCbDnFvNo0ZaTEasQ4hHZqx4xdpt7Kbsb+tUY+RLVet
	 vTc5bG9d0OVjSRCQsBeUpS+QA4D9vWq0uBt44yKOcVndo108zxTdsyYqkfxj1leeUU
	 0bmczMaJxxOrJXnG9wLnPjT7qxl/A1HsZWyoG7vSgOhUUhWRHMrVsPTfU2j+mjy5/F
	 /zQOO+xdMyDQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2EEA605DF;
	Tue,  8 Dec 2026 08:51:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D7DB549E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BDEF4405D0
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id teASxvadGof0 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 08:51:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A4B60405A7
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LocugDX+; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=P4BQyTsG
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A4B60405A7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 08:51:51 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B87FE0w1524136;
 Tue, 8 Dec 2026 02:51:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=Fpe7rBAOuitWv
 ahZwo9+gl/TS4E2zlKY/hogjBvw2YI=; b=LocugDX+/DlFSNh8QZTTLclOrB0TL
 pNwZrxRRJAwZ2uSHS3tGyrxkjXjl/Sb5aWZtP8eTim3AIsmBsSkmFsST1sKsd2js
 v8XJ2frpWiuHI/6vQHTbKcxAToPphIJcpEFjqxlnLRbrcMzP+/rUwD5b0nEsFyOZ
 zxNMBPQytx+VsSlfPSbkLT67V1CEXrEBNbN1wR5XaIcjz79cmSeG5f7ffjbqfXQx
 PrLpb78kdv5dpzX0qRT/6fh/j8RvieKIDCTKta3d5B0erbX7ObtdLZ+F8DsI4w5T
 FOM4U9J33QwoDrAXhT8v+uOM4+uk5KguWuq6uCT8UUXUEm7mZLIQKgdcw==
Received: from sa9pr02cu001.outbound.protection.outlook.com
 (mail-southcentralusazon11013035.outbound.protection.outlook.com
 [40.93.196.35])
 by m0380145.ppops.net (PPS) with ESMTPS id 4je8aw9rtg-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 02:51:49 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fpe7rBAOuitWvahZwo9+gl/TS4E2zlKY/hogjBvw2YI=;
 b=P4BQyTsGYhlAFj2XKyZN3di3xZJ+E6d9AJvt4uoncJMtHQJPnBs8TkfLqx7KOFojxKxKFGQG3H7Wi21+i3Z5dShaydbQyq7CCDb0g4zOAao/MpfC0U7/yx8Ke4qIT3hb95YJO7kPsbCmtubfpg2LNokdo5cUtLk429xi3VKBJvw=
Received: from PH8P223CA0005.NAMP223.PROD.OUTLOOK.COM (2603:10b6:510:2db::19)
 by BN0PR10MB4901.namprd10.prod.outlook.com (2603:10b6:408:126::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:51:45 +0000
Received: from SJ5PEPF000001D6.namprd05.prod.outlook.com
 (2603:10b6:510:2db:cafe::5a) by PH8P223CA0005.outlook.office365.com
 (2603:10b6:510:2db::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 08:51:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ5PEPF000001D6.mail.protection.outlook.com (10.167.242.58) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 08:51:43 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:49:59 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 02:49:59 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 02:49:59 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B88nt7I4074084;
 Tue, 8 Dec 2026 02:49:55 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>
CC: <u-boot@lists.u-boot-project.org>, <a-garg7@ti.com>, <danishanwar@ti.com>, 
 <s-vadapalli@ti.com>
Subject: [PATCH v3 0/4] Add PCIe boot support on TI AM64X SoC
Date: Tue, 8 Dec 2026 14:19:50 +0530
Message-ID: <20261208084954.1043485-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D6:EE_|BN0PR10MB4901:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f35ad5d-1192-4605-7aef-08df55087bf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|13003099007|18002099003|261021121427099003|261021123027099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: sbc6+vYsQWG8ybSDhZEAB6e5x99WUFmlDCTEuIQyXYHCojyvB/gcpSfJ1WjXGhQqvSthyGS6w2XgUgQwhT16w8CkkF+gyi1yb5pdVpO06x1nohOzd60XpjJqNCkzQztsjfjA73EIY+hTSuF56P51Xn6cmXXjCDtP3eO6MdoLUl7aUATXhby94wvsK05KfDzcjqEK/7vdv5S3jIdUME3oEhrS14vQKUdoIytduOP9UOSgVSV+1EGQG2ZlzwC+8x6NKbPsHhPAk43h1s+J1/DOsLstRJbt4XB6WNzI4gloGoIXW8qmRsS8R9VAGld2vknH3iSdeOVXOHmshcGy5Gysg5aMawZMNWbI6DTUm6tmyxJg9/mbsKkhbGK1mRartAVRkt0qmqbU0trJBJYmN8SRDJAem9KOXRAqeDjV9QSca30jHnXHdXVgcFzsuhs1OkWY+EBxohu7sNtNutA4kHMfxZSJXAA3VWsBLt3VpiXPejLECVGr9CDWm4K+D9NRAG0W2XYPPHP8fZ1Ux+QVb9kPvtZ80NUIWXlFqjv6i36bNFdLlQ21I3Ut/F6tWqi5aSrHvtSaoXJy52RycG3ioYA4JhfAXkv+DWXjWUMaz7ebpSR3uT39PttuTQEDGPXdBHNswyhhPSIPWgd9cnn1fdOssw==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(13003099007)(18002099003)(261021121427099003)(261021123027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ydKXbF4+eJJwzfVXXVm2I07cEDfPOVenAaRuiIWtB++ajZ9mAEb5f3qpNzp0MKK2txKLSKxnL1x8Dv2mE74xRhb4w9lug75PnCDeY8dmaZAEzXt3ScqPG3pgOx9zM1Q3vkP0JBLY/xrCidbxFcV9geN5r2iuWuT2ucCLL2D5kbSJu3Q36JFyvGtGQ5dHaMrU0KLFQEiWLNzSCCcUCI3qoZq23JgBhCPtNNduxP5havrADhsGrk/jdhZhahUYYH2mF5+QexxStBdlfTOpf9F+UdjGyvJ2BPkWMwO7QBPwpwH4ThGw+3UAlcouX0LO8adu/8TA2mJcvyODcO/Y2aseopmonBN317YkhZyECa3imXNSTCZMBakvbbldR9JT46pC19YyInhWSkR4V8uMjiFdBOE2p5xdOmGM80DhAY1GO2ClKL3qmcRuG0EBfOhD62Qd
X-Exchange-RoutingPolicyChecked: XjmMD2EEnScrMhOTqhJECnnnCNRT4KlZ7NMRoabi3G4z8ZWVFsTLT6I4msGQmt7y6Zl0Nc/mOpPjR09C1cMF5nZ5sfCoXd87j/vJSIYr66bMaOKhctfyj72qmXtRx56VfSuig+fuFnjMiSL3VnZDG8ObX/o0x3HPPwQgSg+xfnRMrJT4iInZxSzN646ZUp4U7g7/40/E8I83cyX6JNCN8gbfWKcwObualTmlABW+aqQJAqYPMwyYbOjUEfC5BDAVQb9GNbVGMCwnvHuvDSq9y0A2zC9waEb7EkVOEaxH7N4HCWp/roPzsHghPlnFe13z9yyHyi2weehAtUsuljbTsg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:51:43.6581 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f35ad5d-1192-4605-7aef-08df55087bf9
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0PR10MB4901
X-Proofpoint-GUID: I6ZRv316fGe7KSLhKVymCDxqHmsn_VpI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2Rdkq06EVHSp
 R89ppwO0dV9XudzetWyOJQXp8uppP9g7ipLO/ITUmB7ubuIl3pM3DZ7o9JzISjzUJ3Swuprlk9r
 e9P7SFhEk8i18dRJ29a54cVJgVaJoGcnLBonuXrbMglRpshwPumxd4iyanr6zPb3B3mI3zRPH/s
 oe38mVe26PIDNjJmxbL+VKyQ/3SnF8wjuNI6VLJ/Yw7AxIo6Br57DMCYv5NhWpNeBsAxHdFURph
 XAatPhdV1pQhjk0oDO1MUhgUVpUfUprftvI0qXD5FWcx+Fojz8bRj6cF/ybJkaIqt5EJ8NYc5jW
 b9Y1cNZFGwOGGm6I9YG4sNrwvaw5Ztpbw2CKCXB7L5Jd9aKfN41UCVoAuzQe3PaCOjQacdXID0i
 2DSXTZoPbgU3cwellpg3OoqYcfuhd0PzNB4jLCufq+5GZ2b0RJ1EaEFb0H69BRLo8h4GnlOrI2Z
 R1v7hRXa2IkC5WZ3mkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/6bSGy4d6PiA
 5HOtRHBExbuh81O2/AYeJn5vV6ikWn4vvWKhj5I7GRlqOl+EnZZOxL+AIlJ92dpvSb3wTwigC3k
 f+btQavhH/aPzuZq3l+Mrm0mKLwizxM=
X-Authority-Analysis: v=2.4 cv=NIBAaE6g c=1 sm=1 tr=0 ts=6b17c525 cx=c_pps
 a=/+1uodU8fX0iA2MSh+wdtw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=K9qL-q2SC88E_y5Jt7wA:9
X-Proofpoint-ORIG-GUID: I6ZRv316fGe7KSLhKVymCDxqHmsn_VpI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series adds support for booting over PCIe on TI AM64X SoC.

AM64X contains single instance of PCIe controller, which can operate in
endpoint mode to support PCIe boot. This series:

- Adds PCIe as a valid boot media for AM64X.
- Enables necessary config options to support PCIe boot.
- Adds the documentation for PCIe boot for AM64x-EVM.

PCIe Boot Logs (J784S4-EVM running Linux as Root-Complex transfers
bootloaders to AM64x-EVM configured for PCIe Boot):
https://gist.github.com/AkshGarg-19/d6b966c6b73aef54e9eefd052b3a45e1

Changes since v2:
- Added PCIe boot documentation for AM64x-EVM

v2: https://lore.kernel.org/all/20250616165638.632089-1-h-salunke@ti.com/

Aksh Garg (1):
  docs: board: ti: Add PCIe boot documentation for AM64x EVM

Hrushikesh Salunke (3):
  arm: mach-k3: am64x: Add PCIe device as a boot media
  configs: am64x_evm_r5_defconfig: Enable configs for PCIe boot
  configs: am64x_evm_a53_defconfig: Enable configs for PCIe boot

 arch/arm/mach-k3/am64x/boot.c        |   3 +
 configs/am64x_evm_a53_defconfig      |   7 +
 configs/am64x_evm_r5_defconfig       |   8 +
 doc/board/ti/am64x_evm.rst           |  91 +++++++++++
 doc/board/ti/j784s4_evm.rst          | 212 +-------------------------
 doc/board/ti/k3-pcie-boot-common.rst | 219 +++++++++++++++++++++++++++
 6 files changed, 329 insertions(+), 211 deletions(-)
 create mode 100644 doc/board/ti/k3-pcie-boot-common.rst

-- 
2.34.1

