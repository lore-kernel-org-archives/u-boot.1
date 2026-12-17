Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0692A606A681
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cJovPluv;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CSKwpUkb;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=mlNNkxbr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0CB3082224;
	Thu, 17 Dec 2026 20:17:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RwVfiJ1jiC-S; Thu, 17 Dec 2026 20:17:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 715C28221B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538668;
	b=fx14JyoihsiE1/J2D6vDvZE0WtQu9F/2uSEya8A/3K7kGha+Re4tgGnY2Bsrrbx5Kf8J
	 5ePwScmGzzxlVeWw/+A1z5o1M25XQJwC/nXVkeWPydLazRKtjkC8tjJIJJQI5WGlbQ36i
	 c4ENmm0Re47gxri+v1uFl8LvdBE9RubLaIcPIH1QpLD63Gwlo51P4GSHK8gXA2uXZh49C
	 OiNBX3XkVP7qwYClci3eMIsXYXXniU9bv1PKWBSqJxoTd918Yc8s7B0seKG8+xoFqNI0E
	 B4JGyMHdhsAPVLwBJtaMYsaVEwsZhRFdnCS1yz2DClUubSIj0/2GYzicS2FZB68aD+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:To:Subject:Date:Message-ID:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i7y2y/5JM9EiY4iGgEDnXZ9QsS1Mak4B4RVSbOVF+IQ=;
	b=KHeylBVBqR7Xll9iKnewVRi6NnRU/WzAraRqS5uD/APFhta/REpL8ay1moTA5IXauL4q
	 KTj6XpDnpD9zG2Jzg/+1Hh43kMr4gEPmze6RgysYtuCMe391A75k/jvVYlTrN343mrnoA
	 B4aXFLDlEi392F0FiMncxvYCInmBd6jTm9erEt7vwkf6Vdcjw8ldlJ2EtogQcF/DLhDX/
	 On/JKuQihZIPpEJ/deP3toyPh1bkPV4C0xMqdYUXY4kbZAn+BuZkiKcRvjFgvOkfOWDDm
	 lj9Fc0nr++TU/RHUduGOCbbRC8pUdZ8mWLTrwIH0Z6EIfT4TvtT1cx1UtfJkVbbhr6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538668;
	bh=i7y2y/5JM9EiY4iGgEDnXZ9QsS1Mak4B4RVSbOVF+IQ=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cJovPluv0RFMvDS6tkwK8awJWUHB30SKbEfeNhT9oEVh8J7qAcjezcU6p7RE9x+dN
	 bDR2AZT6wc2o8HmjYciU3S5FBs056cXhp/yMMWSDVBH9Hp5TN1RgULYavOX1H4M1l6
	 6vqPdBQCg3cBNTsyfti4pAoT0EwKm0llUBkiqLuQZXN8kl2awzq2Kghy4LDtOA/48i
	 9VKJvLkTsNfBliZRMqwHsqQJk9rOHvHsKvRXnL8ksYT/lmWauw+IdlQBZnrxGBpzx0
	 2TqWHb67abYL88cv406MkmsPc8YyL7UeSlVe7XLgHRARxL71Cigbwd1hGNUOs/26Wz
	 Fyp7vxJtxF3tQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 715C28221B;
	Thu, 17 Dec 2026 20:17:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 546B02A8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:17:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45E3340CB5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lhfCGClR_ego for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:17:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB69B40D71
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=reatmon@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CSKwpUkb; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=mlNNkxbr
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB69B40D71
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:17:44 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJambe3776594; Thu, 17 Dec 2026 14:17:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=i7y2y/5JM9EiY
 4iGgEDnXZ9QsS1Mak4B4RVSbOVF+IQ=; b=CSKwpUkbpAI3hxzQJ3XgZgkYRXY8W
 P/pl/6XY0Q6KdDxuzYtNhBH86IewOxkgjrbc9/BPZRRlvAN/IjYr1YuRXuM+ah8i
 rN5DaYMmVe5Bf2o0PaoXtEv+YWgnJX1/TN148RzUdCQwg2Jo38hVetGJs/Ii+a4C
 D8WPGW8ZEPe7t65C99N5EN9yeoXSRxc8K+yQFsGmXZXD38PyAVyHB0qmmI1nUI8b
 pPMEqIwwUsFVfzH2jR9nFZ2F1Ouy17VJH2lRLrBTwplCXPOHlH2YtRuuxueVTl/w
 RvMMdF1kp0PzYsfg0SWANmQli3D68sAOsYSsN/tiRCAH4WDsSe6MLytQg==
Received: from cy7pr03cu001.outbound.protection.outlook.com
 (mail-westcentralusazon11010001.outbound.protection.outlook.com
 [40.93.198.1])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jm6htnmtb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 17 Dec 2026 14:17:42 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i7y2y/5JM9EiY4iGgEDnXZ9QsS1Mak4B4RVSbOVF+IQ=;
 b=mlNNkxbrG4TNPJTWTTJbSymP19ZdqRlE818SowCUA3SrNMhuvvE6Z0hNEZ+XWua45aHUDVwjWkpOspI3vFrWiYqkvGzdwSV1e3VvMhhSQdCDoYoP9ALPjhf2870BX5VKsYWWPeuUFZDsdvsFbYrRcIvLB4Lo+KCbkhRsZ4bPoug=
Received: from PH8PR20CA0023.namprd20.prod.outlook.com (2603:10b6:510:23c::29)
 by SA1PR10MB6495.namprd10.prod.outlook.com (2603:10b6:806:2b1::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:17:36 +0000
Received: from PH5PEPF0000002A.namprd04.prod.outlook.com
 (2603:10b6:510:23c:cafe::63) by PH8PR20CA0023.outlook.office365.com
 (2603:10b6:510:23c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 20:17:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH5PEPF0000002A.mail.protection.outlook.com (10.167.243.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:17:33 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:17:11 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:17:11 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 14:17:11 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHKHBZm3075675;
 Thu, 17 Dec 2026 14:17:11 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
 (envelope-from <reatmon@ti.com>) id 1xeHuZ-00000000MM6-0taz;
 Thu, 17 Dec 2026 14:17:11 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 <u-boot@lists.u-boot-project.org>
Subject: [PATCH] binman: Allow specifying custom command line arguments
Date: Thu, 17 Dec 2026 14:17:11 -0600
Message-ID: <20261217201711.85927-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002A:EE_|SA1PR10MB6495:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a69d464-a33a-499c-9309-08df5c7ac92c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|56012099006|261009223027099003|6133799003|18002099003|261022075727099003|261026121527099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: hP0AWjFJcYOsJduqJDpeoNlWRVJ9whkx71ydqD6x2dCqvutgC6IA5usctWAVbL1VTIrRKmhhZ2ZquQGAGRQjFPZ1NFmXP0DSvC+WRKXhbqo5c33YmYziKEgo+cESBbJAAAGh9GZYdt5nTV3s8uhiwP5DDBHWZwxkC0no7KWCFPlX+MBzwZt3NQ7eQf6OVoSjuvW7W/d5KHd0dReYCoSXK0uTIaWX8vJjr/RWQMvmd8AxOBmEbN0KH9lkS/DyMSzryfV3Df0wPo/4lVZs+sfCsqQLPOflie7wU6qHeoXiVehJ9m/Pillhcb+DJ1mQ+a7AEgQUmXJr30g5MKtBhp94A8a0sT3WXznM/c3lilSKhaR4rBlPy/No++ZJiy2ATI66CCulvYOisaXARE/zEYf1KV6cLsbspTeeOhYwnR3vJAVikfO+Bt7vKwfi5ykDlwS/NBjPRD6SyCN8B3bODczcp45BGXYloL9qZ9C8GZ0WVjoZpJcrEvDbE0jCyNVlGZI617uolgFEYnwx7e3YwV4al6diILZKQKSLQ9+WBFc1yKhnsKazrpq4/vjJwgwrpoyhY7Ow92qVrOTnEra2PegIFMnlOSTuxobRIZ5eA70bZeOHctqI7OY1hD5IQU9noVylPc8go+CQDRQQPCiw7cPiwilwgHgpxI/wK9Q2UU6HXFrYIZw0d+ldZ/DYGhnRGG7uGIw7BLHuvRtZY03cwdLkhw==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(56012099006)(261009223027099003)(6133799003)(18002099003)(261022075727099003)(261026121527099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MDp+IGuJ9YpqBDjxr7rq2A4hUHSeh0/IDbOl6OSPmtt42poOeiYUb9S4RvofS1FgSeuo2kw8dmCFSSyM0zvlTbFd2DKG25ZEow5iLm1khX9JPYJDhoxvHH91NxN4kx1la/pjT8azTOMA+Gn5wjYdEeWLf6wKoTiBqEfjOGARDsYUVHUqT03MOwnSEe4xftV+HWNMdiKktCIHX2zYjfDhNd8difLVrfoGNJk6mLvq1oX2S2ct4nsd9ckdeqU570EQVRb/eblF1ObkL+SLWVp7wU9xRQUYzv45cldYUZozZJ5xfreb825x3xtiLkZ9zXypv94AmHa9zfoBEyTU4DCJLXpCSjE1tqGfhVDN2DGsTXXWCucR3122OOLCCQsCkuzLA1gGJ837/WsrJJppv38X8p5Wfi+ZZRqraq6Br61zcW6PSmMbgak+c0HCExJY4Tia
X-Exchange-RoutingPolicyChecked: FN6gEY+o0yiufgUP/0tkRgaD3JnJtIc+zsHcTH52Z5iTdtFUQMK/QGjf6omlxVYas0ap2jOnIUYzjZJoc1QJOJr5SN5tjqMJX63xBn2mWcJX3X6d7ODs22xZ091qkzLDnyWjzd/RlhbTx45krl9fFycrooDRGDE/crTBWg6vJCtpF1iTSYqeqMe5DoYhe64zn0f2Bz08wh5wzgmgtS54ZGNvsGzZBHEI3LMBU6W85EqD4uXzlqTtD6+RpCdYoT0hcxbvYGjFwkO/debKOWLa3yyKVpVQpDUmzGkSn4wg8iBfLC1fFmwtEZSJlFMxCZDrGlMCKNTpqLMQYvNMMGr1Aw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:17:33.9738 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a69d464-a33a-499c-9309-08df5c7ac92c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6495
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MCBTYWx0ZWRfX9KWmUw7wMYFw
 HqSVEXKNKiQhuP6E0ghkXYm8LAPmt3nk6mvQdpUR7H8hzm0MmvdYSaFkdU1w01yYTzfmPRPPYZZ
 g8uHM/BraBGGVgjxD+dOE8uN9hWVr4U=
X-Proofpoint-ORIG-GUID: oBeHpgg9ui7g-PQzQ_QgQvgZd4Yndeug
X-Proofpoint-GUID: oBeHpgg9ui7g-PQzQ_QgQvgZd4Yndeug
X-Authority-Analysis: v=2.4 cv=H9pOUOYi c=1 sm=1 tr=0 ts=6b244366 cx=c_pps
 a=GTrFB3HemkLL5/X2VaS9CA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=0j-0iK6jqDY46GyRs54A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MCBTYWx0ZWRfX/Z5sa3iHd+Iy
 VmA7fqmRrS8QtysYH5+v9KkopYHgEojDQvKyK/Pu/4sp5NNJK7KfqDWnyRZOMlmnjNQO4HDmMyz
 ommOHJ7+tIM49wKvHfbuUc07iLU1Vk4SDhzRiM/kBez8QJkxQmb0Etcm5eOBxFMJAA5dV6Abhho
 /mQ1oPNkgWEoiv91s80fhibny46oek4DF0pFIRaON/oIwNUbYIBPfYKx7GeFVzbaLx/8z1izhqM
 FduPaiWXr2zzrngjdd72Pa2oGonAQcZWhyDg4Lj9tHiuH1FqroZMdQDNt6E53hV+4GrS69uKHyz
 8p+lu9yvAXZ0tKAPHSpgJclSnN+32tXvv8PAM+fL3o5vsPbRev1+yTKjC1m8mpIRdwf3zGxfbF7
 CHGZscDa3MtchZGcAQWTId+SqD0Qvq58YXe45LWGYfsidI5k8rqxX5wqNWKbT/Qh4SGVnPpmqL+
 d33k/rkl/9P14s9XEfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0
 lowpriorityscore=0 clxscore=1011 priorityscore=1501 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170080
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

Introduce BINMAN_EXTRA_ARGS that can be used to pass custom arguments to
binman through the Makefile.  There is a need to allow for custom
arguments in some situations and we do not want to add individual support
for all those one off options in the Makefile.  BINMAN_EXTRA_ARGS allows
for a board/company to add these options and tell their users in the
documentation how to specify the custom options.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile b/Makefile
index 7f5d83658d7..854c295bcb6 100644
--- a/Makefile
+++ b/Makefile
@@ -1704,6 +1704,7 @@ cmd_binman = $(srctree)/tools/binman/binman $(if $(BINMAN_DEBUG),-D) \
 		-a vpl-dtb=$(CONFIG_VPL_OF_REAL) \
 		-a pre-load-key-path=${PRE_LOAD_KEY_PATH} \
 		-a of-spl-remove-props=$(CONFIG_OF_SPL_REMOVE_PROPS) \
+		$(BINMAN_EXTRA_ARGS) \
 		$(BINMAN_$(@F))
 
 OBJCOPYFLAGS_u-boot.ldr.hex := -I binary -O ihex
-- 
2.43.0

