Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4F9606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=womdIqwb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 537C6820AC;
	Thu, 17 Dec 2026 05:33:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iovHvO4xO8fh; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 862FF82089
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797485595;
	b=D8A+5uEsYkcJKmVxkAlHIj5O53u0qX+AohlZ5MIcGiGlMdQTrI2MzExb1WM9EaWJcDad
	 5vkfsX/qHjsCizZ7Fr+8p4Q+BtnEPTQlUZPT9IQIS6MLy8cPJC63Xh1BhZ8k/E02XZO5n
	 /eaAqSpaJN4J9xytS8emSKojDvtqwZ6zUO6Cb8Th5Qwo5WODwfnj1dDL+9oirFzpJ2b5U
	 C/ust132ACbt67xcERNLzP7R5pX7YfMfE6zTlyTi2zOJfyjZR5UkXuznfAWoJRquFjwH4
	 lRx5hx3gUJdCMvTKrtfAKbqQmkFc+Zqj72PPEHz+80xA5Xlgz9toukZmKNbK2tMHpPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=au+yeitpjnJI+U+ZjxYFim59pJ/OsG5NqSqG8wpR5fI=;
	b=fHKJSZl1wkn8TXCrAOQKig75mUQSKMZnwBKF/VKBSvTAapcZxxrjUucaiQT87AksjuSq
	 c6Z8iQDjEMG57t6hfywaLaaM7oHz+pYopqy4Yy+bgAqeJtYKh0DEwYKxi+vloLbuVlOIf
	 wGTsJSfoShyFQCWjRL3wH19skxzAacZdo/IARVRQSSDO5Hhz++Fmm5q+HsYiVNgIuMHIG
	 RvvTCSe0SW1GxegJmA7gJvIy7UdEerobnbeCpN/mah+TfBygIly6VPnmfPALzeSU/hRw9
	 2VTaT2EkW25PmIFTHJK0sWKh0kWqrlIQxr9L8Bjz1bVyKo/92H6yUqgcW+Bl1qCkTXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797485595;
	bh=au+yeitpjnJI+U+ZjxYFim59pJ/OsG5NqSqG8wpR5fI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=womdIqwb6SwFKkkSvPkCqk6huH4O/hbiDnFLt6JidvflVMX7KVbonnUq5ON2CFYbN
	 7l6CwKUQYep89POpJ+0Oo2qI66TS2WIAnAiNA3rTfSw8zRVmGnm60zHftR2knz/6JX
	 H63bHY2B0JkcyVzA38z1qKAmuuPQgEz3s/07h+bj4NrFV7jOp9VBpBxBnj7fmmR8o4
	 xyRO5R1PM1iWwus3Uo2O8IHcFQx5qzhgV4csTRoOQjdjC4wkY18Hu7yM47jZh8rSq5
	 8mB3vrpeGK9HldhjBJ+teBOwyD8uoPCFv49u9H5YOY4j+yPHUbI0VCRTIXjyQ4vuUA
	 n56Mi9tGuqMRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 862FF82089;
	Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C9997169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C6D9540208
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fEkpaycToJgz for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:33:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB93A401E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::72e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::72e;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2072e.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::72e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB93A401E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:11 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0629.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:14::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 05:32:58 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 05:32:58 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/3] net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid
 address message
Date: Thu, 17 Dec 2026 13:32:36 +0800
Message-ID: <20261217053238.3855619-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
References: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0629:EE_
X-MS-Office365-Filtering-Correlation-Id: 361a2749-2f17-4400-9c33-08df5bff3567
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|18002099003|22082099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 45wZAkSTGTNJkw/McetyV4DdlqAuuNia00WRHHB/jRvGWm2+hrzzErXRaOznWXTEktR8GKcBHO0OgkELTYP7KkiBCkKE7OnkSdefsyEXdFEq1LOH1afUwoeToMh3lG21J4rmPD+vkTA/nnyRgfbik5fuSmf+J64r8be5OAO0CW0RQIFQZYvnXNKbCbUE/rFZwevq5H/4OVyxXM5ufpJqQ/bkpJvCPS2peDNxl8tw5qARLEM30t7oN9F8tRToAwiHBeXTzk7g2uQkkZdIZQ1nP3ZXbUFc6ng31lIJmMUB88h2APuhsQc/G2g1Sl8JHUKbv6KiUZkM1oFClFQfA2HRRpxygHfp8Q4ahxA+OBM0tiE/jLfENLVylve7f57eYBLq1swiS4WL0BVzZ9kWWsb84oa/Q9q+Vp385xZupw54oUPuf9vXvzCizkgX2ofWyRQTFt7zMas+U/V9NoDiOH89zdnIImt5XLejOsXaB3tkYGNZ4qwwyAKDb+cLvaj09wuq/bpk7idPf9tOjgVhTJKgDKHUVN0qztBjEtoEsZ8a23nJMHgldgn1iexnG9+Iv+yi
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5Fl5AwT5vpFBB7OJI1WjE0rb4Km82vCzCyGfjgJ5Jbrj5bBmLL3aKa5vgc3Z?=
 =?us-ascii?Q?9xmj9yqjDBGeR+giuq7IECk+5Brni0RcsqkIZESmXk1sQR9BoXmLm1LrbzTC?=
 =?us-ascii?Q?JQToA8ZYaIA2kw/2ile22wzX1kqQqZjmN859sWCw/PVq3zFCQ2u02A39wG6R?=
 =?us-ascii?Q?vlWHOfbC3HKlh9KuM8ENuEF/VNXTtxI9Z4Q3zcL7lEYOqCKFVbDF1vHQsfjW?=
 =?us-ascii?Q?YhABA4Fs+OadKOVxZBktBg48eAMUMpsNoJ1Jh+YpaKya1Rl7v9FKYrzt0CeP?=
 =?us-ascii?Q?j1vihCs9tM4Lk5CtSzYZvXXWvp6UvjWhcCN2Mi1WdRvl/UT0FJ/adTaTz1oF?=
 =?us-ascii?Q?L7ESP0Wa08jywU3rgr/Xvd5mlvos7QJJPzYH0fFAVx9jkWr7sw7l6ciDY3Is?=
 =?us-ascii?Q?rBpbAdaMEAY5/aur6y6rlDQxBV1tRYInKcar3sH9pHUpLbRXSHk8xr3P0orl?=
 =?us-ascii?Q?hGw1HpFosxc3gnXgtsDXQpFj/5WJW0lISzvC5CDO1NvTFZn8thkD4qBZQwkD?=
 =?us-ascii?Q?xS3fHEmYm7JDPYiI0kArZcS1lmgI2cV9ul0s979f0kdbo+Wu1olTwc/7KoUt?=
 =?us-ascii?Q?DqTeqVa89M0VTPB15xYG8h562egENE8os1NOuwa++dXxdBDYhAfK/rahXuix?=
 =?us-ascii?Q?g0cIcXU0LuaUb1Og5W6DiFlO3uI3uVNvxCIo7CT81uipVrOMSe2U7t1Fbee9?=
 =?us-ascii?Q?ZtMe3rbPiFfHs9mQmBTbhx73JV/SjekLSB22/r+ga64HCX1OM1l5YQpTxKRn?=
 =?us-ascii?Q?5fpP/bjW1A+DYz56Kk2PsGIWdpnKF6lB2DrKs7wcOjiirPH/U4+AzjBJjZaY?=
 =?us-ascii?Q?J/gV3MB/prpiSBMO0BS0FlxX2GE9/5waIGtCepkU/7bGYzxFRGi8kPXWl2A/?=
 =?us-ascii?Q?TXVI6EMoZcOpgB39ocjCa1LTvFlvIVSGJ5QCk+gFoUZd9PBSiGuJ4lEQnytK?=
 =?us-ascii?Q?FsU336N3fRZs4r3rrkUJIdsOcSAGB4soJM2kxqTZk+dPvns+XnUR5wTHjuUY?=
 =?us-ascii?Q?rh9J9/Y/Sxo5a8Di+0KqOx6DjpKXt41YbgGiqhRN8k6u+sIW4Cx20EgQ+MGS?=
 =?us-ascii?Q?PJiRl/qKcs/u7EUHr0p5gFeVzK0PT/vQUgom/SjBJYFRNhvibMv4hhVydk/8?=
 =?us-ascii?Q?YUB8r4kL+D27YFXhyaUK86MoK5I7MLR0/dy6dBMVoB/3g4Ja67Ib8ZTvz4pt?=
 =?us-ascii?Q?1CdXHpPb6lFzE1mFQ3Fsy2ZjyK7elTu/M8uky7bTIPg8F0LLfmoCBh2raZwZ?=
 =?us-ascii?Q?5JXTX3hZriMAbHkdUZz4uNC0VFje+0el+74YqtjcNJYt2795OORGY4BtD0RC?=
 =?us-ascii?Q?x6PIClwZ/2CsWMwDlyIhqez0tFQNXsQGN8IkSnJBMW8fGl8AnumHxXxOQ5j4?=
 =?us-ascii?Q?JIeJ6elZkyIi/4u2BFHvDXiHBHBDX5j1AOAFiHcqaUUcr1K0DabDY2pomBCt?=
 =?us-ascii?Q?DFBakkKiTjDOfGiWOmtCwm5j433JH+uK2gWfcObpVKOO79Xwv/oHvdCjOBbF?=
 =?us-ascii?Q?dQNzGpoU+PwyAqweyPJ8LGxh4yLPzykEiL1NGUMck0FP7MTFDzZEfNKellU+?=
 =?us-ascii?Q?+u2KUjexoMVnmuloFEf+iujsRqkGBbxDwvdW4FTt7iPvroxWybdMsHFAOmKL?=
 =?us-ascii?Q?Suaye0LBqeYp1acG0msGbu29F+X4ZVrK1laIBpYjGZfg2DMd+umckwVqIS2s?=
 =?us-ascii?Q?WtkJNDslza0+Urzl4dRhoZfUIpn7BJm9/bHFskMjb1ePwhtcXnVxHwMQZEd3?=
 =?us-ascii?Q?AueMghr+9tSmIEu6/dHiQ6l89bhSUPA=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 361a2749-2f17-4400-9c33-08df5bff3567
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:32:58.3884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +6+rvD/d/4IZz4FNrFBvj+Z938V0G4+nLLL+qbUoIxSVugA7F6sLiSyPRHhXUk8E+7kGiEnTsT1cfvRV01zBxwIe0JIAMU08i1w77udv7KI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0629
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fdt_addr_t is 64 bits wide whenever CONFIG_FDT_64BIT is set, in SPL as
in U-Boot proper. The invalid address message picks its printf format
with CONFIG_IS_ENABLED(FDT_64BIT) instead, which in an SPL build tests
CONFIG_SPL_FDT_64BIT, a symbol that does not exist. An SPL build with
FDT_64BIT and this driver therefore passes the 64-bit address to %x:

  drivers/net/dwc_eth_qos.c:1422:30: warning: format '%x' expects argument of type 'unsigned int', but argument 2 has type 'fdt_addr_t' {aka 'long long unsigned int'} [-Wformat=]

Test CONFIG_FDT_64BIT, the symbol that include/fdtdec.h uses to pick
the type.

Fixes: beabef651139 ("net: dwc_eth_qos: Adapt probe() for PCI devices")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/net/dwc_eth_qos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
index e7cf68d011c..35ad0ccbd84 100644
--- a/drivers/net/dwc_eth_qos.c
+++ b/drivers/net/dwc_eth_qos.c
@@ -1416,7 +1416,7 @@ static fdt_addr_t eqos_get_base_addr_common(struct udevice *dev, fdt_addr_t addr
 	struct eqos_priv *eqos = dev_get_priv(dev);
 
 	if (addr == FDT_ADDR_T_NONE) {
-#if CONFIG_IS_ENABLED(FDT_64BIT)
+#if IS_ENABLED(CONFIG_FDT_64BIT)
 		dev_err(dev, "addr=0x%llx is invalid.\n", addr);
 #else
 		dev_err(dev, "addr=0x%x is invalid.\n", addr);
-- 
2.43.0

