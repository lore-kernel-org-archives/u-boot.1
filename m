Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EFF606A695
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 03:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UlWL3Ffl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8D41406BA;
	Wed, 23 Dec 2026 03:33:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UGF-C9Hvlmgq; Wed, 23 Dec 2026 03:33:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D64D4067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797996831;
	b=EJGtYvZPrcikzLTZwf4JHOr9TBgexSMRwhsmITrvDM5HpDP3KX4fC0wwaN1f6L1JrrUz
	 X6OIeIwDr1Ng14V9K/vNtKYLWwJD2V9f8OgZ9ILGYl8THtbwovs2UOiV05+BDdNugv2zk
	 N8ASJivUQmyGmp1vJhfRSTg954Ro/zuyPk38YYChcD6s3WllaP1Nr0UbSSSbQCpeuDXhW
	 txbkIUiOZSGMcM10bjQGmGNfsw0GmBRiZz5bPfVNNVt0ThWdRsNOb76D6uj9qznJImwTq
	 /eTSIDEjPihh88Am/i62n4UNbpLQ13zanEKV5zPk1h/kSWSbe+24LZeUR5AVRUatYhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797996831;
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
	bh=TnsuLvx/RvsW9R7GbomCVw9y0uwRKFzP0pVctVXkC+E=;
	b=lEXgei6bg3OXW402ig0asoZvWA+vUPBLMVfpWPnnSA2BL3/refE4KwJZy4eT15WsFQE5
	 IeYmfwLxvEcDtcYcPDLmduYpyWYXDMbCTQgZJp/xJ8uv//jqMLCp1YKQncSyxRI6+u034
	 JETyac7DPcbYd3tlkyJjUP+P+4ocNiepV3+gLxxhLGQxh1koiusDJgHbSsKsm3kDaKoPS
	 hnfjyprMS5DKjP1dNoMQsG7QkY4idiBbN5lNj9rTdIIGwlbrr3zO9OVuq3xz3LDKIRv1m
	 pAGP0M0o1GYSZh9nLKrCyPBj9PR3KSmDN2cw/FblR0cSWPYlkkqIf2lsZ7nOrZW2Qxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797996831;
	bh=TnsuLvx/RvsW9R7GbomCVw9y0uwRKFzP0pVctVXkC+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UlWL3Ffl5TUjNAper4hwy2CsfEZU+jpzauGBoDA+VsSk9+VWkK6UStjV/ziQitKF0
	 naO81jakt5kv9VOpTB8N/KAoIGg00Ge93yfMFbTyzSXWHtm8poqOal9XM3LmYZXSHq
	 PAT4wr7wXTRNpIDooDAMaf/T3CSJzY0rnFSY/wmze6bJQnSkWHEkp2ESLo2adRkHlD
	 SyTsMcIMrX2vYy61nxbVloEFf8WAeUwTuek80oNmo9RxGqf3hoyXgldLXKA/g8Mj1A
	 zCNsFVLChNf6vfECHkw805hYG4M6gxWAbRX46V30wRso4njHe1VNZwO+CXlREHdXav
	 1E/UTWD5nlCgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D64D4067A;
	Wed, 23 Dec 2026 03:33:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7FE43F0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C997480AD0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5-WcBshQfK81 for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 03:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C071080AC2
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
 by smtp1.osuosl.org (Postfix) with ESMTPS id C071080AC2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:33:46 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0503.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 03:33:43 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 03:33:43 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, quentin.schulz@cherry.de, sjg@chromium.org,
 marek.vasut+renesas@mailbox.org, iwamatsu@nigauri.org,
 neil.armstrong@linaro.org, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 1/2] pci: pcie-rcar-gen4: Use clamp_t() for max-link-speed
Date: Wed, 23 Dec 2026 11:32:29 +0800
Message-ID: <20261223033230.2956214-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223033230.2956214-1-joshua.yeong@starfivetech.com>
References: <20261223033230.2956214-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0027.CHNPR01.prod.partner.outlook.cn (10.2.8.20)
 To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn (10.43.32.82)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0503:EE_
X-MS-Office365-Filtering-Correlation-Id: e709e8b1-d525-4f73-8802-08df60a58b19
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|52116014|376014|56012099006|38350700014|18002099003|22082099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: ly4M2aJtBq148zODU2PSTcwHeIYwXTxfEq7+h+w6wogQwKEshP4zVb7k8nOF80EzoWVHyfDKhswPrxc3W7i7qj/fXdMlZ9XOcYuE64Q1NwzDRll7HdFvjVxxUK7n3dHJam/GDRQ0I3BtgA0gSmLVOrVMBALY3zYCFUazVGTZY68z6NriTQSQBL1XjcRv5uj1mcSOiBPRegEUt6AzzB4rOWMmdOtD4gTvZHyB8UIxILuxu4khgHj9IVCvv2TPkgG7GidImdIbvpFn6lqLtNpoOmInd4VaM7a0EmK+Vnn/wklrx09WLjlRWZeFFIfdbvdMcRVpwqtByDXKN/ZnG08U/Rifwoahpzev5msrd+sL1x3hHo++nF2WwRl8/JTw7l1ZHJTZ6EUp3Q5Qk0Q/N5uDcwOmWxPLPC5kn8/bJYIsvVdto1oXqqFMp0kaEEcwBxI/7H3eULd0QhRUMfAyH1xr7BnUTfg6s7xTQhqeGOd+nAPLC3HTp/3XIrRUhipeyVv23BsBkZM/85nfmeq0PCzCGB0zdpLHi3VgKltWTeSxrcHRxcFrsTZ53W7DU6Flgiv5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(52116014)(376014)(56012099006)(38350700014)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?YX/Lx1J8k33mZ9DMSAISZWFssUg0dgGZrYl3Fku0rEFeOrDILMcfG81G2wk/?=
 =?us-ascii?Q?NF09o3B/69Sr9jK+Lz8yEr0tATZaNWiJy5jA0xZ1XVEL2lxwKUmKaQ1/hiHx?=
 =?us-ascii?Q?0f7PsJKjwqAvdZWDsmz9KFxgFCYHZo6iGdWxcNNXMX2FJ0urfjrxDi1wANyW?=
 =?us-ascii?Q?kr2rM5aWmLhNaBgFs8FN66BKfTsZ1+AIutjHxVFg7VOSys8hy+oFuPwuvVkG?=
 =?us-ascii?Q?PLcNCIo1n5sGYZgJ6TQ6mldCqc1Dq2RUV6geUUzJFRAdpgnF0avZLSxCFLSk?=
 =?us-ascii?Q?gIuj9Zscc1a/HkzpcVkPxxNblkGgoKDGndW/lk8gbeV4I8UlzgTO2vhj2x2u?=
 =?us-ascii?Q?iK2r1DwqswjuqfdyijAc/CbNIeQ3ushXg6OoAfbC3RjpD/vHpbJHzOkhmVJH?=
 =?us-ascii?Q?rxKfPyLXD8JIIi0j2Z66twxR7yrCmklxj+x681B86n+HSXXmAG7t0kOI14o+?=
 =?us-ascii?Q?VJJSghc0KDeswRmrChCHwN8v5D2cajyJWjlVa6fcOWCeWjR2Dr73eJLclQHU?=
 =?us-ascii?Q?6qeoiN2RORmtzgSRqF2EFcsNXua7wd3CGPIDLYH4OcsOvFwM92uu3v2GsJog?=
 =?us-ascii?Q?m3XaXH9mRzSNpQK/M8p/zUqTn4F3ULuJJ+BEBlE/LOr2TC3rOiGSKJFHZvwD?=
 =?us-ascii?Q?aX/oiXKLBXzQ7SW4INpZchrBA2zqnpITXGTZyAacyU+8MquxT6r5jtcYE8hz?=
 =?us-ascii?Q?fNTl7vvqwoUoXOvqbCUgiG/2Dw8yPZOEr2D+4VZ+8n+WngIpQbAQfRa19ZDz?=
 =?us-ascii?Q?IwrbKZ7HiD18Zb9vv+VhdOpMCJx3Y4bRv6+cbBgdh4S3vTiLQlD4SxSo+6Uw?=
 =?us-ascii?Q?3h7o4yMV7coz5C9CLaE/7pJEtQ11wqHeiWgDl/pmmrnWnY8ocFI5pF0ExWpk?=
 =?us-ascii?Q?2prDDBVKApd7qCprAdRqxQta9ZOHkhXhxq3RA2VaBzvpqAq+WrHYi6P83DNr?=
 =?us-ascii?Q?FBOIDPUXT3oNIVQcnAxEfHPbky3Ju2CNvGZVuzY96T3s3u6QRrs0KkG6vnCw?=
 =?us-ascii?Q?4A9gl9gYhgIvtlCYXb/6jXlMKo2YF0HSR/yCuHDH4dO3CIX6+iqiMhXhD9Sy?=
 =?us-ascii?Q?QfGMI8v5K5+zc9rHRhHk8usv35b00tcfwOFMUnjFR3IrVITIvf872052gsXe?=
 =?us-ascii?Q?BigDAyHmW7YUQTDRychXOuwY43AvJu1U59FhuQknC/Dcq+GfQzG1a4itQtxm?=
 =?us-ascii?Q?4exMSRM6W4MCXjOCTCIVf56+OlMHLbEk9saMUzLIzJImuxw1tJTuCkrR4As5?=
 =?us-ascii?Q?TET4YKRs2HhmKyTBx3AxEHniQG2bByCtpilWgeycsmPSQB+fj4FvsAkFX1ly?=
 =?us-ascii?Q?CnILprMXC1gcTPAw2zJhb+ChRU+0+qUElQ14AocYipSFk/7PsUJnib98/AUJ?=
 =?us-ascii?Q?loOi5PZaS7rUqix/MFmBi664KTSidhR0Mlld435ulFzkG7+Ix5+w71wfTnJs?=
 =?us-ascii?Q?eXvgHHXsYF3W548BUfVTVMbQVKJbjkORkcOp01tHs4I9OPEi5qRd715kjb7j?=
 =?us-ascii?Q?4BChaaur9SiFOqql3Y56tRE9USj5zTH7RujdFFYVsqeVOFUnpTWK7I2Vdf+z?=
 =?us-ascii?Q?Fhov5pgmHjI3Ju1BEbwE6mjR2Fue1nWnDamGAO47lwwlm18eHvhKT7qWf6UC?=
 =?us-ascii?Q?xWQdYbp8j8hLQ/bwGo24nK2TPH1aMpbjynZqikFXTXr3CNR4IQmh7dQ0n/k/?=
 =?us-ascii?Q?7M39qmmxe3ZwUA0W6KD04yIzJt6KGllc3IOTdFU4KI31TUObZ0t+Menlg5vr?=
 =?us-ascii?Q?naO+J1tJo3Epm87IamBoJirYW4qKN0Q=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e709e8b1-d525-4f73-8802-08df60a58b19
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:33:43.0450 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XLcfoNzd0Qr++5Ssaoaji78z9Bp+0QmGEtGaudlEJ7JHFnPQsx23ww01tZO+gv0Yq9DLTP3+MxFR8Jc3NI9ev3i5Ggshs4z/0oaTFPTeDb4=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clamp() wants its three arguments to be of one type. The bounds here
are int, so the call only builds while dev_read_u32_default() returns
int, which the inline version wrongly does.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
Changes in v2:
- New patch

 drivers/pci/pci-rcar-gen4.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/pci-rcar-gen4.c b/drivers/pci/pci-rcar-gen4.c
index b1d43b2e7aa..c5ef9ed873f 100644
--- a/drivers/pci/pci-rcar-gen4.c
+++ b/drivers/pci/pci-rcar-gen4.c
@@ -555,9 +555,9 @@ static int rcar_gen4_pcie_of_to_plat(struct udevice *dev)
 		return -EINVAL;
 
 	rcar->max_link_speed =
-		clamp(dev_read_u32_default(dev, "max-link-speed",
-					   LINK_SPEED_GEN_4),
-		      LINK_SPEED_GEN_1, RCAR_MAX_LINK_SPEED);
+		clamp_t(u32, dev_read_u32_default(dev, "max-link-speed",
+						  LINK_SPEED_GEN_4),
+			LINK_SPEED_GEN_1, RCAR_MAX_LINK_SPEED);
 
 	rcar->num_lanes = dev_read_u32_default(dev, "num-lanes", 4);
 
-- 
2.43.0

