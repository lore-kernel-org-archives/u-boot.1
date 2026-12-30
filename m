Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A45E606A682
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DyJ/s8hr;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MHGm6uiR;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OjmjI4dO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FD4660661;
	Wed, 30 Dec 2026 05:54:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IHUiwmBMS53t; Wed, 30 Dec 2026 05:54:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3887C606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610040;
	b=rt+C+hzIPd4ry+7R0PXbcJWVkHOb0FOx0sjrWLj87U0tBnZ1T/TvCyXGu5Xzyuqxr0S8
	 zSDBxvF2hWT0rap4s8hQibJWynLgs1DKuNf+EbRx6Ay0N50UFzba450GpA+/tt22Rqfut
	 T1XUbqrXVv6o2Cv6GT6jmtv/10xidWZUKJx3VEh+cdMCNQM9MgeRzwn9/gkqSteRL9wRI
	 VEF6uYjGI0tJ5jBp/oQTNyiHdimLJ2nCNy98T55tMztOV/1I66xgFcZBrQprZfwZ97RL8
	 j2q2AykZuyutrYwOGCDOW2JuLqh5NJ3bc15PmIbsXiJiJ1r4fPl3DXZnZ/7ELrHhpQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610040;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lJpej1HbP+oh1T1SmQcTlmPsy8r0r+PJcd2C/93Hb58=;
	b=blDF7cHlB96CXNj1gi8Cowys2jIp28Zmk5jN1aXBNkNiyE+zsrMAXnnItt3oTdkO3ywv
	 /NnCZemHFokghwG4z1ccI9Rbl3Pc16NksGHz75V9NBZ4MzhX5Yh0MT73qJ5ZjOR3PoJqq
	 nhGm29hn2oJz1ZQ+ANa84lh+FREccioVZLMv7pGYqChCYA7inCF50iuYXTOjFi4kXE9Xy
	 IxnbvHXV0EP6tBACqCv5FzLErdKFJ+eOQ/XWVcbgrT69rTSuWzTRS2PqaledZlbzlCM2d
	 Zgd9fYPSyM8WXPjr/ssFDo65nmeNE+nBXnBOud1ygw6NOTV0FCHJTjhqnXJP+Yvjw+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MHGm6uiR;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OjmjI4dO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610040;
	bh=lJpej1HbP+oh1T1SmQcTlmPsy8r0r+PJcd2C/93Hb58=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DyJ/s8hr2GKPOXyr8IkzW6wl58rMbTHqq3xWyGgqR8/u6VrrNSGclJgOxN3Wx9ksu
	 Lhbg9W4tPTUARWFpz+HcPnsXWcPZo57fSOZxqhodmUBo6/3bhPxOJtEwgRMKsEo0nt
	 i2Q7GR0VcNG7TP+365yY5cZiISu0bfd6Orp2BHsIO2n2/kCjKqHcOBihMWjojqUWp8
	 A7aks+VN/2VOcbX608sVQshe04pbN8mU+IpLfRFHKPhJXBqcJJZ43Cu4cPK+aH96vd
	 TKZZxP9LRkct7By+d7A1264koZeGfF2Gk8HgoGasWtN7aWpdIAILZ9xz/PadJ5aC0m
	 bubmBALYzfabA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3887C606B3;
	Wed, 30 Dec 2026 05:54:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 413BFDB4
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2742760661
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yLJa1oqe9Xid for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:53:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 29167605C7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MHGm6uiR; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=OjmjI4dO
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29167605C7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:50 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BU1f5ul2417411;
 Tue, 29 Dec 2026 23:53:41 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=lJpej1HbP+oh1
 T1SmQcTlmPsy8r0r+PJcd2C/93Hb58=; b=MHGm6uiRHOHHOpoeZWGEdMiJbiqem
 G5LIsgdJYMtmbaoDLA3bvX9U1dRg7dh+sDPeDC7cwLUgCCM3ErxCFLHL9krTNixW
 1c1/rgvwTSdTRYrXTwsXUuFeFU9e0/XDO2lH+wNz7TyqYy/p4c712pR5HmuSnOwX
 vBshgf6RpwSrQVHDwHgW2DhjmdFc0sldhReObUfft0RdEhLK1qOZGblA6L2BNade
 ESfJjpAswBdrM9Qw9EIL1q1OimEkCWjzlTQxxPPY5XudtJkbw00wHMrN1AwiBpN7
 CDyWPa9iSbwjyueMKwvNfs3HcGulTO1XIK6d7o9lFW99E+g+yAPOj7LpA==
Received: from bn1pr04cu002.outbound.protection.outlook.com
 (mail-eastus2azon11010014.outbound.protection.outlook.com [52.101.56.14])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jvanwmm0n-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:53:41 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lJpej1HbP+oh1T1SmQcTlmPsy8r0r+PJcd2C/93Hb58=;
 b=OjmjI4dOeOdD+WRBh4AbCIEEKX2itoJXcL2f8DK8ujmPEXcei3ycT/GLSBpczMnHXPNjQ+D3ZLCaW3i/ruWCQmyfNJfLGCEJCUMASIl5ow5O7/CELMzpoYmw4b3+GZc7jw1sAbqN66PbbiEoYUm5cY8fVJX/Ju+aioUtK+0NHOE=
Received: from MW4PR03CA0359.namprd03.prod.outlook.com (2603:10b6:303:dc::34)
 by LV8PR10MB7798.namprd10.prod.outlook.com (2603:10b6:408:1f7::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:53:36 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:303:dc:cafe::9d) by MW4PR03CA0359.outlook.office365.com
 (2603:10b6:303:dc::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 05:53:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000D8952.mail.protection.outlook.com (10.167.249.218) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 05:53:34 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:52:57 -0600
Received: from DFLE210.ent.ti.com (10.64.6.68) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:52:57 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:52:57 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpkm2082048;
 Tue, 29 Dec 2026 23:52:52 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <anshul@vominov.com>,
 <padmarao.begari@amd.com>, <daniel@makrotopia.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH v2 0/6] Extend DFU command to add support for DFU over PCI
Date: Wed, 30 Dec 2026 11:22:44 +0530
Message-ID: <20261230055250.948122-1-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|LV8PR10MB7798:EE_
X-MS-Office365-Filtering-Correlation-Id: 8dc175f3-03ef-4080-117b-08df66393dfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|7416014|376014|82310400026|261223233116899003|18002099003|921020|10067099003|261022075727099003|261022113327099003|261022115727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: VBnrkHhYqV9nsAm82d+65Dml3kwSOXYxdoKIGFf9jQ9LfyurXqpAlAMG9cjXc/rrM7QJjbCavV1Ov3EfQTvYk40xEC+UK5ZeH90TdJaCctR3Tw2KOVcCs9rvVyfm9/VPBtlMgQTgDFi13JcWsV7aHenCGQBvuH00NVhWaUnuxBhdlXeJSY5MAtJ2tveuhdFy7zdTH1HsZaiwyUWODWeI4s1gwT/t6laVnoI4HkYaX7+vtgYrHYqlUW+J7wsEuM631+3wQW8xMzXTuT/HNGeHDp41hMo/Nc3zmzXlzaqnJaBzDdOmuhwrk3Jq/WLaIM263eOFPNl+kB2BqjtboFPntGlP18xi3pfOTysP5TXtfoIDXTVgk8/E0ffvL9WzgU/sdgCU81TRX7+16r1SjEFzffs6Y2SeDLzrtUkIOiGSwE5iO7aVC/OXx7dXWqd/k49cQ1eX9SW1MePKfgV15Kp7+HTcT9b9PH9RxMoTaSdyxnSsGHWeR5capA5XfrgnB9x6MgP91V1m36qswpB/zdfGrq0+zMP3mfqqOK3TDGlXhYM1PA+FsmdIzuiex9MhUI3glMhWxPRXMmN3dkS7Ubzw63b1tUMf3agRS0WiUUyulitC05dJLgMr1r4Clm+lBYdadWW0rNg/wYQVmta/J/z1lbHQZ0w9qq2jfX6mFOkVSiMHSHsOv5THaEdt3e5wQaPqJl4xcWhzAhcDELke2B27/g==
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(376014)(82310400026)(261223233116899003)(18002099003)(921020)(10067099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oA7xTVRuH4/fhSvbnBhph5soUzDky7uhY6DhWguyKoI95MQ3FETScG+sjs9GBQ+xi56wpWdarw3P/ftEy2nZpUiSjUg78XoArhHiyZEitdtNJhp5ZCie1SM19fttndEXXOqaEwizO9VlG92emULvkDPCjfvvdavSNOkrfvlZ3lTtqB2zeRXZIfpaKMoYq8JbjvEvbr7aGLLsyRfMuUUDGpouevqsPWBn9FZXIqh4bzG4VrkeMoJaU7xuPqQ8w8IDtn4W7U0bz2oMI+nEbyYkhLlKD1qdM8DCzwEaOs2Jyl9mMAsepxJ+TsXWIVzbtJRL10xt1v10szlqTtKup1flOoJUeh0X9gOMU3+fCdiCCqZoHRbFswRKJOvLrOc2Q/FX9i8faGk9vuKl/uHX6g5fXDCugh5leYSS9zt5XTrAPa6O/4SbJnmg22SxcsIBZjOV
X-Exchange-RoutingPolicyChecked: QNi1wg+FBaU/RCb0TyfMfuJlVw5Ph1Dy9AHQnE6+gFRh1YiBMNovD/IEnJZw5QLTv9nwlScD8LrD57MtFsYlDWg7i+m/I93PxsagdeE/e/pnWBWnve4OO0EzGbPZ6vrFUEnfpJvOsdSyLLfmDawDXk9Ol+rJhyx5jYrHWtVkuPo1WEPFUYfTSyDd7lEEMTgaMcQ4S7fgaS/SXLCN1gpkclsxxtn3hjkVpGedh94NpMxOeMhyXCaKEB8Lblec1Y84XllxcviS1VyCsVNPuv4vOSwGQJbHVqPJDZHCRkGvlR84l+TKqTH7Bupmy8Qhgr/dpfLxATQm0Cl5XiwEKmQtEw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:34.7643 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dc175f3-03ef-4080-117b-08df66393dfc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7798
X-Authority-Analysis: v=2.4 cv=J7c/fwnS c=1 sm=1 tr=0 ts=6b349c65 cx=c_pps
 a=A0MaZ9OvLBUdx9ibaoeqQQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=6PfMGCVWEi_Y_0wop_UA:9
X-Proofpoint-GUID: 86KBTyOW9Z6SkrVyEjoXF5oHXKfKIgQm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX5yerV8+SdM4s
 B2UehaXn8Puk1viWk4ueJmOR/gYUy5wAc5QK4Fn5O4eCXKmh2X0po85aHymqeYMRVwM1kbrqMUs
 S+/Sye/0pune5fUYfOqJicttcmMVBDw=
X-Proofpoint-ORIG-GUID: 86KBTyOW9Z6SkrVyEjoXF5oHXKfKIgQm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX/ntDQzspkuAn
 WFyhy1mJfCIs0t0789GcHmk5XMgQTqB0SH7TOEK5y/dY/H8X78RMAPqQ9gHgqWQnziLO49MBVDu
 Ayq4AO3qLIm/VvsGIEDtfnnFppDTtYitLfd8fijobmO8r4E5AQak8CKw+ZbLnhHkCVMWcDbr1rf
 yJz9isyYxzj62k87xT+ucF0FOV2uI9ijZjLI0oW0wpcCcPRCfxuaMsXcPQrQguzJhtJA+DFQXrf
 2i9dta56jUhAydk6DZFd/KyD8F34Yk1kM1TLNES1E2C8zwF8qZzrJgS7fe3fpTypAid1Vpxm5rx
 lf5IPihMwS8AkuGuyFAjRGjyYFR5fkNqYAe0s/i6/W5We81ideujuHzc03zOeB1+MhcFMJYeoay
 v2hURpPfgO6Ea/bI9j0kWb/YlEn38XJzmOAZB9zaxygFSmJfxw8tPG6OAFuJgpS6u8Ig8T+R68C
 CUV7cAu4mCmU4WSnYmg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 clxscore=1011 adultscore=0 spamscore=0
 impostorscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300023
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

This patch series extends the dfu command usage to add support for DFU
over PCI.

This series:

- Moves pci endpoint setup to a common function
- Adds support for DFU over PCI at U-Boot proper through dfu command
- Refactor SPL_PCI_DFU to follow the unified code approach for SPL as
  well as U-Boot proper
- Adds the documentation on the usage of DFU over PCI.

This feature has been tested on TI J784S4 EVM as the target, which
receives the updated bootloader images for SD/MMC device:
Logs: https://gist.github.com/AkshGarg-19/fbc86c11110d74d5944ebae21272159b

Since the series refactors the SPL_PCI_DFU as well (used by PCIe boot),
this series have been tested with PCIe boot on TI J784S4 EVM:
Logs: https://gist.github.com/AkshGarg-19/90f34eb289cc5e4168c9f0e613ac6c03

Changes since v1:
- Addressed the comments from Anshul Dalal
- Added a patch to unify PCI DFU implementation for SPL and U-Boot proper
- Renamed PCI_DFU configs to DFU_OVER_PCI to follow the
  DFU_OVER_{transport} convention
- Updated the PCIe boot documentation as SPL stage PCI_DFU have been
  refactored

v1: https://lore.kernel.org/all/20261222121651.2364425-1-a-garg7@ti.com/

Aksh Garg (6):
  common: dfu: move pci endpoint setup to common/dfu.c
  cmd: dfu: add support for DFU over PCI at U-Boot proper
  dfu: Unify PCI DFU implementation for SPL and U-Boot proper
  dfu: Rename PCI_DFU config to DFU_OVER_PCI
  doc: dfu_pci: Add documentation for DFU over PCI at U-Boot proper
  doc: board: ti: Update PCIe boot documentation

 cmd/dfu.c                            |  72 ++++++--
 common/Makefile                      |   8 +-
 common/dfu.c                         | 139 ++++++++++++++++
 common/spl/Kconfig                   |  49 +-----
 common/spl/spl_dfu.c                 | 109 ++----------
 common/spl/spl_ram.c                 |  11 +-
 configs/am64x_evm_a53_defconfig      |  11 +-
 configs/am64x_evm_r5_defconfig       |  11 +-
 configs/am69_sk_a72_defconfig        |   2 +-
 configs/am69_sk_r5_defconfig         |   2 +-
 configs/j742s2_evm_a72_defconfig     |   2 +-
 configs/j742s2_evm_r5_defconfig      |   2 +-
 configs/j784s4_evm_a72_defconfig     |  11 +-
 configs/j784s4_evm_r5_defconfig      |  11 +-
 doc/board/ti/am64x_evm.rst           |   8 +-
 doc/board/ti/j784s4_evm.rst          |   9 +-
 doc/board/ti/k3-pcie-boot-common.rst | 164 ++++++++++--------
 doc/usage/dfu.rst                    |   1 +
 doc/usage/dfu_pci.rst                | 239 +++++++++++++++++++++++++++
 doc/usage/index.rst                  |   1 +
 drivers/dfu/Kconfig                  |  40 +++++
 include/dfu.h                        |  12 ++
 include/spl.h                        |   5 +-
 23 files changed, 648 insertions(+), 271 deletions(-)
 create mode 100644 doc/usage/dfu_pci.rst

-- 
2.34.1

