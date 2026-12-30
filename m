Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8F2606A682
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L5t24wUD;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hTLGYOjO;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XcFQF7+j
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78821606A0;
	Wed, 30 Dec 2026 05:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mKKF95ltW0tM; Wed, 30 Dec 2026 05:53:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8DCAB60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610038;
	b=YKNRSgO/Yx46HfsEwJYZ+xAKbQiPkMAbdHQ/s+4L7C0/A6omLFNsF/xyjBGinlNsbbp7
	 SbmGy1QjZU4cNFg0P4G4HVMcF3fRd10svyLJCEDwK/WK0uUS4t8X3AvAijVfg3ovw8gBJ
	 dq+OlYfpeJ1j+f9cfcHfoL5als8H7Tyi7wpH1qSAKYy1WsvFGJ/8LdvH1ShCMSjmgyJdq
	 Qk/tdg/mrAmP9JzgEOBa0VBCO2YmtQhq92LM6l3DP7mdsJc95PNAh6PF6MPE901SQXLks
	 VJAmW4Rzb3fx+8xT3DjlCStnvUi/6lrjRPVbdarX3RVSrksX/0rXV58Pld/77Z47yww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610038;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=VD0HmobuMWw1DMV2lSL2wQE4piuSoT9Cf8hpe7sMtDU=;
	b=X7Vhqn3kwNBoxejnQIsRxxfVH/p4c150iwVENPPw10c57exyNpIR1w5sqWtAb5AXbWSl
	 wBaKEAfn5+Ilb1nd7xCtiFjUjF5+ufS3dj0SId4FgtUGitGkXSIr1OwstWR5INPEQ3fOV
	 JgE76h16Y7VztUhTREQDJLLH+sYfn2A/zf2rTbIMVnjxwBkCiFrjau38hxJHGQtfrKZfg
	 Fyj+XPIUWPusb0gQLXn5NYx68Z1/kNcfswhUAeRa7Sj5Dt11xwgCovnT5WIFzyfDCDeJU
	 h4nPyvcnb2RrapozEE39PwzTpIplKR65iy9wjgyYtGmyarR6cHb7yCFz8JaY2HAgdiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610038;
	bh=VD0HmobuMWw1DMV2lSL2wQE4piuSoT9Cf8hpe7sMtDU=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L5t24wUDgVmDcD97V7OuKga6tyaVf/294cNhZF5d8KZiukEP2kjhRAi4HI+E0dPGe
	 2AXVzIxLMTVTHkK4aJmECo0VfVyCqzbsoZtlbP9iKP+JK9Vhi6AAjAiJHXtOcC+vBS
	 MrTJB9tAZXXqARmS5rPk1srH8B1SIc75PBcKaqHgXkTDC/6bMkOmkQIzPIimQB0O7/
	 vu/7HDkTAI1NQStGXzWUMtFJhftTxLtRKq4Rog3MOJBYPcpIEyar5PXoNP6qHfD/ax
	 d0lVXuFTmMu4y+FaMfgg1/jBIh5i2YUg70lGRPT09Q0kxeXkosMpbBzOdoV3dVQqVy
	 5X7iJUHY0kn3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8DCAB60661;
	Wed, 30 Dec 2026 05:53:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 328771A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 17F2C80865
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HJGDAvPJm-gP for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:53:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A8D3C8085F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=hTLGYOjO; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=XcFQF7+j
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A8D3C8085F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:53:55 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU2S9Th2466945; Tue, 29 Dec 2026 23:53:47 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=VD0HmobuMWw1DMV2lSL2wQE4piuSoT9Cf8hpe7sMt
 DU=; b=hTLGYOjOEfaUgXbzvCXEMlHctcCmaIWZ8PtZEI5NemeS9bmFNw6KfgWUc
 mrbKV1kRHywGDfDg3bcgfwVx9Qjl+d0dN9GEbSYsuctS2IGChVnN46CFs0JpcORY
 p0bv081/fsZmfHlEW6A6NT+ohPYFe6+yaGtoUCMm7xVz6yGhK7rFYjI23EemooBn
 wiDMAKKOKOGPnc+CZSn0YNYD8TBZarNYcuh6Uc/wbN6V/VerKyVn8fVi++KU7ctn
 MwETWOIwiJd0RgVXfdIeXvC2jLrzcAYnDJCdZh6OAJX3Zx9Anawg5reI7yIceno3
 ulm50LbHQtXiVGeLNfaRtOj0u5Mkg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com
 (mail-southcentralusazon11011040.outbound.protection.outlook.com
 [40.93.194.40])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvs6wrny5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:53:46 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VD0HmobuMWw1DMV2lSL2wQE4piuSoT9Cf8hpe7sMtDU=;
 b=XcFQF7+jVcNpwI79o7zYBCrSFvFuNhDWzI4MsMc+xC5wnYWWanJOlfuaEPm7oAXwInCEkcTSMh9RP8EVBbeb0OcjKrkIKOzW0/pvYDlGzgqD6n6a6FUBI1Cw6JNhq6R5fT8UHjb16FZjYTRSc4RGO8F0d+wxe51uBIIx8YkmpaU=
Received: from MW4PR03CA0355.namprd03.prod.outlook.com (2603:10b6:303:dc::30)
 by SJ2PR10MB6992.namprd10.prod.outlook.com (2603:10b6:a03:4ce::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:53:42 +0000
Received: from MWH0EPF000D8952.namprd05.prod.outlook.com
 (2603:10b6:303:dc:cafe::2a) by MW4PR03CA0355.outlook.office365.com
 (2603:10b6:303:dc::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 05:53:42 +0000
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
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 05:53:41 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:03 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:02 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:02 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpkn2082048;
 Tue, 29 Dec 2026 23:52:57 -0600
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
Subject: [PATCH v2 1/6] common: dfu: move pci endpoint setup to common/dfu.c
Date: Wed, 30 Dec 2026 11:22:45 +0530
Message-ID: <20261230055250.948122-2-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D8952:EE_|SJ2PR10MB6992:EE_
X-MS-Office365-Filtering-Correlation-Id: ffd40cce-54c0-4f37-2f89-08df663941db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|82310400026|261223233116899003|36860700016|23010399003|1800799024|56012099006|921020|22082099003|18002099003|261022115727099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: KSD6umvfFWmnOI05X4elYbZ4YDeGPOExQIUUTb+yNsHo18Fp9jHaS7JDViq4S8e6TJFsN5K+31p09RiZvx0dSKACRxVThVOsu5RlfS9GzGvahlFDuE18+M7Z05gQqTlDlouU5kh4nh5j5Z/oa1vtmIllhsrpioHrCgOU2B9SlmRRar7b6ukFCWR8AkWnoVfjUlFuAqfbVYKC+GiZussv1B85/5nlLvrGXKrZIRsdYJYO5InaMRnYlIg+kdECZ2/Cwy1l9cvgUxfTzXQwyxubs610v9avjDwz4jigduf1H0VkLPjKh0wSSr3vXOyH29m0PkELqE8/425ZAPVocIia6cy5P6bIBUJIm2RXWoElMVESaFa8/b7Z1s3Hp4/RICbBSL3zX/NUbYGVIgMY/3mutdMtBGwStEbHR1mkp2de4M4AYKNUApvNcEFqK8GJQ1MWRp+PrmZh14nKGnX0MobUNrXbKVhfhDTvBY/1bb1oyggQhXYIi9RQUtcwgsy6HdpmyTvtX2MCKL+4zelMFQqErkV0C0mRx5jHovy4i6Nej8JxBBdRTJEClnHIa6wzi/5ZzvWAq0QITTXja+CQvnR8zH9nn8br4PsrRj2n4VyrooxzEnMra6WkOP7kzgCusjizTAS7nW2o+l/t7iXGPZdfqKHH1H4L1HZxpOHWIC31XeP8US5HH5OHgYyIz5F67G8oOM0qTss78cjOH/LCtfKnLOfAJflYqQ0HN6b0J4TzmFIDEN8u3uBrseHAjuGey5Tw
X-Forefront-Antispam-Report: CIP:198.47.21.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet201.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(921020)(22082099003)(18002099003)(261022115727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vgc52l+nyk4Zqiy4YrEiYIty5p+jFdopeRpwJFJ6CAWAFORk2AtEjQaFZVrIgVSDpi5IrHy6vkJXeDYppHhOTgXxOKQb5tOue9EJUgI4TZT5Kcb5OBC2i+XBj2feAeyLgOd0LRtFm5ClhZT+juZ57b39u0m7JIM1LlkPcOwGv6kWg+XUDySVB/2zLQSgN3+i1FnKzH4OT7coxZFrRI22kevWwfrY/slgvREdWOargWgeRzBorZhl8h4XUwBbZtH7b2bWon3fILS7yTcLL4QQtHcdhHTmM9MzbXgACX6t44fSbSOisLHynEtHffVFf1HGOUHchrZAXM949MTVXmelUWcScX2xkigK7hOk22HUihb4KN2k3VcL/PDiMnhruFJxnqgw0qgR+FIVD0nYiO+FINvQWlJtjSVvkWQi9UkTUS28Xmla3MfmtcE7SPFEikxW
X-Exchange-RoutingPolicyChecked: Uw/nc1IJuy5GjsbprGHofsALBY9Sdgjsa5YiiP3h760fiMyk4zory331uWJGhkb+9vf75yCKi9I+N2E7UtHCexfidmWDev1wwlo0nEHCMm5LHv2YsMMbIhm+Zcktz8ASxbgeH7W34uNo9QbMNlKqcXnk6YBwLPFCAL6mVMTPBS6VVd9ScaXF/z9p6whLq3jzxt3CiOh6ZKEc2Q4qdMIuSYKDazj+iEL/NkRDMKiKq45irld9GZQfUa+bNrkN/hjvSopq/94NtQjKPvbBJvDIrMwBSdQ/aUfvlBmk9VLwzUOH269/zBhlB1QvtS1loN6NL8vBZaFWICZESbFKJ95fUg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:41.2699 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ffd40cce-54c0-4f37-2f89-08df663941db
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.195];
 Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000D8952.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR10MB6992
X-Authority-Analysis: v=2.4 cv=efuo7LEH c=1 sm=1 tr=0 ts=6b349c6a cx=c_pps
 a=lexSm1xfraBw67q2grWtcw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=EwNbDucP51KJ7TrQeOoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX6Dxlu9ne9gdV
 p2Xvd1Nvk/sw2nYWVGFUf/QpXu5L7us+5YEn7RE6656punrxkWb67nxI+/Kbp+elD+bZoWIem+D
 waeQtz6doL+o327V7SZT/Y18aWLRarI=
X-Proofpoint-ORIG-GUID: mZgpNxN2U5qeENmiPQHYJPM7_DlvfKuq
X-Proofpoint-GUID: mZgpNxN2U5qeENmiPQHYJPM7_DlvfKuq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX0e/bHZFmRkhN
 Rw/o0cxx74G7iXZKvmpMuJPwl48FMTAViMzchT/q6VhWTH+XCP5kjSt3VteEaOK7ZO98IazJnq3
 m3XA+QuDB5kwbFY/BTu0WsfX0AnA8fNdX91GeGpmB5ScRgYVsD7ifWYnPFs3YucFq1RHhuz3lA+
 MNkWKlri2PcyY14kw3NZtH6Dho4VOqf/MlBHWAATFnlGqzJ4iJ32hTvddZKrEuxKPcZYbiQIpgj
 R/UNO+NBHyPn8+qCmrjrqBpsOwWnVWArFV58CEgnBSje3RhPHjTSgNZTAMKK+Jd3OKTIf/zQ6rj
 2aa0VI06H3b0PrjDIB32PNj3W0zqT19Xpg4Zu4oHEs8ugX0mvp1mMkdC4UUQIM54rPltUTdBoD2
 QZpqZ+WidJTHVX3ESJWN7x4AYhuT6GonsMpP/4UpdeEuGUJNEU9166UeHxiJ9awpIuH4Mmp31OV
 hPS+xRIW5yrmzJ9vFwQ==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 phishscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300023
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

Move the PCI endpoint setup sequence (pci_ep_write_header,
pci_ep_set_bar, pci_ep_start) from common/spl/spl_dfu.c into
a new shared pci_dfu_setup() function in common/dfu.c.

This makes the setup logic available to both SPL and U-Boot
proper without duplication, in preparation for adding PCI DFU
support to the dfu command in U-Boot proper.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 common/Makefile      |  4 +++-
 common/dfu.c         | 54 ++++++++++++++++++++++++++++++++++++++++++++
 common/spl/spl_dfu.c | 43 ++---------------------------------
 include/dfu.h        | 11 +++++++++
 4 files changed, 70 insertions(+), 42 deletions(-)

diff --git a/common/Makefile b/common/Makefile
index d62ea34599ed..6f088b20aef8 100644
--- a/common/Makefile
+++ b/common/Makefile
@@ -56,7 +56,9 @@ obj-$(CONFIG_$(PHASE_)BLOBLIST) += bloblist.o
 
 ifdef CONFIG_XPL_BUILD
 ifdef CONFIG_SPL_DFU
-obj-$(CONFIG_DFU_OVER_USB) += dfu.o
+ifneq ($(CONFIG_DFU_OVER_USB)$(CONFIG_SPL_PCI_DFU),)
+obj-y += dfu.o
+endif
 endif
 obj-$(CONFIG_SPL_NET) += miiphyutil.o
 
diff --git a/common/dfu.c b/common/dfu.c
index 1af8194139c3..cc297da14bb1 100644
--- a/common/dfu.c
+++ b/common/dfu.c
@@ -19,7 +19,11 @@
 #include <usb.h>
 #include <net.h>
 #include <linux/printk.h>
+#include <linux/kconfig.h>
+#include <dm/uclass.h>
+#include <pci_ep.h>
 
+#ifdef CONFIG_DFU_OVER_USB
 int run_usb_dnl_gadget(int usbctrl_index, char *usb_dnl_gadget)
 {
 	bool dfu_reset = false;
@@ -118,3 +122,53 @@ err_detach:
 
 	return ret;
 }
+#endif /* CONFIG_DFU_OVER_USB */
+
+#if CONFIG_IS_ENABLED(PCI_DFU)
+int pci_dfu_setup(int controller_index)
+{
+	struct pci_ep_header hdr = {};
+	struct pci_bar bar = {};
+	struct udevice *dev;
+	int ret;
+
+	uclass_get_device_by_seq(UCLASS_PCI_EP, controller_index, &dev);
+	if (!dev) {
+		pr_err("Failed to get pci ep device\n");
+		return -ENODEV;
+	}
+
+	hdr.vendorid = CONFIG_VAL(PCI_DFU_VENDOR_ID);
+	hdr.deviceid = CONFIG_VAL(PCI_DFU_DEVICE_ID);
+	hdr.baseclass_code = PCI_BASE_CLASS_MEMORY;
+	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
+
+	ret = pci_ep_write_header(dev, 0, &hdr);
+	if (ret) {
+		pr_err("Failed to write header: %d\n", ret);
+		return ret;
+	}
+
+	bar.barno = BAR_0;
+	bar.phys_addr = (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRESS);
+	bar.flags = PCI_BASE_ADDRESS_SPACE_MEMORY |
+		    PCI_BASE_ADDRESS_MEM_TYPE_32  |
+		    PCI_BASE_ADDRESS_MEM_PREFETCH;
+
+	bar.size = CONFIG_VAL(PCI_DFU_BAR_SIZE);
+
+	ret = pci_ep_set_bar(dev, 0, &bar);
+	if (ret) {
+		pr_err("Failed to set bar: %d\n", ret);
+		return ret;
+	}
+
+	ret = pci_ep_start(dev);
+	if (ret) {
+		pr_err("Failed to start ep: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+#endif /* PCI_DFU */
diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
index 7d21bb4d16ac..eba88246f0f2 100644
--- a/common/spl/spl_dfu.c
+++ b/common/spl/spl_dfu.c
@@ -15,8 +15,6 @@
 #include <usb.h>
 #include <dfu.h>
 #include <linux/printk.h>
-#include <pci_ep.h>
-#include <dm/uclass.h>
 #include <cpu_func.h>
 #include <linux/io.h>
 
@@ -48,49 +46,12 @@ static int dfu_over_pcie(void)
 {
 	u32 offset, magic_word;
 	volatile void *addr;
-	struct udevice *dev;
-	struct pci_bar bar;
-	struct pci_ep_header hdr;
-	uint fn = 0;
 	int ret;
 	char *bootphase;
 
-	uclass_get_device_by_seq(UCLASS_PCI_EP, 0, &dev);
-	if (!dev) {
-		pr_err("Failed to get pci ep device\n");
-		return -ENODEV;
-	}
-
-	hdr.deviceid = CONFIG_SPL_PCI_DFU_DEVICE_ID;
-	hdr.vendorid = CONFIG_SPL_PCI_DFU_VENDOR_ID;
-	hdr.baseclass_code = PCI_BASE_CLASS_MEMORY;
-	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
-
-	ret = pci_ep_write_header(dev, fn, &hdr);
-	if (ret) {
-		pr_err("Failed to write header: %d\n", ret);
+	ret = pci_dfu_setup(0);
+	if (ret)
 		return ret;
-	}
-
-	bar.barno = BAR_0;
-	bar.phys_addr = (dma_addr_t)CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
-	bar.flags = PCI_BASE_ADDRESS_SPACE_MEMORY |
-			  PCI_BASE_ADDRESS_MEM_TYPE_32 |
-			  PCI_BASE_ADDRESS_MEM_PREFETCH;
-
-	bar.size = CONFIG_SPL_PCI_DFU_BAR_SIZE;
-
-	ret = pci_ep_set_bar(dev, fn, &bar);
-	if (ret) {
-		pr_err("Failed to set bar: %d\n", ret);
-		return ret;
-	}
-
-	ret = pci_ep_start(dev);
-	if (ret) {
-		pr_err("Failed to start ep: %d\n", ret);
-		return ret;
-	}
 
 	addr = (void *)CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
 	offset = CONFIG_SPL_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
diff --git a/include/dfu.h b/include/dfu.h
index 80593a906fd2..4fbea95460ef 100644
--- a/include/dfu.h
+++ b/include/dfu.h
@@ -449,6 +449,17 @@ static inline void dfu_set_defer_flush(struct dfu_entity *dfu)
  */
 int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
 
+#if CONFIG_IS_ENABLED(PCI_DFU)
+/**
+ * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
+ *
+ * @controller_index: index of the PCI EP controller to configure
+ *
+ * Return: 0 on success, negative errno on failure
+ */
+int pci_dfu_setup(int controller_index);
+#endif
+
 /* Device specific */
 /* Each entity has 5 arguments in maximum. */
 #define DFU_MAX_ENTITY_ARGS	5
-- 
2.34.1

