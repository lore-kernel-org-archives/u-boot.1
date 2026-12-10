Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1806C606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DGsxQwUY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEC2140C2F;
	Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSj2BquG_QDi; Thu, 10 Dec 2026 11:32:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A22940C11
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902368;
	b=jCSI7fl7mIO8xY3dY/zUI9AWBZzU5PjtL6NlCX55nytVzGhWAySGE0y0nN8C+PhRyhXU
	 p8eea1Nin5M6CrcsmabL14IJyIl3KqK3pjxe9M4NzZBIRmR3+RluXY6jmtSJPSTlaqAzR
	 9abjNJN8YTlMQx3Ybk72HkwMShA430PV+AIrCGqA8yUpm6lsiXrpH0B2cvmoHBKnTR9h+
	 Z+0rCyCzi31DH/4LP7PwtZqiczxiN+JxE4f6/1niPxUFXMUoW8g6gC34aFYFs4ee32Dst
	 l/vv//ca+vZeBbbiLXD4u+vIrGvq2LrSqPIIjfp0CT6kOHjP5L0iSDo/Jh5yix6iAog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902368;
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
	bh=4HKX1KNW/7CGiPCOzZqnkzNFchleoYhM8MCXq0XRMB0=;
	b=NQquTqyrSwNXlZ7oWAEdYbEYjOJdwQpVXpEydutb3U/jPYrF6JjbGxj7O8+OKzU64iD5
	 5Dcw4+x9LO7ZUQhD+CNZS4Xi3xPiheXMyyXuW0foMZjO5/cTPbXs2Y8FRqS78X9X95+9n
	 AU0XWg3E7nYQEdJNH21B86cZVpSTy3pm2Fs8hU2VdDP/OPPs2S8E+FwTuSOlBnGclvxEW
	 lc4SRBxr15/APPTWh4R0YBnKF+Dr6c9BF0yVgYL0Vb3TUdJs9gTmpNPSxBRH6txICYSeK
	 qLUxyu7IWBE0lZn8MmrLR+5iZitNxwIW2ZWQZ0aEkLDrhYGREK0yujfR0s9OvThEHaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902368;
	bh=4HKX1KNW/7CGiPCOzZqnkzNFchleoYhM8MCXq0XRMB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DGsxQwUYj6OpqKTb4Bco8hgfMaeMwCXoSa0BmWcIPHF3Y2W8IzmHs3kdhWgCUUPOT
	 ThcYLQF+fc7O8c9o9jdIOdq4vA2lJz4l4DNfgRgYgfsDgF6/c32XGTYVYSwZ1i+onl
	 G8anWiAHMz8fbxVlGO6Jm+EBoApzPACLKkGLP+BUEmbzfGWaqG+KWaZCMu8Sv7DYro
	 vQk1ZWxBFCA2NiHNpXpobB+mcX1Ja3xLPvux42m2P/SsL1PrRWYdf4XwHXl8wDwE18
	 GnnJKf6DBO2Eu989mYhVMp2ztePo0OQv5M/0LCEGee4Z199bq8GiaHrhKp5eiIZnYJ
	 67vDCVACqYwjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A22940C11;
	Thu, 10 Dec 2026 11:32:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D78F47A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 444646086C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FcwarM5A3xdH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74BF6608AE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74BF6608AE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:41 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:30 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:30 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/5] mtd: spi-nor: Add the GigaDevice gd25lb512mf
Date: Thu, 10 Dec 2026 19:32:01 +0800
Message-ID: <20261210113203.2109221-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0008.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::20) To BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0531:EE_|BJSPR01MB0577:EE_
X-MS-Office365-Filtering-Correlation-Id: cd7ff1d2-1f07-4fe0-959c-08df56b145dd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|22082099003|18002099003|38350700014|261021121427099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: 4DdsupvynWIhMRX5nox99TII3fbqeeSuVdTXpJMQ0RBsO5GDHUTEQMoVzcO5ZZ6jINF4kQPKn0oT55nCSr2gq83Al0cKS4g/Ff8WEbVW/AAxokInNPLZxAnKwI+G30/jqmQwO3sLyvrwH7Xv239SPIfenkp5OTfDcHdA8YlCqkgLSDKaKrjxXsryukGz/5Imt98lPi2561AcEfrvLU4+/HVIEjr8RQ29mJekG0usFS7pzE6T2eypirc/h/e8Wq0OOD4ENKc0n26VcbVUE0wb3D9MM98MgB2hn0I243MeVRsdZmAlU0L6i1gbAX6gOOm+AnYvhPiQYvwkyAGC3NEx+gzmB/0iTzLm8wctNBs/IYufPvQhUL0GP3ssAhLi1fwHwizgj+1aTvNBYEiDtbFDkdsGQcumDrrn0x3aYuaiMoSf6/2r6xdTCGGx8LYXik0NULlved2nfKu6ZFwL3SgWrl2SjxcyNGIExHA6j3Ervk/YHCxa7WxO2LkyJT9ckiQhwTSAxcejeoCQu5gtV4IqYWU21FlIPy0ar+F5d/zVYnxZ+04Lm/ufExEttrEZJj5r
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(22082099003)(18002099003)(38350700014)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FLALjHXj9ggJFnshourRwn74GYA0XSHkr9ldeTUlVOx/Az/rZv+6i1gPbk+e?=
 =?us-ascii?Q?QfgIywydIcUFdVjox2j6kRXmdYrFHGEgVprf0u/IdJllOaL7Q9E/vdxFF/7A?=
 =?us-ascii?Q?Lks0FPXpZQbFScHFghfW+my2MMBi8uCmihaw0QPMPadXcH473SFs22M8XCJ8?=
 =?us-ascii?Q?1DRIT9GfetCgcOSnqDPPzsdHbfsvIkl4shf1r3z4LjMT37XyHDdgA79S2wPe?=
 =?us-ascii?Q?DUV+xkTj6Mfs0rfqpSTTxPR9No/BC7ujttAMv2BLMTH3EdbRViubgm9gZ0dX?=
 =?us-ascii?Q?3ohBLchlIy9bg6j4z6Tsvb+I4yzD9mee39NGgPtBxMerwgzGvnKE6wbRpfwJ?=
 =?us-ascii?Q?4DZvuyZrB5GsWWIwq+MhxNUvlR5eYH8JQy62F1jAEfK1lPInHP1ALsXvDhD8?=
 =?us-ascii?Q?7gMfbs1hEnzUB/94FSWb3F6tmmypKlY3Eeg+TETsWrpDNyeCbikEGXO1Jij/?=
 =?us-ascii?Q?UlA+WZQBHI7Zcn3HbLq+w61tuD/Iu1dXi77zFZVfhFXFd+A90vhw6XH5Yrp6?=
 =?us-ascii?Q?05zN/bS5+L5FGsMmzvypxg4BQG5L91rnXAICLbnP1X57dX91AkJbrgi8crZp?=
 =?us-ascii?Q?OjfUFJWGtebXiVfIKaw4/UHPzfJ92HUr4/k9qzDX6mjQeYcwEBgDTOx+mwix?=
 =?us-ascii?Q?yxIwD+VLSyOrD5WkjVAlqryUIIr7YIy95XnVnR4ZKQcpDdEtsdAKqrL4vOY7?=
 =?us-ascii?Q?/xNFSTC8vPwxYoQQC1wcI/lqrfDTjaGzEoTCrAktrlRnA0Xtfwc81DnxXFoD?=
 =?us-ascii?Q?Yf9Vp6r/CX/gyi6ufvkQiy8BHdiMS1RjWpaptGt9EwUp71RXpYd29ESpRLbF?=
 =?us-ascii?Q?UBkPCj1+7qZImCSsvG+kp+An6TofHJiuf019wH7GNS0q3snDVGgT075plaz0?=
 =?us-ascii?Q?gKMhxVcZAbRXoRqo1k6NCjiCl4tFllsD+W2gyiutL4GRbxCFi0JSmT3MIWw2?=
 =?us-ascii?Q?hRO3kq5/n+KcyOtoy+EIBW4BQzQbC3w3LXOh4rTMTJJIpUX4Toa/732h+9g8?=
 =?us-ascii?Q?hpVIhwJPCm1ScAT3Bk2+/CqcDyS5XPo7UYOOBYKhoafHYOKdag2MJ2/x8xeu?=
 =?us-ascii?Q?Bv51OotK5QKLzyERrOZrdAkVxzTTlzcxCI2wkkeeU7jkIzkZTUQrttpZkhZ6?=
 =?us-ascii?Q?/NRkP0VzmpmaNVpSnZyWoIH5lURioB847aEn6tH+lFCoD0QVKIUuH5pE1QhM?=
 =?us-ascii?Q?Bz5I2fNuT5SU1yNNdHAedt7Q+hArmXXdjhWARjgvg2i/z/RENPjRIj/3yGL3?=
 =?us-ascii?Q?v8v9FkId1Krk9idRemzN36yMumDwMoXisli0cwIvhoADKQDpN0k79b8SdvhI?=
 =?us-ascii?Q?mb1GXEDTmL8FkIZ9mKjAOf6V1d2fUfkLYvokUeZ7D2D6v73kUizgEJa8uu2p?=
 =?us-ascii?Q?29gP+UHiKRu0/JPT4/SYUzCU8lKEgENRjJnWU+xz6E8TfDMTTT3Kex97niRW?=
 =?us-ascii?Q?fKYESsSlmSaVBc6w/KRCZ9wPQFXT3sO1jPWvk+MXBdYYvyse0gRSF6k21dCv?=
 =?us-ascii?Q?7OxaRSf6w4JmDldLUpL4DPb18qF6eGLdUhMvgBIxqqOS66OsGvV/ZzEE7GW8?=
 =?us-ascii?Q?WBtulw2IAJHzYZA47rpcQuhS1Uoz86p3bEvPFQCcWKawjprjf0cFg1j606iW?=
 =?us-ascii?Q?MLpszlSTjEyOVOIe/mUZ7UQt47xgLS5j5RP+Nb+68XgNA9F9JW3loVwdw/AR?=
 =?us-ascii?Q?k3u1Sb9wuhWp92TbWm++Nzy38j/4RA5BjJbJ+Z9X6WVjWwmwG0wTQi4KfFeL?=
 =?us-ascii?Q?p5jLvuT9bnfqZ/6g0Y5iegztQai3gwY=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd7ff1d2-1f07-4fe0-959c-08df56b145dd
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:29.2830 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xtasgDhqQCPE1xvRJb97wtpngVe8KjGki1WF9PmI4wczjkGi4Fw36n4981SclxxE/Y5MUZjOja2d2xoBU4l4uwdeAJoEW8ljT+FAhgD3K9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0577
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

Add the 64MB 1.8V gd25lb512mf (ID 0xc8601a), fitted to some StarFive
JHB100 boards. It takes the same flags as the gd25lb512.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mtd/spi/gigadevice.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/spi/gigadevice.c b/drivers/mtd/spi/gigadevice.c
index b961d9b6c98..4e41a88dfe9 100644
--- a/drivers/mtd/spi/gigadevice.c
+++ b/drivers/mtd/spi/gigadevice.c
@@ -84,6 +84,8 @@ static const struct flash_info gigadevice_nor_parts[] = {
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd25lb512", 0xc8671A, 0, 64 * 1024, 1024,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
+	{INFO("gd25lb512mf", 0xc8601A, 0, 64 * 1024, 1024,	SECT_4K |
+	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55lb01g", 0xc8671B, 0, 64 * 1024, 2048,	SECT_4K |
 	SPI_NOR_QUAD_READ | SPI_NOR_HAS_LOCK | SPI_NOR_4B_OPCODES)},
 	{INFO("gd55lb02g", 0xc8671C, 0, 64 * 1024, 4096,	SECT_4K |
-- 
2.43.0

