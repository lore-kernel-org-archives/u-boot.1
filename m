Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4C2606A695
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 03:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aeMU8E/L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 209C480DC1;
	Wed, 23 Dec 2026 03:33:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lwvpCgGXaEqf; Wed, 23 Dec 2026 03:33:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4AAE780AD0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797996828;
	b=ijr+1XPbs8b0LPe0RdCkwDaE6msL1JkGeG6D2RcQWbRlcacJ5rmXLWQCwIWkoz7r1/aU
	 S1EIeinkE9OyjnQxRpfc9/fkWZVv4um/UOU6lBc9Ihbc2omgu5cHMXgfX7sMc/Kaq++fF
	 Ni9KQBlCA5X+2c0rtC6tLEzvPltRCONzLQgRZQjApB3KjZ5NRY7QNyST7BJINNf3j9ISe
	 2RSxB7MUgrQLZAheBBUOY6oPgDGVkAS7DQ4p+RJb4isgtVQIuVeRFYKDnnJlqm3g5nStl
	 /5AjhSSf2zzuXtH//Iyx9KDEIFOKq5g0edT1naW5yYH8hc/OX36jW0hBj5qPXjxWyrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797996828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=b67ISBuxu5YM5S64rbtfmYwDqxU2ZBq1J22IaN4CB/8=;
	b=sqlPQHtkg4YkjJB8sXK463iniUGMSd6vLCZWw3eGVHkcw0xcDuAdkBThM0TBg1wsk7G/
	 9NGwBPS+plTWgD6khzRtam1Q863Tcu1WXq6frK6K2Mr2HFqZbBBQ7FZ1M1Ju75cZUeLHB
	 U0VsPbE5NJPc3buTGi2WeMf9gUCxayAsoSiH10JzKtd4eW9Saa6f4cBU/z3u+4uZllO9n
	 nQlXMdtgDauM+GsgL3jiklHgJH4rewrZTBKD+XFw2OREYBUt1y0FGaUMTXzIr8DJYqcHl
	 cxiDl15P55TUIlW26ftuTS1Lo09yURLVMKBs+QkoD0RO4coMCVtLTjFzWDzNBze4ySQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797996828;
	bh=b67ISBuxu5YM5S64rbtfmYwDqxU2ZBq1J22IaN4CB/8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aeMU8E/LQ2rgqLM7vILm1HxcwNtoE0VRpZIRVlDpz9Ns4crqD05BRD89LPLP/DkFY
	 z8WyY1GljtXEPnACXyIqSkjE4gWrlP6RHCbU3rCeWuHxsa+P5zwjgLYb4z5/f+AQlF
	 fZDIp/6X5KkWbaVmnu1ItPuFmBjqmrxC30Vuwx5l7L7GR1LRyrvJn8QLJzFXm2Xg3L
	 Uv6De8g/B1zqjQ9cE5thDL+MAKDTTmUrtJMpvfZMVcYNz5Z+NUXm9iLTSJCwIsOidv
	 CNgvJlPO6wz86ckBjUnJUPCMjuji7GjH9Fq6kFFNAlEDtWrZzk0JFXZ+Z8gM4EQpOT
	 tM0Xx73XFzVCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4AAE780AD0;
	Wed, 23 Dec 2026 03:33:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 158BF352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF70280AD6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ihuVq1GFfCD3 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 03:33:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB3B380AD0
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::718"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::718;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20718.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::718])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BB3B380AD0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:44 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0503.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 03:33:41 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 03:33:41 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, quentin.schulz@cherry.de, sjg@chromium.org,
 marek.vasut+renesas@mailbox.org, iwamatsu@nigauri.org,
 neil.armstrong@linaro.org, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 0/2] dm: read: Return u32 from dev_read_u32_default()
Date: Wed, 23 Dec 2026 11:32:28 +0800
Message-ID: <20261223033230.2956214-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0027.CHNPR01.prod.partner.outlook.cn (10.2.8.20)
 To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn (10.43.32.82)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0503:EE_
X-MS-Office365-Filtering-Correlation-Id: 2687f2a1-0e26-4832-a9d4-08df60a589ee
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|376014|56012099006|38350700014|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: qqa98WYeDrL/nB8/qoi0ulySmty0U2HFDQX1yCU7QISo8ufYZylLUKHTVrTleZrAp6UrselCpNO+R1bWmNMr175oJi0AU9XabD+DEPurPerFnAe6vfg0J9LWHD7UOqXBiY0Vlwfbxa31gIfVV1K1coguGhwJ6bVEUzuoj16C2kVv2JFnPnKkP88+DtxklyvD7I4qtjs9xlTcemYI0OGFp8fKkO5HKCZZAwbcqWBfqK7gzdBopgdwy/fl9hQmnP/ujafs4meIeFwsB5GGgiOngDMB0ldNAmtqo5ysI014waYrQG6sOnKyksVqHSxawg1MsEsRSrpuiEUHxonpzX7lAVu7eZTPvB557v3jcQUFvY0ZSmYJIo3NQUSdl3LYYJmnKKRyl1vaYwkQ8L536BY4gXB6xi6JvGA4ui38L6rpYyihzbL/ZtuvJ8kRM9dkPeQHTx2ssmT4Np1Sf4YbbpcMux3aloa0ms2lrZdWiCtxSHuaeR0u+RG6iATSfrbL1xhIY+kGRCW8lIuQ3/ghZKhXhSnvGnvm6vWpJ47n3oL2UKrLNZRMQYllMV2qGGWLPsYz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(56012099006)(38350700014)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XQljVYvCZYUDbhr2cqxFecGgj6jGcX9m+5z1DJCnLizVUaSouafEbGfYuzrg?=
 =?us-ascii?Q?XcM9FecwQBCtDTay9mKN+YAKMm5icbzZxVZvGM00AQWo/Pzq+2jN7T6r5JaL?=
 =?us-ascii?Q?LB1TpvBa7T19PADN4OfDQwRVLhU2WGYUfEyvZNG9LuXoA3c8cFiIQTefdDVO?=
 =?us-ascii?Q?VJNRhzvxsBgtNY+tjaQcNsEna/LN+T4OEmMD3U+8vGN7jeGdBhQ8Gde350E5?=
 =?us-ascii?Q?I9tSm+RYeDZZDYRvTesiyKz5No/Z6+1O0v0CMNw6ERl86RWBXQuFnFlKmv5e?=
 =?us-ascii?Q?wfCaT1UfTs0iRVonH2b/Nf13ZvLGx3mx6Fmcy8WeEplWJnSgfvFy9KPJpg2F?=
 =?us-ascii?Q?qUwuWTfGFOeOZjPIH5sZnWGL4teib/KbZWtIAz39IM4y8xyYjkY407A2zERT?=
 =?us-ascii?Q?3ClF7nre3leK4p6IvaouDrpBooWVFqCknqD5rnqlxHV6vGQper/5eYb/2ZsT?=
 =?us-ascii?Q?TUjrTykACJsF1n/YWGLfysIh3KaHtI0jAjL/wtRAiGeZtokA7LyMkmgcFuBo?=
 =?us-ascii?Q?e33rtFfvvZSUa9spfStHCBa1nKutkg32AOwIgE6LEJDKZ30MkL2498bBr1OZ?=
 =?us-ascii?Q?lg1WCnmbDlMWFP1PXbO+W+cCgH5tgEG2YJ39ZZQnQA3Y3QPAFMq8OF/7qCM6?=
 =?us-ascii?Q?m+mBnGl8OTMhhl7zDBTvC7GoNG/1P3xaDMaTG/ja3L1JMSOLVEgAKCvkhnIc?=
 =?us-ascii?Q?loTTqcBA2rTrfZiDsoARNKwIAfsSDNnNtYOXGsWV3WG0HCCZAA1hKvdcpJJY?=
 =?us-ascii?Q?Vs6lTvZmjvANhFVWKtaSL3yZFb4d95xEgYyvdUbeMC8HVW9in/Se1XHzfddo?=
 =?us-ascii?Q?YODqNL38WZacR3Ui6zchj6SECeGSFPJKgBMrsT3ELBn0HbWeiN+FWSpuE8de?=
 =?us-ascii?Q?a2cIr8W/rjG0i/guAAEkGhH9VRhxXlaZ2bcTPRQvyduKZF4IwBFsteEPdJZB?=
 =?us-ascii?Q?EJ9UMg+/m6W19pJlzG8+U8m8QGOQbOaCahgm1x1cD7GFQefIH7VrnofO7ALh?=
 =?us-ascii?Q?aL9ASmAVfEXSKOpe44udH0VwW2SMe0GOg70w2+BNLy6qLeMgg3rpKju3L8sg?=
 =?us-ascii?Q?eLna0xRRTu3N2uWB1o5q9Q8QVfNm7VyqFryU3VjIBvFTV4v9oN32EWKDj5W0?=
 =?us-ascii?Q?5MClHIRcTZIjq9T36zcd/V1u345H8oZZLgIJG/Fmm4QsFe22hmRRcXbgb3PA?=
 =?us-ascii?Q?hVhuKfH8RbAjqM6ZxRoCTAjqN68awJ7mJIiJrSdacz1Egx2tkgQBaaFhT7yJ?=
 =?us-ascii?Q?wHiZprD4jOW7R0nXBkfZbKmc0LuKBI92LDs4QGkL5o/R/MYeSr3PVrnvq1o4?=
 =?us-ascii?Q?NT8h51D5D5gozCTHHv2GzaLIKBfRSJcvE/5aUosc2nTmXmPRx83Vx6H8nzZQ?=
 =?us-ascii?Q?Yxslmn9lcKtn1V4qvIL9l88MSDiH5NrEuvKA0Ry5AqfZxv+0CzjaOPq5Km+/?=
 =?us-ascii?Q?mg7y84X3HzYsfiKdgV1RrDEtus4IcoloBOu6fbXKoUT2h9uN0KluHXhM4wyM?=
 =?us-ascii?Q?kKc7UiwX7crdRQYNksu8ytyq6sPdB26FEd4tgIO41XDQPh5eWZyUeq1kZlY+?=
 =?us-ascii?Q?hnkHxAsfdhHlX2u3FkTds9iO+zw/gDDtdWYudQQteRZg1Gbyn4QK7tHYJZHg?=
 =?us-ascii?Q?gFa8sCIZoyHLB+qwcoWKAgIKTszHkzfgv7R0amA8RcYfPe50fK1hJaMlAIFT?=
 =?us-ascii?Q?ppFLl5Drf66vNNzg3qS7iGsjC1MvwwCy6Mtfbya8kYaVwX0wZIFY/YA4/60O?=
 =?us-ascii?Q?dqwGck6CmB2j/K3OJewnpxHPeodDA6g=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2687f2a1-0e26-4832-a9d4-08df60a589ee
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:33:41.1967 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lAd5qQVa80hKQH0QCWd7rzW4cT7Xc2vL8qsufsKkuo/MmgPLdOJWQoK715N7ambuEXNngeBSXR2fcugglWu1/OnaLYzGYP5ml9KacbbTrmc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0503
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The inline dev_read_u32_default() returns int where the out-of-line one
returns u32. Patch 1 fixes the one caller that only builds with the int
return, patch 2 changes the return type.

Changes in v2:
- New patch 1, fixes the r8a779g3_sparrowhawk build (Tom)
- Patch 2: add Quentin's Reviewed-by

v1: https://lore.kernel.org/u-boot/20261209084007.3181029-1-joshua.yeong@starfivetech.com/

Joshua Yeong (2):
  pci: pcie-rcar-gen4: Use clamp_t() for max-link-speed
  dm: read: Return u32 from dev_read_u32_default()

 drivers/pci/pci-rcar-gen4.c | 6 +++---
 include/dm/read.h           | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

-- 
2.43.0

