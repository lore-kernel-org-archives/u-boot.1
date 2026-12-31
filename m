Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B812A606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 05:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=euU5Uq4v;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UZcaJxb2;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D/Ib18kt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8607560712;
	Thu, 31 Dec 2026 05:44:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DuBlhOV1yq0I; Thu, 31 Dec 2026 05:44:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 66ADA60702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798695893;
	b=HjR5VYdPWr0GZLgVdzPfSrOpz00c/hW5wZ3s/Xh6shoSYwZn5TlXKLyd2fRVl3WfmFG3
	 Ug62lIqkCTvCWHHU8w2+ObowKv7eQcoDBgvmkp1NMUX+CSWcV/0GbpS64kEeBONp6ywMb
	 clDiyjii7jSePK4xbSG8Zr3KARAlleHP5WGp7PY4FJpwJ9sqeBqonGeU2uIbybVFRMRoq
	 HBEW2Gu6kfOQIGx/ha2BNXM5dLL3kxR6w09mX2wUfm557IIg/FocT6aqSmhS+yUoO93QN
	 41o9CsxaSNIeRlivPv8mL/dIVcIn7++r0f+XjNpVKD2UdfS6BMQ310H4QglamgmHwnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798695893;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MqANEKiW0MZeiwS9q36f+3yjnhZDq0gMYWXOKlwSnyc=;
	b=N26eQrPbz9fiVLRFmAJWxKFKTQ5T1l9Razrs2iVddf1GoApWPeij+cjNmazoR80Umxjh
	 Q/inFXUVzSV7gEhpjDhGskJrDLatYNmta1cBDRAp1EIjpgmmx+T1Ej85VvUBhSHKAsCDl
	 0FHchGHiK84opqWJH0gppE8yodtyDEcFMweTJdoovg0OUjKSoZTTszWnSrTlBiEvkehs5
	 VPNeALrv3pHN70W/cUvqmg1qLYWpNG7LW0shhXirqqrW9S4Sc6dGHGiTvABurmT3U9voa
	 ZuYMSVZEvGDCD9xXM6L7M2dgOSNf89RF79iYm415C0xuwLctSf3KhK7r+08HdBR5KYg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798695893;
	bh=MqANEKiW0MZeiwS9q36f+3yjnhZDq0gMYWXOKlwSnyc=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=euU5Uq4v6gWFV0fHxkkkQynT/12FD0/GHfWGkMUULmveh/SfaMiDF9Q08tkpFdWpI
	 T6Ig2yX+3gYFqjQIT7pt9uudcRZWibd007r6NW1jpErqSrvDzI+ZXYPKF7UCxbE0nS
	 ZeQCPGwxsUirsWzW/ZSuxqht37IPiFA2DQcWRu8WPmEcR9eqW1Ljq3pCGMpIKLoiiO
	 O0RGE3JpMFhHbCUsUq7NVbM9Vvlg/R8B2xgnpMtXkeVKrcFpnNKUpLl+z1ctg6j8i+
	 hIwzNoysg5NaoH3X6hY4PQpnSJ2G3qG9rAVL9V+y/JFe6Gj7Z5qyQqk4QQomRM1fKO
	 qq1ocziwv78PA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66ADA60702;
	Thu, 31 Dec 2026 05:44:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5768433E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:44:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 54C7980B67
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:44:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EhUNpY3arJJa for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 05:44:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1BB3380807
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=UZcaJxb2; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=D/Ib18kt
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1BB3380807
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:44:49 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV1pFaD827042;
 Wed, 30 Dec 2026 23:44:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=MqANEKiW0MZeiwS9q36f+3yjnhZDq0gMYWXOKlwSn
 yc=; b=UZcaJxb2m9NROCjXbKvluIiRhpiwJZCF62SO3h7ucIs6nWVf++DveCV2w
 njvXx8DnxwomakvRbCCN5c53j+20dj3SQyBd4bvUPG3mpl1eAoY6uKW+0KdBo+Gi
 lCQxyVItHPgDqQag/8uTByy/bD4jkjk969MceNuLh1TYbThkgMEqNfof8m93hGTD
 u4hWWe0rda5cDdRxbWUOah+H9d6gO/cujAR2dGvaKEIR9ZsggepnmzEypQXGZ6uA
 2a/h/m4zQxrk/vDhcXZj807dFVoHYU1t3iUaMOkufw4zyx7S/tt+NWDFO1reXzcY
 Ee9KLunRyJARphfV0DHmcqq7tiH2g==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013027.outbound.protection.outlook.com
 [40.107.201.27])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jwdrfgqgx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 30 Dec 2026 23:44:39 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MqANEKiW0MZeiwS9q36f+3yjnhZDq0gMYWXOKlwSnyc=;
 b=D/Ib18ktgZyieGGNGvVPo981BtJx4DiCORf4canRW94EuTVXDI0S+adRx6AjWNitcwdjOR8PsMM9vt6m1rBqFKwHOMr2e5p5uVvlkUV9Ic17WhZ8b5jyYhvcmAVGVZ4fmaYZDSVzuusgCs7yUq2Z9d+NqCRo4XtS8bN2kJQ/sTE=
Received: from DS1PR02CA0027.namprd02.prod.outlook.com (2603:10b6:8:44a::7) by
 SJ0PR10MB4670.namprd10.prod.outlook.com (2603:10b6:a03:2dc::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 05:44:35 +0000
Received: from DS1PEPF0005344C.namprd04.prod.outlook.com
 (2603:10b6:8:44a:cafe::42) by DS1PR02CA0027.outlook.office365.com
 (2603:10b6:8:44a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 05:44:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 DS1PEPF0005344C.mail.protection.outlook.com (10.167.23.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 05:44:34 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 23:44:17 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 30 Dec
 2026 23:44:17 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 30 Dec 2026 23:44:17 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BV5iCm32937202;
 Wed, 30 Dec 2026 23:44:12 -0600
Message-ID: <0c443320-8ba5-4c3b-be7c-3d8b1eb46e0f@ti.com>
Date: Thu, 31 Dec 2026 11:14:11 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] dfu: Unify PCI DFU implementation for SPL and
 U-Boot proper
To: Anshul Dalal <anshul@vominov.com>
CC: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <padmarao.begari@amd.com>,
 <daniel@makrotopia.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-4-a-garg7@ti.com>
 <179862944133.370741.7743718680009255127.b4-review@b4>
Content-Language: en-GB
From: Aksh Garg <a-garg7@ti.com>
In-Reply-To: <179862944133.370741.7743718680009255127.b4-review@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS1PEPF0005344C:EE_|SJ0PR10MB4670:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cfe92a7-2f94-4085-0643-08df6701266e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|82310400026|36860700016|376014|7416014|23010399003|1800799024|5023799004|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261102123227099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: pAwYxTK/fvOvi2zYtIVHfjRj2NOCdhbIwTtGF+pwGx6TPtK/Sn6maDCgoD9AjtBy16Cq085trQRRR55R/Rz/DPi72zCtFj2vKxIyosPf6ItMNOmW+NscEdA5/nmD1tB+5TjPGyqx9FVu02Mu9Eqx1rbV3Y5BS8j6dt6K5VK/mqqn71UYoeblbP4pmw7EwMkJNP2pwwv989wep/v1ugWla2yklO1KAj5u52z8zi7JO+7ztzKLZxskrOoL/3btQTT4HulhfgZZNAGVSgCw7aWJqHP6XOAXY6K9bIn8zWwgvVx5zSgilUgrIvjmy2hSSKtqF1D04TvWEWmJamvVELdPG1JGrrK+Psvzk+1obU8ZLiy4KxxzXXTlaAkO1lX9C7krYTg9OA3lDmqdxszhWPFUYETCE0LgogZYIkyXvLieuChAY8YynsKz3g7Ddjc8GrKujUm0LjYOl53fidk0lX1apm3Oy2hicNIfEcFFlBeQH+hkPK/lxkY6bMGi6ZixhAgZOPe/aTS0NMkY0JaNLOkATmyRKcVxe2FXElfcA1mQ5ADNnie0G2rB+XmQ370nPI2JfaZm7ESHFXzzS0CdkKxVPMU6Wk0K7E/sP1dfbm6MC+Y99bxF3WtTBf2i1pknFAiVE0XEtuTJ+vRPhncdC7kYmj5UtrdQG9d9rjZ7bLAYJa33jAjd7tYVxb7yKi42kqGhHJuUfbFFz/5F6kx56+bxKw==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(261223233116899003)(82310400026)(36860700016)(376014)(7416014)(23010399003)(1800799024)(5023799004)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261102123227099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oQyPk2u+I7YmasHIz201OiamQqWCmXi+cN1Cbm7Zp8SjBAVOyTGzX2SA23/c4gPap5aM4kTqRyYUjZhZ5gZZqbAJisIrF2JUTW2VGO2liqRiLAG2lv/3vkmLsDRjf3fag66cPNFXOPYQqg6evzm3HSy3C94rWP6IUIRRaAODEtd9ykFjaWYiFjRPaSPsHXw66zGz06vnlFEzIn8l1mlMqrLiv9XEGYLdcl6ICnTdNLpOsx6SNnZF+KwfyIemvt7eJm9cRwLFhzpH1XQWiGhbVjE2DE4eJeul1vQYzJYsfFbHkBOBB+jAVk65EEg1sJ2zU5EP6713PKdPiLHlaJSGyJv6pntYp/YC0/KHFqxPFDd8E0lx9oAS+mLh/dItuv7czMeNRcRLGQVkZdg1XNGtK918oOin56fRwu6Aq5mprNuJ+uz82bVtmPJQeIFRk9Ah
X-Exchange-RoutingPolicyChecked: RFX63dNSsR4qc5BszWJZ5mqsQPZM4xqHfphBfl1Gwlv47Iz42A0/eJpYYUZC0JX4kIPkqUJqq6PKyvrfu7gnAH11KcicsrsDR2SsVlL9tlUoZfCWUgjiJIpfdvqDsNMT1My1OGRXoxZbbzog8iR6hVfRq6BpbarULJYaAPLVJyj20ImuA+ZsgcnI5FxbrpfSrwEfJW/SMPcw8i/Gyc7QjVjIFvIsSR9MiUipQARYo5yazhb4KMzS4pX2nV6uEDKCXQAzxxdMdzC4RLu7xgQJZRM3wmex+/V6OtTwJj0YJcdbCc0NNjL7s8jtIOcqHowqZfZFpzjr1MNn3kKnTllqOg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 05:44:34.6210 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cfe92a7-2f94-4085-0643-08df6701266e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS1PEPF0005344C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB4670
X-Authority-Analysis: v=2.4 cv=NsVE4MdJ c=1 sm=1 tr=0 ts=6b35ebc7 cx=c_pps
 a=KTU/bV3Cu5xqMUx6SKv27w==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=mqDfOyQbSjCOoqKY2Q0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyMiBTYWx0ZWRfX8BtNxxK9vSsz
 J2F2x0TG08pARalP4HdOPEwJYrYMzhnKEghRoX1oVPVvdvF2vqfn18Tyt0vOJ7J3WNYq359f/Qk
 Xo2TpMrX7hf1E7iW1ERqKgpA7Prydgg=
X-Proofpoint-GUID: dNVhAIdKRdqL17IpUlR_ScCJlQIP1UfW
X-Proofpoint-ORIG-GUID: dNVhAIdKRdqL17IpUlR_ScCJlQIP1UfW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyMiBTYWx0ZWRfX+8iudS6YtyKp
 1lOGVgDtw5B8SfRlGiqFa464VXbxQzChzLsL3FyDmla5CwiIdpSADvEO3fR3y5+EdknbfAsfYxK
 DJIh+o7of+X11vLYP7iuUqYcAmSN3aBGMHB1+Oo9nZwniXdkzO6tlDcplUe4yWXeiFfWKc191Ae
 Bc5F2L82KQHLLSw+5aqeSoCgddXVYhlqeOF7smpWjg2yffIv7xIZl1AtN6Vbb96yEYZ5vXhVu/P
 ItAFnJIiNl0mDsyDBhsViedGQcCgzxTX1izCcE5b5qZQ0Q4mMgQWdjSmNa+0NPAYToJTxNha6wp
 v0te0tEKCUnzwu68LYmKJJ8xArBEBtLAxlo+MwGxjLPjwJVsHokKznwnjt9vm52SfAmOfXiiIPs
 hpqK8Y47VV6mhdxbSgvlpuSiT26M3R6m2PcNXyhmc5t6hmB98vx/RxxyFVagsXt1yKk68CSoUei
 Pwzxusg7JW9gexMmD8A==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 priorityscore=1501 clxscore=1015
 malwarescore=0 adultscore=0 phishscore=0 spamscore=0 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310022
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 30/12/26 16:47, Anshul Dalal wrote:
> On Wed, 30 Dec 2026 11:22:47 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>> Currently, PCI DFU implementation has separate, duplicated code paths for
>> SPL and U-Boot proper, as well as phase-specific configurations scattered
>> across common/spl/Kconfig and drivers/dfu/Kconfig.
>>
>> Refactor PCI DFU to follow the unified code approach for SPL and U-Boot
>> proper stage, where a single implementation handles both stage builds.
>> This reduces code duplication, improves maintainability, and aligns the
>> PCI DFU code with established patterns of the USB DFU subsystem.
> 
> I don't like how pci_dfu_transfer is handled between [2/6] and this patch. For
> the last patch I would suggest you add pci_dfu_transfer directly to common/dfu.c
> instead of cmd/dfu.c. Should help reduce churn on this patch as well.
> 

In patch 2, pci_dfu_transfer() is only being used by U-Boot proper stage 
and not by SPL stage. Adding this to common/dfu.c would have made that 
function an unnecessary addition for SPL stage at that point. Hence, I 
chose to implement it this way.

>>
>>
>> diff --git a/common/dfu.c b/common/dfu.c
>> index cc297da14bb..2642ec7e05a 100644
>> --- a/common/dfu.c
>> +++ b/common/dfu.c
>> @@ -171,4 +179,81 @@ int pci_dfu_setup(int controller_index)
>> [ ... skip 71 lines ... ]
>> +			       alt_name, ret);
>> +			return ret;
>> +		}
>> +
>> +		pr_info("Write for '%s' complete\n", alt_name);
>> +	} while (!is_spl);
> 
> Why is this necessary here?

During U-Boot proper stage, the "dfu pci .. " command would run a
forever while loop, allowing the users to update as much binaries as
they want. Once done, Ctrl+C would break this loop.

During SPL phase, we do not want a forever while loop, as only one
binary (the next bootloader binary) needs to be transferred over DFU.

For DFU over USB, using -R argument in dfu-util (passed to transfer
binaries during SPL phase) breaks the forever while loop of
run_usb_dnl_gadget().

> Also you don't have to pass it as an argument, use xpl_phase instead.

Thanks for suggesting this. Will use xpl_phase() == PHASE_SPL

> 
>>
>> diff --git a/common/spl/Kconfig b/common/spl/Kconfig
>> index 21648c09e92..477f6b7195d 100644
>> --- a/common/spl/Kconfig
>> +++ b/common/spl/Kconfig
>> @@ -1426,53 +1426,6 @@ config SPL_PCI_DFU
>>   	  This config enables support to download bootloaders over PCIe
>>   	  when device is acting as an PCI endpoint.
>>   
>> -if SPL_PCI_DFU
> 
> Why are SPL_PCI_* being removed?  IS_ENABLED(..) should handle both SPL and
> non-SPL use cases right?
> 
> IMO users should be able to choose PCI support for SPL and U-Boot proper
> independent of the other.

Users are still able to choose DFU PCI support for SPL and U-Boot proper
independently using the configs PCI_DFU and SPL_PCI_DFU, just that the
other required configs would become common.

PCI_DFU_VENDOR_ID and PCI_DFU_DEVICE_ID are expected to be same in SPL
and U-Boot proper stage.

As after this patch, SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS just becomes an
intermediate location to load the binaries (just like
PCI_DFU_SPL_LOAD_FIT_ADDRESS), it won't make much sense to have these as
different configs for different stages. Same goes for
SPL_PCI_DFU_MAGIC_WORD.

SPL_PCI_DFU_BAR_SIZE can also be made common to have same BAR size at
SPL an U-Boot proper stages in my opinion to reduce the config options.

> 
>> -
>> -config SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS
>> -	hex "Address to load FIT image when booting via DFU over PCIe"
>> -	help
>> -	  Specify the load address of the fit image that will be loaded
>> -	  by SPL via DFU over PCIe.
> 
> These can stay common for SPL and non-SPL builds likely using a hidden symbol
> as guard.
> 
>> [ ... skip 25 lines ... ]
>> -	hex "PCI Vendor ID for PCI endpoint"
>> -	help
>> -	  A 16-bit PCI Vendor ID for endpoint device for DFU over PCIe.
>> -
>> -config SPL_PCI_DFU_BOOT_PHASE
>> -	string "Current boot phase for PCI DFU boot"
> 
> Since you're removing this, where would the SPL get it's altname from? Does the
> env need an update?
> 

I chose to remove the logic to share the current alt name with the host,
as that seemed a bit unnecessary to me.

>>
>> diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
>> index 17738ef99fb..a32d97d0974 100644
>> --- a/common/spl/spl_ram.c
>> +++ b/common/spl/spl_ram.c
>> @@ -121,11 +121,6 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
>>   	if (IS_ENABLED(CONFIG_SPL_LOAD_FIT)) {
>>   		addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
>>   				      CONFIG_SPL_LOAD_FIT_ADDRESS);
>> -
>> -#ifdef CONFIG_SPL_PCI_DFU
>> -		if (spl_boot_device() == BOOT_DEVICE_PCIE)
> 
> This would change the address used for SPL to SPL_LOAD_FIT_ADDRESS, is this
> intended?
> 

Yes, the address now can be used as CONFIG_SPL_LOAD_FIT_ADDRESS. As
"dfu_alt_info_ram" is configured to use this address,
dfu_write_from_mem_addr() would write the binary to this address.

>>
>> diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
>> index 1ae26ead54d..012c2153ddf 100644
>> --- a/configs/am64x_evm_a53_defconfig
>> +++ b/configs/am64x_evm_a53_defconfig
>> @@ -103,6 +98,10 @@ CONFIG_SPL_CLK=y
>>   CONFIG_SPL_CLK_CCF=y
>>   CONFIG_CLK_CCF=y
>>   CONFIG_CLK_TI_SCI=y
>> +CONFIG_PCI_DFU_VENDOR_ID=0x104c
>> +CONFIG_PCI_DFU_DEVICE_ID=0xb010
>> +CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000
> 
> K3 SoC's use this as SYS_LOAD_ADDR by default, so this line is not strictly
> necessary.
> 

Will remove this.

>>
>> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
>> index b418fefc11f..0d3a09ac55e 100644
>> --- a/drivers/dfu/Kconfig
>> +++ b/drivers/dfu/Kconfig
>> @@ -21,8 +21,6 @@ config PCI_DFU
>>   	  This config enables support to download firmwares on the target
>>   	  over PCI endpoint.
>>   
>> -if PCI_DFU
>> -
> 
> Why is this being removed here? Without any if guards, every DFU supported
> platform would have to provide the values for PCI_DFU_VENDOR_ID etc.
> 

As the below configs have been made common between SPL_PCI_DFU and
PCI_DFU, I thought to remove this guard to make them visible to
SPL_PCI_DFU. I will guard this with if PCI_DFU || SPL_PCI_DFU

>>
>> diff --git a/include/dfu.h b/include/dfu.h
>> index 4fbea95460e..3ca9454e9f9 100644
>> --- a/include/dfu.h
>> +++ b/include/dfu.h
>> @@ -451,13 +451,14 @@ int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
>>   
>>   #if CONFIG_IS_ENABLED(PCI_DFU)
>>   /**
>> - * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
>> + * pci_dfu_transfer() - set up PCI EP controller and perform DFU transfers
>>    *
>>    * @controller_index: index of the PCI EP controller to configure
>> + * @is_spl: true if the DFU transfer is for SPL, false otherwise
>>    *
>>    * Return: 0 on success, negative errno on failure
>>    */
>> -int pci_dfu_setup(int controller_index);
>> +int pci_dfu_transfer(int controller_index, bool is_spl);
> 
> This refactor can go as a separate patch in the series alongside the changes
> to spl_dfu_cmd.

Sorry I didn't understood this part. Can you please elaborate?

> 

