Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABA9606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EPsf1zuN;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=aNAjO8Rg;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=D/uH6hHT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2623540540;
	Wed, 30 Dec 2026 05:54:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ztk2mPCjNDwa; Wed, 30 Dec 2026 05:54:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DEE0640525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610065;
	b=YndrIJNx3qIjHoP/ljNlGDy/Q2k419bUFwlraEZ3dRBIFFPfWuvSaz88qB5o/0de79dD
	 nTuqOR+T37afIyfCspSZxBuWQ0z5NMEKdFoRf8diOC/xLLxPZbWa5+YF46doIg1UA/QC+
	 yWM+k0DLM5HJhXICFtWHQUlkOsXJtMZusRl082lPYKbpBSYRCweHNXWe6qXXvMfnGjmIP
	 B2e9aBxGqE9panZfEMZRcfLEEYYepXZZ0eB1rU8CGTQq33lHBZGUR4vJ2wTG7e3MTu+h1
	 Adt1iufFa1Em8Scr1UTqTgY4i4BmQ9+qWNi1DZC9/MrcuhtHVqXaJyMoGoTs7dvkjSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610065;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W1q8r2xODGXRFjKPJAuaFWtnqtDpMSKvv/lNmu4dXJQ=;
	b=b8ixgs14HSczVZryWkxwmtV5kffENpNzyf2DWBc4BOW+yviHfrLnKZSCgxs0Kjh1s6r/
	 7FRnwL5DXra7Szm3xE9wmC5HUZ/m9ZYELbYYLO5YHFT1M4ud7lxRzNvpfNAvaLaAw8sxs
	 KoWbKQwmz11aR3JEi5Urjmn3+T4iMGdGkgBWALlaXmGhrduMjsP0IyABxDJhx+DQrvYuP
	 9KSX5hdaocRJyMrGnYQaIwEmN3xjwkfql9kAqSAyMZFe+GwPMIQFImSdlDs4tHI47uF5P
	 yf6/23Lax05sOfs1KlD7B+dMA5MtZ3j9fRFT26ZWjTWeGpRXHQbrQ1GSSufENN+0LLg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610065;
	bh=W1q8r2xODGXRFjKPJAuaFWtnqtDpMSKvv/lNmu4dXJQ=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EPsf1zuNIofg+SMHdhJxyv9MNldL0tU2zUy/PqaRVdaAsxDhHxvX4f2heZ+1gpPaj
	 7h7EL2Lh1mY9Kw6gGbkLu5I7Tek6ww8tOwHvjbGBViwa0FD0SR2tnh2yP5oZxc98u0
	 pFjBJFsg67LhBh17upqhBt9ZV8fYT/oesutLi3ALFkrcxumeRxYFYX66OLFQCOjbWT
	 ufyGXPp0p6XK5QeYZFY+1RAqY2wmvHyv8h1Foak9FMLIq/ogQTSM6SsSQDSnuqBoEv
	 Zt56jlDTTl66Sjo6q0fGMCRm0o8AcrFIZ6iyOHex1LTpgQPJDAFYiW/u3A3RNMugL3
	 f8eYSgNWN7J5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEE0640525;
	Wed, 30 Dec 2026 05:54:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD09B3F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9EB4840135
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ha6fpCz-Axv8 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:54:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A6CBC400A8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=aNAjO8Rg; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=D/uH6hHT
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A6CBC400A8
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:22 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BU1ewlp2366807;
 Tue, 29 Dec 2026 23:54:12 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=W1q8r2xODGXRFjKPJAuaFWtnqtDpMSKvv/lNmu4dX
 JQ=; b=aNAjO8Rgo3m/+CjinyiA53C4z9FPuVaNHA7TkA+1JnCXMqAzwpwy2em2q
 Ow6kfkzhWDhjEGL+s4kWcD0bBzkevdVXqVFccCDtW9/vZCjZwBe9VQCrSwy0Lw9G
 wfX+fCqT1br5S9+0vfe+8wqTDNxJu0XiCY4BDTqHDfbhgj2BsSxKGuwFdLkzru7d
 RejUsy9W7jTL6iuWRLUwdPMmJwgLzqwZSdrxifcq/bMYh87MhYyIMPm8adSfQigZ
 Hb/spp478ytZ1KHNmSR+Y2KylMyX74aj8Qfm+/G/AgOWdL0szX9by93u2staV8PJ
 tHwYqndFcYpBI2qlud45jQhK1LtOw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013031.outbound.protection.outlook.com
 [40.107.201.31])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jva8pmq3t-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:54:09 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W1q8r2xODGXRFjKPJAuaFWtnqtDpMSKvv/lNmu4dXJQ=;
 b=D/uH6hHTDCOG+7H0e1LtrHjeAqHYrCS0ZtQIqbQ0CkYuw9rTm3OOtJVTV1tbJHwC7VVQjwCJ6X5lfF7Tgc5CqbDetn5V30M89bYRW9bdGRgdQuVxPIx2fD2X4D2qrIh9/HCm1YaaycJAvpUl5b9wxb6hjqrYWdmTvAqboNic7Vs=
Received: from BLAPR03CA0140.namprd03.prod.outlook.com (2603:10b6:208:32e::25)
 by IA1PR10MB7287.namprd10.prod.outlook.com (2603:10b6:208:3fa::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 05:54:04 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::44) by BLAPR03CA0140.outlook.office365.com
 (2603:10b6:208:32e::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 30 Dec 2026 05:54:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 05:54:02 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:25 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:25 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:25 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpkr2082048;
 Tue, 29 Dec 2026 23:53:20 -0600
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
Subject: [PATCH v2 5/6] doc: dfu_pci: Add documentation for DFU over PCI at
 U-Boot proper
Date: Wed, 30 Dec 2026 11:22:49 +0530
Message-ID: <20261230055250.948122-6-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|IA1PR10MB7287:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a9c03b9-c714-49bb-4149-08df66394ecd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|1800799024|36860700016|376014|82310400026|261223233116899003|18002099003|22082099003|921020|10067099003|261021121427099003|261022115727099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261022113327099003|261009223027099003|261028144727099003|261102123227099003|6133799003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: oPgsVXCa5PxP8EBRqFdXd4iGj7V+cqXShpmbb4BWb/MQzlQ1/0i9aB/KDNwvvpbVVq4YtacGW1b7akd9k8NIFarqIDkb4Y5OVokUk/pPmb29fZtDE4g89DAI1L0fkOG3jqIVj1LHFdCVOrZfuQAJqCIZuf8ii2wWrkbtNLBfFSg/bnDL9CtEeNmZDAwHN5DAgt7DD/CcpkrTgeYxHfnUVHrDRon70jn1rEDrUyMAIAqZK3df/1DroZGvu1kGqbnwQe1Ht90rS7UynE4RXVCvRJMMC1RoAz/dfAWJgJAQJjjbTwihnuEixSutWcmHWmcJz2Q8KoV25WiMB5GXgV1Fhx4Uc3VIvNXPT9l4PZGS+M+IHVvVwrgfnlr5i+OWvilNNS8apUEfgUn/KQZg9FMDNCd03SghXcy+JS1eGQNksCHKU8PVcSUS5rll8dys11F38cHq0OgCAWAjPCc+GswOnr2hYxk/3SgKbXrCAWgsOQQmo6baQh54e/NaBsH50JmXSW4Lmg2F7zESLRROEKeKgFKfFIqN66XbAVExxSM9ZMDHLhFqe1HZY7mOG3USJyw9eeaK8FWFpem9BL9p1pVrGHj2fHY/aZ/7lKQ15q6pVqGzkVIR2kWIXMxC/Y4pIpALlObfHiVWlmZ7JmoOjV5EuqgJAlQQycuCbIarfeH9zx6mLtFCbDzjzcEFkN5ppH9Kh8AAMaznPOjWz0yKvQsFcp+M9zBUeGpyWHHtKlFPcFCtFvs1HGwfApRSTLnNlFnF
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(921020)(10067099003)(261021121427099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022113327099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: GZx0L/GtP49Mdx/a7HiQnrthhH42R1XWAKaQy01SKd3bsImZWlMK9kyvp/JZwE9xYM+mNTGETk6bvYTygR0ZWqonu97huj5bKnl5LEScy6812VinTee//igx652l/hFJKo6TYBZaCCWt5sm/RSVdbEMMtpwVY9KY23EnqRtFNQZwlL8r2eSKvjMAnLW5+E5WXegrPUihNyeastU0S5zrHOft64ynO8wqd/FFtXq7wpqTY7Of2J+IAOe0SaixjkuYnlf250sXNMM/J290etH4mcQVdTThVR8YwJ0ZqmraIZmSdGmNP3V5W9b1n0+TA6+n+0sJxL4NkJRMaJJPGpad9bvbQqLuMhec600jXAjqbe0O110d6IBX137H4HmFXwtNX/r8HA+MGrq+rF5LJ37V0v7BUg8qBMmrjdO1l/2lKItccWATp5+m1/7jEMjdRSd9
X-Exchange-RoutingPolicyChecked: P80ef82eEW6Xbr+g0Drte2DtOZ4vWz3O2VkfQbsgW0xS/u+mBUFSYSWjlsm/gzT3ZFQ/R++OCbXGYIjWQQBCbYCGv7EOiOt19BUUPNygeCb9nj7ijnjY0e21vs4H1+z433ux2GM2AfZQs0wyUwdy/Dw867zmsi/8hHzGaeuAh0XTTcvy5hL5JRokwxN+Y9OKFbP2eLKkFCrS1m6NjbGOn98JF5aJJnBp5rQJ+d9Wt2H3KgMfDlkdRkceoZeAX2woQC3Ww4DHAma3Phyg6PBa8wHSn181neXRYlfVavYRDxkX2897OQQK/j74MIajsGNAzFV0tdWtoiLVrXHFA2VNeQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:54:02.9877 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a9c03b9-c714-49bb-4149-08df66394ecd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB7287
X-Authority-Analysis: v=2.4 cv=Ed5d0/mC c=1 sm=1 tr=0 ts=6b349c84 cx=c_pps
 a=nW9vh20j/mJxMPy+qbWKBA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=sozttTNsAAAA:8 a=2hac5TFQAAAA:8 a=9Zfn5J9facCZWg1qnVUA:9
 a=tCVMktztKd9I568dn6Ha:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX4h7ya1X1tFA2
 9pbkQsAJOIHNkztHPU7byjS02IvetCk8nFoDlP+5T9yuRxP+cT9Tk0AdHSUNeZ/QMpjFuSZ5/TK
 43IN1Cni888w9P0cdPjBBgtNnTX+pj4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX4aUanZkr73Rm
 ydorNfNuXrMti+DjCB9y9it6FCBfyKr7yKIfmJ7kMAAmy26eGbQhqJbi+LA9+lEdulg+WwqLri2
 wak4ptuLlij7dV6UCtscxaJPwli/pJJStA2zWxO3u/j4AiOT79n6+BC+sXrf3Z2diYBVuLSsHKp
 YjPKi4AUIos/6aDxbZiOWEMFGMRguVPEN597nOo0ZcHpaQkfhtJR1l/7P0u/tyRvzzHTbrlTlf4
 VPP7GAP/FIGOklAdsq2sGXr663dQ28d+bzQoy+2O586C1Z5iRaeJXgOTTfoK0EqTwnNA+DC5nKp
 Vk4a7L3fA2f5XpTkYNuFVJtnHsni/1fz7rSbcZNWahsv12ryOe6tiT/iWnLH+To9vlq+5Gk3l2T
 0mliMwtTbDTadX2Ntx93fY6n0AwTXIPbKM2LkG+x2Jp3RHsQw8y0j+H3n+6xFskFBUEejvOInUx
 mzVS1gBesP7lS8SsuEA==
X-Proofpoint-GUID: 1RZ2h22gTPYLBTlpTP47-7MsDeNOwpm5
X-Proofpoint-ORIG-GUID: 1RZ2h22gTPYLBTlpTP47-7MsDeNOwpm5
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add documentation for DFU command extension to support DFU over PCI.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
Reviewed-by: Anshul Dalal <anshul@vominov.com>
---
 doc/usage/dfu.rst     |   1 +
 doc/usage/dfu_pci.rst | 239 ++++++++++++++++++++++++++++++++++++++++++
 doc/usage/index.rst   |   1 +
 3 files changed, 241 insertions(+)
 create mode 100644 doc/usage/dfu_pci.rst

diff --git a/doc/usage/dfu.rst b/doc/usage/dfu.rst
index 987f287b483e..96a47c42309e 100644
--- a/doc/usage/dfu.rst
+++ b/doc/usage/dfu.rst
@@ -31,6 +31,7 @@ Today the supported DFU backends are:
 
 These DFU backends are also used by
 
+- DFU over PCI (see :doc:`dfu_pci`)
 - the dfutftp (see README.dfutftp)
 - the thordown command (cmd/thordown.c and gadget/f_thor.c)
 
diff --git a/doc/usage/dfu_pci.rst b/doc/usage/dfu_pci.rst
new file mode 100644
index 000000000000..3361cb2a8d98
--- /dev/null
+++ b/doc/usage/dfu_pci.rst
@@ -0,0 +1,239 @@
+.. SPDX-License-Identifier: GPL-2.0-only OR MIT
+.. sectionauthor:: Aksh Garg <a-garg7@ti.com>
+
+DFU over PCI
+============
+
+Overview
+--------
+
+Traditionally, DFU operates over USB (see :doc:`dfu`), where a device enters
+DFU mode and allows a host to upload firmware images via the USB interface.
+The same DFU framework is extended to operate over PCI, allowing a host
+(Root Complex) to upload the firmware images over PCI.
+
+The target device, whose firmware images need to be updated, acts as a PCI
+endpoint, exposing a BAR window. The connected host writes images directly
+into that window and signals completion with a magic word. Any alternate
+defined in *dfu_alt_info* can be transferred to the configured backend
+(eMMC, NAND, RAM, etc.) using DFU over PCI, which uses the existing DFU
+entity framework at the backend.
+
+For each image transfer, the host writes the following fields into the BAR
+window:
+
+.. code-block:: none
+
+   BAR + 0                   image data
+   BAR + bar_size - 72       alternate name
+   BAR + bar_size - 8        image size in bytes
+   BAR + bar_size - 4        magic word
+
+Endpoint Configuration
+----------------------
+
+The following configuration options must be set in the target's U-Boot configuration:
+
+- ``CONFIG_DFU_OVER_PCI``: Enables DFU over PCI
+- ``CONFIG_PCI_DFU_VENDOR_ID``: PCI vendor ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_DEVICE_ID``: PCI device ID advertised by the endpoint
+- ``CONFIG_PCI_DFU_MAGIC_WORD``: Magic word written by Root Complex to signal image transfer completion
+- ``CONFIG_PCI_DFU_BAR_ADDRESS``: Physical address of the PCI DFU staging buffer
+- ``CONFIG_PCI_DFU_BAR_SIZE``: Size of the PCI BAR for DFU image download
+
+U-Boot command
+--------------
+
+The `dfu` command is extended with a `pci` transport keyword:
+
+.. code-block:: none
+
+   dfu pci <PCI_controller> [<interface> <dev>] [<timeout>] [list]
+
+where
+
+PCI_controller
+   Index of the PCI endpoint controller.
+
+interface
+   Storage backend.
+
+dev
+   Device number for the chosen interface.
+
+timeout
+   Inactivity timeout in seconds (requires CONFIG_DFU_TIMEOUT).
+
+list
+   Print the available alternates from *dfu_alt_info*.
+
+The same *dfu_alt_info* format, and storage backends documented in :doc:`dfu`
+apply unchanged. `dfu` command is extended with a `pci` transport keyword.
+The usage on the command on target device is otherwise identical to the USB
+transport.
+
+Sample Host Application
+-----------------------
+
+The following C program can be used on the host to transfer the images:
+
+.. code-block:: c
+
+   /*
+    * pcie_dfu_util.c - Host-side utility to send firmware images to a
+    * U-Boot DFU endpoint over PCI.
+    *
+    * Usage:
+    *   pcie_dfu_util <bar_address> <alt_name> <image_file>
+    *
+    *   bar_address - The base address of the BAR to which the image will be transferred.
+    *   alt_name    - DFU alternate name matching an entry in "dfu_alt_info" on the target.
+    *   image_file  - Path to the image file to send.
+    */
+
+   #include <stdio.h>
+   #include <stdlib.h>
+   #include <stdint.h>
+   #include <string.h>
+   #include <fcntl.h>
+   #include <unistd.h>
+   #include <sys/mman.h>
+
+   #define MAP_SIZE         0x400000
+
+   #define ALT_NAME_SIZE    32
+   #define IMAGE_SIZE_LEN   4
+   #define MAGIC_WORD_SIZE  4
+   #define CTRL_SIZE        (ALT_NAME_SIZE + IMAGE_SIZE_LEN + MAGIC_WORD_SIZE)
+
+   #define PCI_DFU_MAGIC_WORD  0xdeadbeef
+
+   int main(int argc, char *argv[])
+   {
+      volatile uint32_t *magic_word_ptr, *image_size_ptr;
+      unsigned long bar_address, magic_word_offset;
+      const char *alt_name, *image_file;
+      volatile char *alt_name_buf;
+      unsigned char *image_mem;
+      unsigned int magic_word;
+      void *bar_map_base;
+      long file_size;
+      int fd_mem, i;
+      FILE *fptr;
+
+      if (argc != 4) {
+         printf("Usage: %s <bar_address> <alt_name> <image_file>\n", argv[0]);
+         return 0;
+      }
+
+      bar_address = strtoul(argv[1], NULL, 16);
+      alt_name = argv[2];
+      image_file = argv[3];
+
+      printf("BAR Address: 0x%lx\n", bar_address);
+      printf("Alt Name: %s\n", alt_name);
+      printf("Image File: %s\n", image_file);
+
+      if (strlen(alt_name) >= ALT_NAME_SIZE) {
+         printf("alt_name too long (max %d chars)\n", ALT_NAME_SIZE - 1);
+         return -1;
+      }
+
+      magic_word_offset = MAP_SIZE - MAGIC_WORD_SIZE;
+      magic_word = PCI_DFU_MAGIC_WORD;
+
+      fd_mem = open("/dev/mem", O_RDWR | O_SYNC);
+      if (fd_mem == -1) {
+         printf("failed to open /dev/mem\n");
+         return -1;
+      }
+
+      bar_map_base = mmap(0, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED,
+                          fd_mem, bar_address);
+      if (bar_map_base == (void *)-1) {
+         printf("failed to map BAR\n");
+         return -1;
+      }
+
+      fptr = fopen(image_file, "rb");
+      if (!fptr) {
+         printf("failed to read image file");
+         return -1;
+      }
+
+      fseek(fptr, 0, SEEK_END);
+      file_size = ftell(fptr);
+      rewind(fptr);
+
+      if (file_size > MAP_SIZE - CTRL_SIZE) {
+         printf("error: image size %ld exceeds max allowed %ld bytes\n",
+                file_size, (long)(MAP_SIZE - CTRL_SIZE));
+         return -1;
+      }
+
+      image_mem = (unsigned char *)malloc(file_size);
+      if (!image_mem) {
+         printf("failed to allocate memory for image\n");
+         return -1;
+      }
+
+      if (fread(image_mem, 1, file_size, fptr) != file_size) {
+         printf("failed to read image file into memory\n");
+         return -1;
+      }
+
+      alt_name_buf   = (volatile char *)bar_map_base + MAP_SIZE - CTRL_SIZE;
+      image_size_ptr = (volatile uint32_t *)((char *)bar_map_base + MAP_SIZE -
+                                             IMAGE_SIZE_LEN - MAGIC_WORD_SIZE);
+      magic_word_ptr = (volatile uint32_t *)((char *)bar_map_base +
+                                             magic_word_offset);
+
+      for (i = 0; i < file_size; i++)
+         *((char *)bar_map_base + i) = image_mem[i];
+
+      for (i = 0; alt_name[i] && i < ALT_NAME_SIZE - 1; i++)
+         alt_name_buf[i] = alt_name[i];
+
+      *image_size_ptr = (uint32_t)file_size;
+      *magic_word_ptr = magic_word;
+
+      printf("Transferred %s (%ld bytes) as alt '%s' to endpoint\n",
+             image_file, file_size, alt_name);
+
+      return 0;
+   }
+
+This application copies the image to the endpoint's BAR memory region and
+writes the necessary control words to signal image transfer completion.
+
+Example
+-------
+
+This example shows how to use DFU over PCI to flash bootloaders to SD/MMC
+on the target (TI J784S4 EVM):
+
+.. code-block:: none
+
+   => mmc dev 0
+   => mmc dev 1
+   => mmc list
+   => setenv dfu_alt_info "tiboot3.bin fat 1 1; tispl.bin fat 1 1; u-boot.img fat 1 1"
+   => dfu pci 0 mmc 1
+
+Follow the below steps on the host to transfer the images to the target:
+
+.. code-block:: bash
+
+   # Enumerate the endpoint
+   echo 1 > /sys/bus/pci/devices/0000:00:00.0/rescan
+
+   # Enable memory access on the endpoint
+   setpci -s 0000:01:00.0 COMMAND=0x02
+
+   # Retrieve the BAR address of BAR0 (used to transfer the binary) of the RAM memory endpoint
+   bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"
+
+   # Transfer each image
+   sudo ./pcie_dfu_util $bar_address tiboot3.bin tiboot3.bin
+   sudo ./pcie_dfu_util $bar_address tispl.bin tispl.bin
+   sudo ./pcie_dfu_util $bar_address u-boot.img u-boot.img
diff --git a/doc/usage/index.rst b/doc/usage/index.rst
index b5df9359a6ae..99c53431d60e 100644
--- a/doc/usage/index.rst
+++ b/doc/usage/index.rst
@@ -7,6 +7,7 @@ Use U-Boot
    spl_boot
    blkmap
    dfu
+   dfu_pci
    environment
    fdt_overlays
    fit/index
-- 
2.34.1

