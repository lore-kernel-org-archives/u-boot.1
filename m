Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9806C606A338
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LeKwmPRo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71A0460FAD;
	Fri, 18 Dec 2026 11:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e_M7ADsqKp8n; Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E28A66071C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797591852;
	b=XdXCh//TuCy4srU2sJx124Moyrbe71WD3VUQGhkr5pBQIsklp6Gt7QyiCofpmWmlYb8M
	 gga/nOfvYap4IrRbUQYKl0xglzv2Ts2UDnbRiX64m9ArM4kjr7oxLXLSzwJCCJnDlF8uG
	 Kc/nrvI1GEm9+GOS65pzuDffAdTPOdrgE1U1DshRJAKlAGPcm0hyqR5rWX6D0rCabHBKL
	 15vj/UObgKORJ3OcdIVHFsbfvSS6PhjWJT98lZOKpXabekG/9moJ/WxJzsbn7OPqCgi4h
	 RyVP2J42yv/JPhxpCbGpKRN33kmXcudAJzroBYRJsEjOf5LMxA8lRoeBqMjUdt3wD3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797591852;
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
	bh=9p+Eg1MmPpTSVTMiVVW70X/O0/grGQXBF5ZE8MAbOBw=;
	b=byuQPqkC69T25/3Mxm8g+vHUlCpqdrAOW9GH2BNGqOqE9IwgDPRBdvMPAsHaLWZ9wzk4
	 N+4wOz6h8YgFKTw1Wp33w/yAftUkqu5OBgMAoUkMiwZLaz5xbw7Td9BZi49OwGuorUXWQ
	 ewNgk2FCoJl9nrL8UIZ3Vf/EtVWinx7co93NpmtXekMbdXYXP0+/l76myrxPh3eCqpP+b
	 pEexMp7jMUs+e5ckACysJK2GRTPuocVGvvFgn9t4Q9JtHLUY/K9Z0xeHBvBhf23yxKkAV
	 7ldndECWv6/MJSvnF5rqBcBfpEMjoUXUu/hdQkTXr434qKEu0K3ZFIf8+Y40/FF0T0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797591852;
	bh=9p+Eg1MmPpTSVTMiVVW70X/O0/grGQXBF5ZE8MAbOBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LeKwmPRoEEVmQenrPzeuB+lVhH/cNC97Ga+BL92PbKpJDG63YfVmUuGPt3VFV84cT
	 3wtvru1bXstQkMeNlgQ3ogaRyColO3KnCYimupUoAB+Y2B03bAHlLbbWMFUOR5D2E+
	 vmHsJtiazyLCKd/sNE7Iu8wwESHaxm7R2bbkgG+12L//05bMCbtbWrMXLPZbQrXFOC
	 28s581aYbRvjCHl33oFgoUv6KCbJZuGI68wlDm8RlKyxmE/I/aFnCAq/vSPLN+QjJg
	 0vB9lU482VepfJJO2XkCrgHumVdF/8ik76r/1/FFXV6msIQLQN6JxiyG4Dva6LoxRb
	 qUempTqOMaHzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E28A66071C;
	Fri, 18 Dec 2026 11:04:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA12A8F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB164402F5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5GnZ--BYXo5 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D56D40286
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D56D40286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0760.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Fri, 18 Dec
 2026 11:03:52 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 11:03:52 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, neil.armstrong@linaro.org,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/5] clk: starfive: Rename CLK_JH7110 to CLK_STARFIVE_JH7110
Date: Fri, 18 Dec 2026 19:03:28 +0800
Message-ID: <20261218110333.2106662-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218110333.2106662-1-joshua.yeong@starfivetech.com>
References: <20261218110333.2106662-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0025.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::7) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0760:EE_
X-MS-Office365-Filtering-Correlation-Id: d4656dcd-fa88-46a5-c4d8-08df5cf699fd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|52116014|38350700014|10067099003|261028144727099003|56012099006|261009223027099003|261102123227099003|261026140227099003|261021123027099003|261021121427099003|22082099003|18002099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 4wl+Lh1/gEFVA64bfbrKqHtC5MohatSzZe2qq2Yey9oxpVkYOLCHZNs1oSBTs3+1PLigGFWs8ea4lDCmsoCXhgZY22tOrk9844D8yPMdxRLQHD4OOGxBP/uT/ATSXSOhIDPfsL6fvj1qj4HFwU57piPzREPV826AvgjnwVcis3yk4cNQPdzWZOCxv/3G2ZUGQLZH2TS+a+1aeJoIXgXIMFmffWPCS8y6M+X36pFmENgYw4ech92cvkFLD702s5HcpG4Vkb7XmDJdn7d4y2hvNFPOS+BotKHAcDzwAhFr/NGgedewh9mxUT3rgJlyAGdM9z7b5yqjxg4I1onUi0wB+Whf2BYfyTYPS04G1RKXHQSwMLPFQtasBM3KEV9VUYzKi1JM/SU9xUR6QiYnUsNHVEyY/n8wiAlUivk7966+tI0SD/obVwNr7ooOhYwsItoR/RSCmhoKtMexMlDGVt37RHtoQ9V7kYOw+3ZRekIBA6NusQLUA/uRZilYpUHX2ytUBtS/2vqAry3IL5QQlor2lUiuxbnsHWdq1OcpkzQeZe9/pffX/BYYg548Bl04Lnd8
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(52116014)(38350700014)(10067099003)(261028144727099003)(56012099006)(261009223027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4LJoq/sHEte2pvRmS0EozL8xUkgnugTRBtaJRGlFwt7u2k+ouns5o+l2JfOl?=
 =?us-ascii?Q?WbRvmC2oJ9soTTGWcMH427cGfcj1itmVc6VFa7JLSfDQlLZgBOPo+FP+GV/S?=
 =?us-ascii?Q?l+QnMmzhS/AjRjhWmGkhIoR9WJ6wIO3Jn/hADFlEDhnr7Pn+WahffIGOyk1E?=
 =?us-ascii?Q?w0XUEI90p41evw0KiMTrqy7MxosRgSkts+5QVm/94aEHuc6OyxpPGrUgeMzk?=
 =?us-ascii?Q?sRz6O9iBqaCaDiddlgWS/jkVR/dSRsrKfedfIhY6st6JXccgx9DqQ9TIdJsR?=
 =?us-ascii?Q?UJXqm3dw2AVNC3EzGWUWkIzxNrWYtNixe9iB8bvVJO20G6W+Aei0vvwxia5G?=
 =?us-ascii?Q?6Tk3DnEJ337hLo+QXrSrNAy+2tek55gVjYl9nedSna+lI8UBF71R2JrIfI3e?=
 =?us-ascii?Q?mqMKKNix18vB/ZBSZ9liE1+dmpiy8WTOQSrcQnubawRW/yq+648JJBKpy+cR?=
 =?us-ascii?Q?Hf8250de4E2FamHRh8o7TKf9Y2LIhpsbMYvgcx/ZGRQUKEBFNA2bbiL19gHL?=
 =?us-ascii?Q?x7sXt34AzMR5+8TeB3xiDyd4EPYIrJBs6LOdJml2JMG7NL6hAxTtJtzij1YP?=
 =?us-ascii?Q?KyMqs1e/XMHqzwMZvBk8zH+eYHC/6/uSb0wsm/ZKW0IuLrE6dsPaKo1uORLK?=
 =?us-ascii?Q?X1rW8QNnouvMV2FKoCdXRfTc+cU/fqMHPP5VpV1RPXnKMnx94c1mvh769vok?=
 =?us-ascii?Q?UKtrTzaYtnw11R64GCgriMGPoMfRTSr15u3bgmJjpvA6BVUAneM+aFzxhlEe?=
 =?us-ascii?Q?0rkeXvGVDdmG1Dnpf/itkWNtzHY8suoS6sHITDdVE/LZLHl4UG+DF1QRHKms?=
 =?us-ascii?Q?yRq1/4pn85Wa70Ylfbc9jETGH5yjRoDJCO+Pq/MQsp9MIGqFGGZS7b7E76RG?=
 =?us-ascii?Q?6A9QVjn9i1+oTp4gVAr8D6P/T6BnB17h55XLAmN6oMx4KQk+gsci5ScL7KoH?=
 =?us-ascii?Q?pr4rW4GlDKpO0BnM3kJXUVZkBHjpEl7oEDXdDPnd1HUbQZ5RV5z/vS/5klvY?=
 =?us-ascii?Q?ZC0HpPq0KE5S6Y6Vp8MY0cnBVOJcVlgRgaXMMhZ28sAMVFVRCIUnJYanPc9V?=
 =?us-ascii?Q?6Lk60H420MxnYyxIzY783r7489tpyGcRxl9tB/lNWZUtJh6EeFjJ3VgyHPw7?=
 =?us-ascii?Q?6fcDRVPNBYFWL/RGwOHb+wr+UafTievYIB14We+9syPsWLDY2YSqZhxF0rLg?=
 =?us-ascii?Q?0KXTTS7n3fP7U+veQ1+McCwNy3sdJu/OvfvaFj/t7bE+9PmOUKwsqOMTe+Xv?=
 =?us-ascii?Q?PBbQgYamydRH7bc9tIq8qNcFYicAY6+MIAl+Nfu+xxM1CpssDU8/b6feIeKV?=
 =?us-ascii?Q?8X4xgIYyhKruuEssJ0lqt2gz0HIcU2KgT2UR/ndLYyEpjtCfVT/vS0tVvYdZ?=
 =?us-ascii?Q?TJBQNGXES2OsfTkcJ+49GFP7HFjugeK4Ir9LMK9r5azJH0OAW9j0Egm2qXGj?=
 =?us-ascii?Q?bNNiV+wmgCdod4TkemrgjtHsapj5FYYK9uR2nWxsS/vhgq4Yg9r7qk+/gKIp?=
 =?us-ascii?Q?HXD6Q8O75fm7sZdzJIzsteh4VigK6EnuyZ9LYHR6Naq+qEFb+hvg+GbFNXH8?=
 =?us-ascii?Q?KCqC23hN6c2sFAn8oGZtNCgdLJKO0zkVds5cbYRLCJE2atf2y/6cDFalxmtf?=
 =?us-ascii?Q?1HXehJ3ILAa+N7R49d6TdvS49PortrxN8wb1GT9gaqV2nZDxNMN+vPIbZ0sq?=
 =?us-ascii?Q?aKPMgzQQc9ZK4zXUZ23WzPtZOozoOjkmrZ0nH+UWKFSYcxoNNGjR6hSC4+/B?=
 =?us-ascii?Q?xjHpJXVUv/TBRCsLjlX30mBjGlwuoaU=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4656dcd-fa88-46a5-c4d8-08df5cf699fd
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:03:52.5694 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: krJbnOthcGhk5FncWnvdUQqmClE8xi+X9Pe6j2rARJgILWIAxVb7WW6I6eJrcZ/xveLPrVa/cJu1qOMW/1krdTXhFVqOBoIcCRYl2QvPueo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0760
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The upcoming StarFive JHB100 clock drivers use CLK_STARFIVE_JHB100.
Rename CLK_JH7110 and SPL_CLK_JH7110 to carry the vendor name as well,
like the JH7110 pinctrl, PCIe and PHY symbols and the JH7110 clock
symbols in Linux.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/cpu/jh7110/Kconfig          | 2 +-
 configs/starfive_visionfive2_defconfig | 2 +-
 drivers/clk/Makefile                   | 2 +-
 drivers/clk/starfive/Kconfig           | 4 ++--
 drivers/pci/Kconfig                    | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/riscv/cpu/jh7110/Kconfig b/arch/riscv/cpu/jh7110/Kconfig
index fa47e55226e..0f481388d42 100644
--- a/arch/riscv/cpu/jh7110/Kconfig
+++ b/arch/riscv/cpu/jh7110/Kconfig
@@ -5,7 +5,7 @@
 config STARFIVE_JH7110
 	bool
 	select ARCH_EARLY_INIT_R
-	select CLK_JH7110
+	select CLK_STARFIVE_JH7110
 	select CPU
 	select CPU_RISCV
 	select RAM
diff --git a/configs/starfive_visionfive2_defconfig b/configs/starfive_visionfive2_defconfig
index 6fd43544a0c..1abdcb01fea 100644
--- a/configs/starfive_visionfive2_defconfig
+++ b/configs/starfive_visionfive2_defconfig
@@ -92,7 +92,7 @@ CONFIG_SPL_DM_SEQ_ALIAS=y
 CONFIG_SYSCON=y
 CONFIG_SPL_CLK_COMPOSITE_CCF=y
 CONFIG_CLK_COMPOSITE_CCF=y
-CONFIG_SPL_CLK_JH7110=y
+CONFIG_SPL_CLK_STARFIVE_JH7110=y
 CONFIG_DM_I2C=y
 CONFIG_SYS_I2C_DW=y
 CONFIG_MISC=y
diff --git a/drivers/clk/Makefile b/drivers/clk/Makefile
index 4b241a9240a..0782b658811 100644
--- a/drivers/clk/Makefile
+++ b/drivers/clk/Makefile
@@ -17,7 +17,7 @@ obj-y += adi/
 obj-y += airoha/
 obj-y += analogbits/
 obj-$(CONFIG_MACH_IMX) += imx/
-obj-$(CONFIG_CLK_JH7110) += starfive/
+obj-$(CONFIG_CLK_STARFIVE_JH7110) += starfive/
 obj-y += tegra/
 obj-y += ti/
 obj-$(CONFIG_CLK_THEAD) += thead/
diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index 9399ef6d517..a711940efef 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0+
 
-config SPL_CLK_JH7110
+config SPL_CLK_STARFIVE_JH7110
 	bool "SPL clock support for JH7110"
 	depends on STARFIVE_JH7110 && SPL
 	select SPL_CLK
@@ -8,7 +8,7 @@ config SPL_CLK_JH7110
 	help
 	  This enables SPL DM support for clock driver in JH7110.
 
-config CLK_JH7110
+config CLK_STARFIVE_JH7110
 	bool "StarFive JH7110 clock support"
 	depends on STARFIVE_JH7110
 	select CLK
diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 2b2ccdf4745..281e6dac029 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -451,7 +451,7 @@ config PCIE_STARFIVE_JH7110
 	bool "Enable Starfive JH7110 PCIe driver"
 	select PCIE_PLDA_COMMON
 	imply STARFIVE_JH7110
-	imply CLK_JH7110
+	imply CLK_STARFIVE_JH7110
 	imply RESET_JH7110
 	help
 	  Say Y here if you want to enable PLDA XpressRich PCIe controller
-- 
2.43.0

