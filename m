Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1086606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 02:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KYysWNQR;
	dkim=pass (2048-bit key, unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256 header.s=selector1 header.b=g6J8peXb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF5B483D5B;
	Thu, 10 Dec 2026 02:05:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E20DBTu5bJgn; Thu, 10 Dec 2026 02:05:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2ED5B83D54
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796868358;
	b=E9yMIHRHmPgh+6GwuDnolgyUXl6zsGf6/VIR7/wc7Aku+o1e2NlglVccZBFYJPBpyE5j
	 XsQiqrC3hBrB2SqBUcKypHp+Y48GuM+LAaAUPsluLF8LlwmgDSE9NAUt6ddCUOrIc0T8q
	 h32JOcrmcTLn6TqpYaAF7DldAHGUBSdTuu8pVV0nQx+67WJY1bwRjtQwpE7r0NPfyONIs
	 2lHPFYBV2RXlwbsJ8tyDuL67nngdtgDs1Jhs1xpQSRE7jl038sOR5dkAe0Aw/4UD/PBkI
	 0A0V257WNy1u3+Cd35xqZP1WR/Gt35KaCzJiFX0OELdSlUmKQ3c6EUgyl3mSJvn67/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796868358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BESS-ID:X-BESS-VER:X-BESS-Apparent-Source-IP:X-BESS-Parts:
	 X-BESS-Outbound-Spam-Score:X-BESS-Outbound-Spam-Report:
	 X-BESS-Outbound-Spam-Status:X-BESS-BRTS-Status:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JMRMpjw/iLVJ1N53n2rbZAzMA4GzdT6EaHjOxcHNPcM=;
	b=CY7C68OIY1svd+TA3mEP/MXpa9kvbwxQdNJsjBWu/Wtg7s5zKMzubgvzdWyc1Prnefgr
	 XZIODXgSUfBrPjbZPh24Vu6fy1rGE1nUNv9Y1JTLvMLPCHK5FGKNIk8/sCLjp5rwIbFf/
	 ihD+yOF2HP9GYeoiArs3XY2WgzO6xVvJq8bRyXx+p54BrbUsmmxDwuFdMNTz6ItLhm4eL
	 /K3AINKhMpuXyspAUnHSTVjLKEqVz2mtH2+Dq5/3RQ7Ge9jKf5PI1Kq22OqLgPhCMXUjN
	 UAs+SHyFsr9/xTvHdvcR1uyJGaKTbjVpDro9FOAzJySqNpjmglfOy0xW9sRrI0+5/1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796868358;
	bh=JMRMpjw/iLVJ1N53n2rbZAzMA4GzdT6EaHjOxcHNPcM=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KYysWNQRdbis0qlyqspblrMZf5BG9/c+zKO2BvPJCIfJDO8JSGwDMM833ajiNByWP
	 PWaiKHaqf2+DsiLEG4GgBjjoNgaxzVgfOvxEdaz5fVwVYJQcYbHzy53g7U9UL4edMY
	 xWuTUX54I6dhDvuhJDEn5R48DecNtnS7Y0b5k5rEw2zcNaqQ0xHIb9GaboLqVkjb3G
	 uSODbp3G3fkAxuKGDefapk6V4IxSPsBKI1PCld1ZmGChqibJjItyaKfTNVyhy0bLZV
	 7o8WEEGeb1BoS8W6ZcydGcVGbsNb94ky9SLjDFZ2NPqiABE/Vbv5fTb2hjgxrz1Gsv
	 GGMi2EwDJIXcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2ED5B83D54;
	Thu, 10 Dec 2026 02:05:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B7DBE426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:28:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B51BB4060D
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:28:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gh3_YJOHp9Vy for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 23:28:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CE9144062C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=209.222.82.137
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.222.82.137;
 helo=outbound-ip199b.ess.barracuda.com; envelope-from=arturo.buzarra@digi.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=digi.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=digi.com header.i=@digi.com header.a=rsa-sha256
 header.s=selector1 header.b=g6J8peXb
Received: from outbound-ip199b.ess.barracuda.com
 (outbound-ip199b.ess.barracuda.com [209.222.82.137])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE9144062C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 23:28:28 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11021111.outbound.protection.outlook.com
 [40.93.194.111]) by mx-outbound45-129.us-east-2c.ess.aws.cudaops.com
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 09 Dec 2026 23:28:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digi.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JMRMpjw/iLVJ1N53n2rbZAzMA4GzdT6EaHjOxcHNPcM=;
 b=g6J8peXbv0oVUlrm+GOpoowSjis9mtQ92L3o/R2iY0g67DnAZXBjeBX+jnEGg8UeYRwb6UzIYjerJNmBCpBQcMHubuYv1xjyVvjlRqPEy3Avoz/cUupDxiGXccI8ngf/tTtq5tO15r1s/Ocjy/tXxN4AL47tHlSnmqqbhB+yw3AZXxw/uC64qw4y3vZwsyuAoPf3nDvqZF/yLdvibXdjkvktiwmK0fkIIsheBFqqJSpqQ+DJzGtUgqVbLR7qG+x8XaR+cDwbiM3IqjRXvYUn4umFBfZcsZ477WswqwRQ19C3AXcFtg3Xo2nOpi//QgDhRv7tyo8yRg4AJ3X5KvjSeA==
Received: from CH5P223CA0022.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::12)
 by IA1PR10MB5897.namprd10.prod.outlook.com (2603:10b6:208:3d7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 22:55:09 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::51) by CH5P223CA0022.outlook.office365.com
 (2603:10b6:610:1f3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 22:55:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 198.51.192.30)
 smtp.mailfrom=digi.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=digi.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 digi.com discourages use of 198.51.192.30 as permitted sender)
Received: from HPK-MSS-XCH19.digi.com (198.51.192.30) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 22:55:07 +0000
Received: from localhost.localdomain (172.26.106.200) by
 HPK-MSS-XCH19.digi.com (10.10.8.195) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Wed, 9 Dec 2026 16:55:00 -0600
From: Arturo Buzarra <arturo.buzarra@digi.com>
To: <u-boot@lists.u-boot-project.org>
CC: <sughosh.ganu@arm.com>, <kory.maincent@bootlin.com>
Subject: [PATCH 2/2] tools: fwumdata: Align NAND metadata writes to page size
Date: Wed, 9 Dec 2026 23:54:38 +0100
Message-ID: <20261209225438.48744-3-arturo.buzarra@digi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209225438.48744-1-arturo.buzarra@digi.com>
References: <20261209225438.48744-1-arturo.buzarra@digi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: HPK-MSS-XCH19.digi.com (10.10.8.195) To
 HPK-MSS-XCH19.digi.com (10.10.8.195)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|IA1PR10MB5897:EE_
X-MS-Office365-Filtering-Correlation-Id: c596f3e4-1f5e-46e1-7b27-08df5647787f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|22082099003|261021123027099003|18002099003|261021130227099003|261026135527099003|261028144727099003|261022115727099003|261022105027099003|261009223027099003|10067099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261021135927099003|261022113327099003|261026130827099003|261026140227099003|261021133027099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: Fn08T1zcGMBgpDF9bIaMLPkC5qNvkS1Dy6pA3UGbt8DA3kHWkq6f/0rnjGq9LjZZRVF4CnMC7BEmop9zaWYaKkoTH3xWiB/cAfwdtvcZbNXS7j3gKtxn2hE6rQjiit+RhTVpjiiPM1VLP9YV1pfKF/fxNkZfTSxmqiebpcvncFlHDO8rTyX/xI7lUU4+np/r1xidxMPJa4JNJ8C+6/bltSbddyn0MZ88gmWAJ54cbcTPO2z5FnZH/SJaX9kc8nHa9vIQOj7hfF0BFYSyArADyZPZGhswpw2i89WRDG17F+RnGmA1/rTI4NpkJs4wkoQ6/6WPS4DeKKnxeDHoWXyieIQ8BZLPZV84RCfnakL07j1VjgqzqQmeVI2besIIUj7NQ+bnnLCJzt1Mvk4bRMSKya0z1KYYrNQfP9NQv+mvplMcU9ksGY67FwPJptfurqHSn83igq9rW3VwRk70Y+EGlgYz9tajxqKWomFakbL+sinyje8EhjjXj8hhwvOV4fHwJ6zbG3zQFmX+HC8EtcDyfSkQM6H5705EFA+F05qLbjClazc8SP53lp4DI4/GdR0PbAqtajRUKwzquz90/BRa9UP0p6YW8KljiIjdOJgSE3s+WqaeklYMvx/touOyoIIpdwT7CgcrBG7cOTCK/s34vCBrjUh2CU9DXsC9Uv+vmCChwvrv1KG1B1jpWybr3Q3kzvWVC+Q+bEVAtiVfVth/ow==
X-Forefront-Antispam-Report: CIP:198.51.192.30; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:HPK-MSS-XCH19.digi.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(22082099003)(261021123027099003)(18002099003)(261021130227099003)(261026135527099003)(261028144727099003)(261022115727099003)(261022105027099003)(261009223027099003)(10067099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021135927099003)(261022113327099003)(261026130827099003)(261026140227099003)(261021133027099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: M+hNc7OI0HxafSGznSh+QpYQNLi+cs6bWawMDuSBDL8GCOyAHqjkbVkHVjN+OAf+mKzEnGVVjpQL7x05oUJE1U/mR+ETWSmXubXPbTk6z/vhJqOHF2WsnyAbVBSh+OLZNAOysz3lI/AGDptFyfIWXyCV0kRYoITCikkbevCGg/hdPo5u+Ca6mRaM2PAJ4k0kQ96qiZ0i1m2kVdLImSn0QG1ITWR/B7IDr3qTuQt9xHd50es7WoVP2UuWpVV6kN+8LzlJGmjUmYJCei/t2lkBsvkOt9jo4YGmxDkQNnNKuYxlhji6+OfzlFM30qONebf3pRUn84SiZAy3dw6j0X6N54QUEPwsWrMNTzfwivg5AfzDxfnLvb/bdAWBxG5OCBOREW/DqfF8L6F/gp5+aLyflbWqJEumCdlChuy7DgVgpdghkJYKhVIBHksNPCLaUB9C
X-Exchange-RoutingPolicyChecked: I6bQVjzxcISQ9kg5K0DRCw8WSYMdT5rADOjtry0SMGo+H3hfbfUKRDHagIh1a04OpKt6smzJjNS45ceSDGj4jaoxLwLO2B+ZNtEP+j3ecWdDdT5C6xYbbPpRh4VYVkiQsyghuEJuYT8PTgDG7F3X6OeE2/U/wPQn2CvMG9xp5PYfswakI9vRjialMgYjfs9rrgKVyr6iIN5k17R39IMetO202euo51IZA/j/g9FK8v+qb6q/O9+/gG99XvoyAe6Tjr7Lc0j6zZwti8BHExFCGzWpBj4ycJavw7q9KOfvh6OFVSk3PM6mC0qS2q4sUMl3/QvaYwGTjtky5PfHaWRwnw==
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:55:07.3834 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c596f3e4-1f5e-46e1-7b27-08df5647787f
X-MS-Exchange-CrossTenant-Id: abb4cdb7-1b7e-483e-a143-7ebfd1184b9e
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=abb4cdb7-1b7e-483e-a143-7ebfd1184b9e; Ip=[198.51.192.30];
 Helo=[HPK-MSS-XCH19.digi.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB5897
X-OriginatorOrg: digi.com
X-BESS-ID: 1796858907-111649-30315-9217-1
X-BESS-VER: 2019.1_20261207.2037
X-BESS-Apparent-Source-IP: 40.93.194.111
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVsYG5oZAVgZQ0CjNNCU5LTE52d
 zc0MA8yTLVKNnUwDItzSDRyCLFMs1IqTYWACiBmtdBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2,
 rules version 3.2.2.278181 [from 
 cloudscan19-232.us-east-2b.ess.aws.cudaops.com]
 Rule breakdown below
 pts rule name              description
 ---- ---------------------- --------------------------------
 0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS112744 scores of
 KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status: 1
X-Mailman-Approved-At: Thu, 10 Dec 2026 02:05:55 +0000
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

Raw NAND may reject metadata writes whose length is not a multiple
of the minimum write size, leaving the metadata erased.

Validate and pad the write to a page boundary before erasing.

Signed-off-by: Arturo Buzarra <arturo.buzarra@digi.com>
---
 tools/fwumdata_src/fwumdata.c | 62 +++++++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 10 deletions(-)

diff --git a/tools/fwumdata_src/fwumdata.c b/tools/fwumdata_src/fwumdata.c
index 7f89902dfd0..799c55ead58 100644
--- a/tools/fwumdata_src/fwumdata.c
+++ b/tools/fwumdata_src/fwumdata.c
@@ -26,10 +26,11 @@
 #include <getopt.h>
 #include <stdio.h>
 #include <unistd.h>
 #include <mtd/mtd-user.h>
 #include <sys/ioctl.h>
+#include <sys/param.h>
 #include <u-boot/crc.h>
 #include "fwumdata.h"
 
 /* Device configuration */
 struct fwumdata_device {
@@ -196,33 +197,74 @@ static int read_device(struct fwumdata_device *dev, void *buf, size_t count)
 }
 
 static int write_device(struct fwumdata_device *dev, const void *buf,
 			size_t count)
 {
-	int ret;
+	size_t program_size = count;
+	unsigned char *padded_buf = NULL;
+	int ret = 0;
 	ssize_t written;
 
-	/* Erase if MTD device */
 	if (dev->is_mtd) {
-		ret = mtd_erase(dev->fd, dev->devoff, dev->erase_size);
+		struct mtd_info_user info;
+
+		if (ioctl(dev->fd, MEMGETINFO, &info) < 0) {
+			ret = errno;
+			fprintf(stderr, "%s: MEMGETINFO failed: %s\n",
+				dev->devname, strerror(ret));
+			return -ret;
+		}
+
+		if (mtd_type_is_nand_user(&info)) {
+			if (!info.writesize || dev->devoff < 0 ||
+			    dev->devoff % info.writesize ||
+			    dev->devoff >= info.size ||
+			    dev->erase_size > info.size - dev->devoff) {
+				fprintf(stderr, "%s: Invalid NAND write geometry\n",
+					dev->devname);
+				return -EINVAL;
+			}
+
+			program_size = roundup(count, info.writesize);
+			if (!program_size || program_size < count ||
+			    program_size > dev->erase_size) {
+				fprintf(stderr, "%s: Invalid NAND write length\n",
+					dev->devname);
+				return -EINVAL;
+			}
+
+			if (program_size != count) {
+				padded_buf = malloc(program_size);
+				if (!padded_buf)
+					return -ENOMEM;
+				memset(padded_buf, 0xff, program_size);
+				memcpy(padded_buf, buf, count);
+			}
+		}
+	}
+
+	if (dev->is_mtd) {
+		ret = -mtd_erase(dev->fd, dev->devoff, dev->erase_size);
 		if (ret)
-			return ret;
+			goto out;
 	}
 
 	if (lseek(dev->fd, dev->devoff, SEEK_SET) < 0) {
-		fprintf(stderr, "Seek failed: %s\n", strerror(errno));
-		return -errno;
+		ret = errno;
+		fprintf(stderr, "Seek failed: %s\n", strerror(ret));
+		goto out;
 	}
 
-	written = write(dev->fd, buf, count);
-	if (written < 0 || (size_t)written != count) {
+	written = write(dev->fd, padded_buf ? padded_buf : buf, program_size);
+	if (written < 0 || (size_t)written != program_size) {
 		ret = written < 0 ? errno : EIO;
 		fprintf(stderr, "Write failed: %s\n", strerror(ret));
-		return -ret;
 	}
 
-	return 0;
+out:
+	free(padded_buf);
+	return -ret;
 }
 
 /* Metadata operations */
 static int validate_crc(struct fwu_mdata *mdata, size_t size)
 {
-- 
2.34.1

