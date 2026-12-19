Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19AC606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FJHg2014
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D68D860660;
	Sat, 19 Dec 2026 19:12:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zloxNQQgDVRC; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A46566064C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707552;
	b=B7hrDS/bleZYProSOGZOkdJIYJ9/NZ2uGBdONkscWZwcQ9F7oNLtaJRH0fQ7avBAeM5T
	 Zy98FGKsRTX1cTIog0xT6Pi9z5gJ67leBfqPic7TGvBlLhFSSrm5kJ193KrLp+4deRel8
	 KxZcF/nIExCiY5uRiPflQCu/e467knAE3HSMMcghmKQrVqTGrrYENaCnSDRcfm5ekBt29
	 5tfuc+lHA+5AVng8esC5lznobh/vsqzIrTu1WNc+GEFaVadE3j+W358W/24UCbTdZfyrS
	 ijklLX+aVoPlAOQm+hAlyCog6Oi6+1X/G64hL3VMDjeLyfwkF74w3+ImVP6lyNNLcMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707552;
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
	bh=ZMWJrF17kEpmQUFFbe9Wfl6Cc0MjyGuyabJLESJuW6E=;
	b=Bn6f5Uh1CWv2kYG7jsHGV6FuE2wFVGLuwF3BVvoFkYtiDasBFxV+ZXigMLAVQnfRTFY0
	 uPbTcAlH4hTrJV5TeQZmJqAHjyfLXhI9nxR8Pka2qkdByAP6+20kxRKOh2+s7wNoEKoY/
	 rQF8jzqAnEPzpoI0rbTo0QVd4AaJ3AemZ6jfvjTeaZ/OHbkOzKNv/GBpFXaBQONLE01y4
	 85n4A0naHpxPlQGU/JV4d24wvAU3FKQFQBDA3lJNVvculLy1k9jNlZZxBLKof593Wv24a
	 zJsRQ237IxVb3i8XzBVhDn697f7hVvqoLF8OpFWVB3hw4cL/tLICG3tJT1z/yTZtCSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707552;
	bh=ZMWJrF17kEpmQUFFbe9Wfl6Cc0MjyGuyabJLESJuW6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FJHg2014j+YvaGK+aWsI1PXwxecKAd4MzWbJCLgPaO8dodd8njEj4m1UjiVozrzT0
	 k0hGrhGDlF47z65eoFoIwHiCgDUmErMzXLvb+RUhzsdtjS1T/UiE68UJ4oZrtMTjqB
	 BPXl1ifv9Xge5EO57y9XVaYJykXJU2KViyPYmnYQjy93Ejp60L3t+5avaENwtPfBYS
	 j3h/7tDmY1vPbAp/qUjHJFES+GD+jUHxaee/gB4ubccfxDHmOYDCTiiSvZSVHLt03+
	 5opPWcfD7V4QPvogIPuif4AXvo5cfLcXGDmHNYJVc5j5O6ioBJTJh3VsAvmbWsaQYr
	 Izvh32ajlwSSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A46566064C;
	Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 777FF6C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4450740BB1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kWKBoR4z9f_O for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E9F140BBA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::708"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::708;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20708.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::708])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9E9F140BBA
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:26 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:15 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:15 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 02/11] riscv: dts: Add the StarFive JHB100 EVB1 board
Date: Sun, 20 Dec 2026 03:11:49 +0800
Message-ID: <20261219191158.2358549-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
References: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0520:EE_
X-MS-Office365-Filtering-Correlation-Id: a494dd31-c1ff-47fd-726a-08df5e03fe79
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|6133799003|261009223027099003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: +JUmA+rG6HyIe0TkZg860d1hBkIl3XNtXu5syaM9o8B4L0Rt4pRvEWlEQiPn5r5ikyqwr0pasULmXuY+5KOwC0SO5TyriIn8ZxGr2YHV90O9EQrp0whM8DewN8bgaQlzxr1eVU6ZY+h1SHq3RYCFwtYiW1/+pYuCMwYaWYKLfrxpLoBYt3Wad/1uzw8oIyuPU67yn3LgTu+g6V5nqejLxDzYJHnH4qwxxN54BKdYOMZ5kWXMw3HfYpdFFF/271kwi1IG6TPlfybFaMYZsHHU0NLZpWqNZndOk0eFX9p5n3G8gAcGo5TQEFc3b+kpE1f2tJnI9FCMauQLi7Av1pRGV2om8hfJY+PPIVSWjIAtnWDGqWMo71gfwMiIUiuqhg7MSCg3SGtvOaajaKGWNKh1tnOI4HJmU2/mRbJZ33lEm++qSIC/gyFy2uW7azcwMm1op6Heu1NfPaZQzTbRsamK5iNSHmralLTwmN9eqX2Rv9KJ3odmKqdmKvjYB65E0B+k3y80uiAzYyIIpSWqRhPZsDNdfpChxSFalLAAJ1G4rP4TWLvI3ryrIaCgxveBeXmj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?1+8qOVnTKMshIbvfkWMSdWj03yyM142LnLC9FrO8TQYeHBhSKosY8E016R0v?=
 =?us-ascii?Q?H1N7BUx0QxQcbLqbCuQI2NpYXQod5CPFxZH4aMm+r8tnoogn6fPe170yNotX?=
 =?us-ascii?Q?zbJuhRBwiYphD55zLy+QkRpc6FtqKI0rRX3gwVSqCISvpe7kcIwXIfkNIqLk?=
 =?us-ascii?Q?3+6CpcoxordAUvSdtI7NlO98rL2WgUiCBYdgFZ2a1WiB6xXG0cvYy0F8L8sE?=
 =?us-ascii?Q?ClocULKyiXkZbpp5/kyx1BG8QGdmeTNQehFKyFMIiXN+umO0YjVbNB/8mbSk?=
 =?us-ascii?Q?xrKrTLHnU3ada1WDoJBPBOGPKsOkuagZVNpljypTnYcLTRIpE8vpCs3MJtbX?=
 =?us-ascii?Q?ZtvYrto3eE1E/NfvNJva0Mj99/i8Wzl3Q4uz3NO1IukagKHXpUv3nFLBN1f5?=
 =?us-ascii?Q?CQ644vkVb+3t/820tqzgnT5SMkq7pDyZ7hhpLymaKa/PVHMikoxYtvHHAtII?=
 =?us-ascii?Q?jsgaVE8A3plWTTmqKv6qGcw96ghPdk1IxzDnEyqP5VVZ2kg7Ucm6yr7vr0aE?=
 =?us-ascii?Q?7uXx3uAZ6oo9gUFXWRlpsSRrx7zkjzTTBkM28D3/ba30MeTREV6YruSfnYWV?=
 =?us-ascii?Q?8Be54ArZumDBfsKtgKbI9gs5gPIwo4BNLzpkPPh+mpUx232Am9YJ8X+ypadR?=
 =?us-ascii?Q?BnrDL7bM+pNdeJpRv2+g4paSQobGuzIg96nMbHEbvkyApZnGy9Tm0E3Bk29Z?=
 =?us-ascii?Q?6Z6gyg8w0XO611f6le926yg1Zor8uJh+ywkOBoFeHDiw5c7a10GsTpr+Npek?=
 =?us-ascii?Q?wnoxmX7JoqZDAL8hHQyFfMjuG5mzBXR6Ri/M0ZJXb6t7K5SrXhAphLpKvIfW?=
 =?us-ascii?Q?mjK37gHG6CpDk4n/3NeA8YVnnLsbcYqQGr9ztnGXI2Bf+WLP1N4ecQHXff08?=
 =?us-ascii?Q?zTEaQA57CgfSbrIJobSKPby//xRBuwZD68jCS2Q6ttKu+LA2ZoxOkSB+C0hw?=
 =?us-ascii?Q?oMkw5lniYcR0d+08bnQ3seGF627ySG+z8rs9GWD7EqTgmA7SI1jRok4syatz?=
 =?us-ascii?Q?/QUDBA7i6JYR+Exz6oUPh5jduBnRGTqJEB8VmDqHgiXCZsOJLUOWMaYnSK1e?=
 =?us-ascii?Q?gguGYtT2a95rb46Rodrogp1Jt+3TgoVXz5eFAv8T9tjjA8eBZTqaagphoT2v?=
 =?us-ascii?Q?5vwp3rQ5QI2velBNl8L2O+3s13vXNWynY7yIwHOld7hlkTmxF9HwakPoT9Es?=
 =?us-ascii?Q?g29nRZL0Tosko4ZWAnSBRgeCS3UrntZ3Jndjqz3fxpxstx4zg12VpBySGM9d?=
 =?us-ascii?Q?VPG6WN5R7rwodu5EDgbmMMF7hcWrCggoDHU0QCWvbzBk4KNALVRuVdx8ytlW?=
 =?us-ascii?Q?HEnxhyUvQx9O+K+V5iBlMqL9BA/picocS1CsMXGT++Qf5U1YojjBtGdi4E/C?=
 =?us-ascii?Q?YpDBZBFafbZJ6i5UQyVEek9Q+vofzx4QJmbz31oL4mv93KMA7CA8m4r3Qa+n?=
 =?us-ascii?Q?qThLkQwBNEJLPbzg+5kJsvdIeVyq9rzhVDQ4Vvrsl2XQ+UJwU9xvkGSPXdns?=
 =?us-ascii?Q?yAvA4fMVyw++g0ctd47XZsqGyp+atq1VRDzZ55SolZf9cl1dlA3zZK+JSLYY?=
 =?us-ascii?Q?f/5g3luhycDyJcpjVjxGt/Rk6Zy85UxnV/xiWAdCwi8gFBjSa7AhzC4DCnQr?=
 =?us-ascii?Q?vAgixLnyTcP7kipytjQiru+Ce5rvqAL8ENyU4rYzAD16rfSY8eTmiOT6dB0X?=
 =?us-ascii?Q?SIYmfDR9DB2LWyfwx3WZhAIrpOdeKusThMtP2fqeVS7U5eBvgk1xlYIu1kwl?=
 =?us-ascii?Q?B0rjM19KtmBCYngM4HBYLeZpmUlyiEs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a494dd31-c1ff-47fd-726a-08df5e03fe79
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:15.8821 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5MBhF/rPhjMsGx6/Dt70I9bB+Ra9x8mIswVfss1yc1ZclfToNz8dRDLw4qfXE1fK6ih5IJfk0uV2PSxiimT4NLAklYJzrMiqUmTi4Z+pSes=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0520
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

Add the device tree of the JHB100 EVB1 evaluation board in its
Ethernet configuration: the memory layout, the UARTs and the pin
domain settings.

The dtb rule follows CONFIG_DEFAULT_DEVICE_TREE, so that a defconfig
selects its board variant.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/dts/Makefile                    |   1 +
 arch/riscv/dts/jhb100-evb1-eth.dts         | 136 +++++++++++++++++++++
 arch/riscv/dts/jhb100-evb1-peripheral.dtsi |  32 +++++
 arch/riscv/dts/jhb100-evb1.dtsi            |  93 ++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 arch/riscv/dts/jhb100-evb1-eth.dts
 create mode 100644 arch/riscv/dts/jhb100-evb1-peripheral.dtsi
 create mode 100644 arch/riscv/dts/jhb100-evb1.dtsi

diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
index 8ba75fdb9f5..c610d16b89a 100644
--- a/arch/riscv/dts/Makefile
+++ b/arch/riscv/dts/Makefile
@@ -14,6 +14,7 @@ dtb-$(CONFIG_TARGET_XILINX_MBV) += xilinx-mbv32.dtb
 dtb-$(CONFIG_TARGET_XILINX_MBV) += xilinx-mbv64.dtb
 dtb-$(CONFIG_TARGET_XILINX_MBV) += xilinx-binman.dtb
 dtb-$(CONFIG_TARGET_ASPEED_AST2700_IBEX) += ast2700-ibex.dtb
+dtb-$(CONFIG_TARGET_STARFIVE_JHB100) += $(subst ",,$(CONFIG_DEFAULT_DEVICE_TREE)).dtb
 
 include $(srctree)/scripts/Makefile.dts
 
diff --git a/arch/riscv/dts/jhb100-evb1-eth.dts b/arch/riscv/dts/jhb100-evb1-eth.dts
new file mode 100644
index 00000000000..f3e934237d2
--- /dev/null
+++ b/arch/riscv/dts/jhb100-evb1-eth.dts
@@ -0,0 +1,136 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2025 StarFive Technology Co., Ltd.
+ */
+
+#include "jhb100-evb1.dtsi"
+#include "jhb100-evb1-peripheral.dtsi"
+
+&pinctrl_adc0 {
+	gpio-line-names =
+		"ADC0_VIN0", "ADC0_VIN1", "ADC0_VIN2", "ADC0_VIN3",		/* GPIOG0-3 */
+		"ADC0_VIN4", "ADC0_VIN5", "ADC0_VIN6", "ADC0_VIN7";		/* GPIOG4-7 */
+};
+
+&pinctrl_adc1 {
+	gpio-line-names =
+		"ADC1_VIN0", "ADC1_VIN1", "ADC1_VIN2", "ADC1_VIN3",		/* GPIOH0-3 */
+		"ADC1_VIN4", "ADC1_VIN5", "ADC1_VIN6", "ADC1_VIN7";		/* GPIOH4-7 */
+};
+
+&pinctrl_per0 {
+	gpio-line-names =
+		"I2C0_SCL", "I2C0_SDA", "I2C1_SCL", "I2C1_SDA",			/* GPIOB0-3 */
+		"I2C2_SCL", "I2C2_SDA", "I2C3_SCL", "I2C3_SDA",			/* GPIOB4-7 */
+		"I2C4_SCL", "I2C4_SDA", "I2C5_SCL", "I2C5_SDA",			/* GPIOB8-11 */
+		"I2C6_SCL", "I2C6_SDA", "I2C7_SCL", "I2C7_SDA",			/* GPIOB12-15 */
+		"I2C8_SCL", "I2C8_SDA", "I2C9_SCL", "I2C9_SDA",			/* GPIOB16-19 */
+		"I2C10_SCL", "I2C10_SDA", "I2C11_SCL", "I2C11_SDA",		/* GPIOB20-23 */
+		"GMAC2_MDC", "GMAC2_MDIO", "GMAC3_MDC", "GMAC3_MDIO",		/* GPIOB24-27 */
+		"GPIOB28", "GPIOB29", "GMAC1_MDC", "GMAC1_MDIO",		/* GPIOB28-31 */
+		"GPIOB32", "GPIOB33", "GPIOB34", "GPIOB35",			/* GPIOB32-35 */
+		"I3C12_SCL", "I3C12_SDA", "I3C13_SCL", "I3C13_SDA",		/* GPIOB36-39 */
+		"I3C14_SCL", "I3C14_SDA", "I3C15_SCL", "I3C15_SDA",		/* GPIOB40-43 */
+		"I3C0LV_SCL", "I3C0LV_SDA", "I3C1LV_SCL", "I3C1LV_SDA",		/* GPIOB44-47 */
+		"I3C2LV_SCL", "I3C2LV_SDA", "I3C3LV_SCL", "I3C3LV_SDA",		/* GPIOB48-51 */
+		"I3C4LV_SCL", "I3C4LV_SDA", "I3C5LV_SCL", "I3C5LV_SDA",		/* GPIOB52-55 */
+		"I3C6LV_SCL", "I3C6LV_SDA", "I3C7LV_SCL", "I3C7LV_SDA";		/* GPIOB56-59 */
+
+	gpioe-i3c0-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOB8-11, 32-33 */
+	gpioe-i3c1-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOB12-15, 34-35 */
+	gpioe-i3c2-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOB16-23 */
+	gpioe-i3c4-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOB36-43 */
+};
+
+&pinctrl_per1 {
+	gpio-line-names =
+		"SPI0_CS0", "SPI0_CS1", "SPI0_SCLK", "SPI0_TX",		/* GPIOC0-3 */
+		"SPI0_RX", "SFC0_CS0", "SFC0_CS1", "SFC0_SCLK",		/* GPIOC4-7 */
+		"SFC0_IO0", "SFC0_IO1", "SFC0_IO2", "SFC0_IO3",		/* GPIOC8-11 */
+		"SFC1_CS0", "SFC1_CS1", "SFC1_CS2", "SFC1_SCLK",	/* GPIOC12-15 */
+		"SFC1_IO0", "SFC1_IO1", "SFC1_IO2", "SFC1_IO3",		/* GPIOC16-19 */
+		"SFC2_CS0", "SFC2_CS1", "SFC2_CS2", "SFC2_SCLK",	/* GPIOC20-23 */
+		"SFC2_IO0", "SFC2_IO1", "SFC2_IO2", "SFC2_IO3",		/* GPIOC24-27 */
+		"SGPIO0_CLK", "SGPIO0_LD", "SGPIO0_DO", "SGPIO0_DI",	/* GPIOC28-31 */
+		"SGPIO1_CLK", "SGPIO1_LD", "SGPIO1_DO", "SGPIO1_DI";	/* GPIOC32-35 */
+
+	gpioe-spi-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOC0-4 */
+	gpioe-qspi0-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOC5-11 */
+	gpioe-qspi1-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOC12-19 */
+	gpioe-qspi2-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOC20-27 */
+};
+
+&pinctrl_per2 {
+	gpio-line-names =
+		"FACTACH0_I0", "FACTACH0_I1", "FACTACH0_I2", "FACTACH0_I3",	/* GPIOD0-3 */
+		"FACTACH0_I4", "FACTACH0_I5", "FACTACH0_I6", "FACTACH0_I7",	/* GPIOD4-7 */
+		"FACTACH0_I8", "FACTACH0_I9", "FACTACH0_I10", "FACTACH0_I11",	/* GPIOD8-11 */
+		"FACTACH0_I12", "FACTACH0_I13", "FACTACH0_I14", "FACTACH0_I15",	/* GPIOD12-15 */
+		"GPIOD16", "GPIOD17", "GPIOD18", "GMAC2_RXCLK",			/* GPIOD16-19 */
+		"GMAC2_RXDV", "GMAC2_RXD0", "GMAC2_RXD1", "GMAC2_RXD2",		/* GPIOD20-23 */
+		"GMAC2_RXD3", "GMAC2_TXCLK", "GMAC2_TXEN", "GMAC2_TXD0",	/* GPIOD24-27 */
+		"GMAC2_TXD1", "GMAC2_TXD2", "GMAC2_TXD3";			/* GPIOD28-30 */
+
+	gpionw-vref = <JHB100_PINVREF_1_8V>; /* VREF for GPIOD19-30 */
+};
+
+&pinctrl_per2pok {
+	gpio-line-names =
+		"CAN0_TXD", "CAN0_RXD", "CAN0_STBY", "CAN1_TXD",		/* GPIOD31-34 */
+		"CAN1_RXD", "CAN1_STBY", "MUX_JTAG_SEL_N1", "MUX_JTAG_EN_N1",	/* GPIOD35-38 */
+		"MUX_JTAG_SEL_N0", "MUX_JTAG_EN_N0", "PWM0_CH0", "PWM0_CH1",	/* GPIOD39-42 */
+		"PWM0_CH2", "PWM0_CH3", "PWM0_CH4", "PWM0_CH5",			/* GPIOD43-46 */
+		"PWM0_CH6", "PWM0_CH7";						/* GPIOD47-48 */
+};
+
+&pinctrl_per3 {
+	gpio-line-names =
+		"GMAC0_MDC", "GMAC0_MDIO", "GMAC0_RXD1", "GMAC0_RXD0",		/* GPIOE0-3 */
+		"GMAC0_RXDV", "GMAC3_PHY_RST", "GMAC0_TXEN", "GMAC0_TXD0",	/* GPIOE4-7 */
+		"GMAC0_TXD1", "GMAC0_RCLKI", "GMAC0_RCLKO";			/* GPIOE8-11 */
+
+	gpios-vref = <JHB100_PINVREF_1_8V>; /* VREF for GPIOE0-10 */
+};
+
+&pinctrl_emmc {
+	gpio-line-names =
+		"EMMC0_CLK", "EMMC0_RST", "EMMC0_CMD", "EMMC0_DQS",		/* GPIOF0-3 */
+		"EMMC0_DATA0", "EMMC0_DATA1", "EMMC0_DATA2", "EMMC0_DATA3",	/* GPIOF4-7 */
+		"EMMC0_DATA4", "EMMC0_DATA5", "EMMC0_DATA6", "EMMC0_DATA7";	/* GPIOF8-11 */
+};
+
+&pinctrl_sys0 {
+	gpio-line-names =
+		"GPIO_RSVD0_N0", "GPIO_RSVD0_N1", "HB_LED", "PE2RST_OUT";	/* GPIOA0-3 */
+};
+
+&pinctrl_sys0h {
+	gpio-line-names =
+		"ESPI0_IO0", "ESPI0_IO1", "ESPI0_IO2", "ESPI0_IO3",		/* GPIOA4-7 */
+		"ESPI0_CLK", "ESPI0_CS", "ESPI0_ALERT", "ESPI0_RESET",		/* GPIOA8-11 */
+		"GPIO_RSVD1_N0", "GPIO_RSVD2_N0",				/* GPIOA12-13 */
+		"GPIO_RSVD1_N1", "GPIO_RSVD2_N1";				/* GPIOA14-15 */
+};
+
+&pinctrl_sys1 {
+	gpio-line-names =
+		"ESPI1_IO0", "ESPI1_IO1", "ESPI1_IO2", "ESPI1_IO3",		/* GPIOA16-19 */
+		"ESPI1_CLK", "ESPI1_CS", "ESPI1_ALERT", "ESPI1_RESET";		/* GPIOA20-23 */
+};
+
+&pinctrl_sys2 {
+	gpio-line-names =
+		"UART0_CTS", "UART0_RTS", "UART0_TX", "UART0_RX",		/* GPIOA24-27 */
+		"GMAC1_PHY_RST", "I2CHUB_RST", "UART2_TX", "UART2_RX",		/* GPIOA28-31 */
+		"NODE0_PRSNT", "NODE1_PRSNT", "UART4_TX", "UART4_RX",		/* GPIOA32-35 */
+		"GPIOA36", "GPIOA37", "UART6_TX", "UART6_RX",			/* GPIOA36-39 */
+		"GPIOA40", "GPIOA41", "GMAC0_PHY_RST", "GMAC2_PHY_RST",		/* GPIOA40-43 */
+		"UART9_TX", "UART9_RX", "UART10_TX", "UART10_RX",		/* GPIOA44-47 */
+		"UART11_TX", "UART11_RX", "UART12_TX", "UART12_RX",		/* GPIOA48-51 */
+		"JTAGM1_TDI", "JTAGM1_TRST", "JTAGM1_TMS", "JTAGM1_TCK",	/* GPIOA52-55 */
+		"JTAGM1_TDO", "UART0_DCD", "UART0_DSR", "UART0_DTR",		/* GPIOA56-59 */
+		"UART0_RI";							/* GPIOA60 */
+
+	gpiow-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOA36-39 */
+	gpiow-inner-vref = <JHB100_PINVREF_3_3V>; /* VREF for GPIOA40-43 */
+};
diff --git a/arch/riscv/dts/jhb100-evb1-peripheral.dtsi b/arch/riscv/dts/jhb100-evb1-peripheral.dtsi
new file mode 100644
index 00000000000..0b19f95e134
--- /dev/null
+++ b/arch/riscv/dts/jhb100-evb1-peripheral.dtsi
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2025 StarFive Technology Co., Ltd.
+ */
+
+&uart9 {
+	status = "okay";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart9_pins>;
+};
+
+&uart10 {
+	status = "okay";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart10_pins>;
+};
+
+&uart11 {
+	status = "okay";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart11_pins>;
+};
+
+&uart12 {
+	status = "okay";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart12_pins>;
+};
diff --git a/arch/riscv/dts/jhb100-evb1.dtsi b/arch/riscv/dts/jhb100-evb1.dtsi
new file mode 100644
index 00000000000..a02e121beaf
--- /dev/null
+++ b/arch/riscv/dts/jhb100-evb1.dtsi
@@ -0,0 +1,93 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Copyright (c) 2025 StarFive Technology Co., Ltd.
+ */
+
+#include "jhb100.dtsi"
+#include "jhb100-pinctrl.dtsi"
+
+/ {
+	model = "StarFive JHB100 EVB-1";
+	compatible = "starfive,jhb100-evb1", "starfive,jhb100";
+
+	aliases {
+		serial4 = &uart4;
+		serial5 = &uart5;
+		serial6 = &uart6;
+		serial7 = &uart7;
+		serial8 = &uart8;
+		serial9 = &uart9;
+		serial10 = &uart10;
+		serial11 = &uart11;
+		serial12 = &uart12;
+		serial13 = &uart13;
+		serial14 = &uart14;
+	};
+
+	chosen {
+		stdout-path = "serial6:115200n8";
+	};
+
+	cpus {
+		timebase-frequency = <5000000>;
+	};
+
+	memory {
+		device_type = "memory";
+		reg = <0x0 0x40000000 0x0 0x40000000>;	/* 1GB */
+	};
+
+	reserved-memory {
+		#address-cells = <0x2>;
+		#size-cells = <0x2>;
+		ranges;
+
+		#include "jhb100-reserved-mem.dtsi"
+	};
+};
+
+&uart5 {
+	status = "disabled";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart5_pins>;
+};
+
+&uart6 {
+	status = "okay";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart6_pins>;
+};
+
+&uart7 {
+	status = "disabled";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart7_pins>;
+};
+
+&uart8 {
+	status = "disabled";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart8_pins>;
+};
+
+&uart13 {
+	status = "disabled";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart13_pins>;
+};
+
+&uart14 {
+	status = "disabled";
+	current-speed = <115200>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart14_pins>;
+};
+
+&voutcrg {
+	status = "okay";
+};
-- 
2.43.0

