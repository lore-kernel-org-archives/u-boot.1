Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8DB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EtMVoONp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 190A9821CE;
	Fri, 18 Dec 2026 21:28:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vJC6p1yupu9w; Fri, 18 Dec 2026 21:28:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6E8D9826B4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629337;
	b=JDXGMsgIOkp3ESX4JeiL6A3bJFz9meIuUqXrikYOaUvzLkIU2K3XJbQeITbOSz1rXn9q
	 3whHPVDIGxAcwheZEjtuymN01CWWL1kJM8C//Kdd89rhcSlun94gU4md/VpIYP0DXkXS8
	 5fsrs5v8AVNsuxITwBxqCvvefWPVsPmQUb5c7ab1HrS3r/oGN7Qdv+4aH9LOLmlOLq2qV
	 IcplE/0wTTjtsmW2fsr//OKI49biRJtBhp+8FTO1f2vgABb717wVXCcNMZocf74wEuhc2
	 E0oCphy9HUSo3QnOJqc7QfVUP7cB9l4f5fRVwGr8G24F5vOJBhZzP/gRYEq3l9v4YUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629337;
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
	bh=LbgZYYhnKIQgB4Gzjjv4X13InOZAzH8vDQ0j9KbiAbY=;
	b=eT5A+bvm9HTkT+gzi4KvDiUmxZOu6SQlTZ1Z061SZSB9MO0yVFn0aOU7QA6M6dWwecds
	 v6+Vc80kbUJd2dSqYizRkopXBk+h3j7qsouf4hLviGxmhHeR5dIW4xivp2aLz1/aBcIpW
	 UrFG1C0hV+SyUVzqvyKKDRxC8laEH7yhHSSMDFsFUPrsbQRGo4MP4s4bJpZD7xtMsF/Nl
	 rgipkbU3iNd8XuLAVNu3mwgOKUdeyviUUxXccou+WAwiQcU0wNwUr8EbY3ZrBp0ytXJjX
	 HvnQlHPQk3AgLMaai46mFtGvdSxmkwemrngfC1URgPo56wNYd2yzLqXl+EwSplghQQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629337;
	bh=LbgZYYhnKIQgB4Gzjjv4X13InOZAzH8vDQ0j9KbiAbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EtMVoONpQ2BFDe0GtM8mx8qfbeDqjKsBYNmbu0L/IDjS9qsjxAraT6/sonmAASNxv
	 t1VsQOZD5qZe2SOlHAOimeJP0TmjWYSWkAWLZEDL79sWA+BfzdQKqbASm6LaXYlmCp
	 9JBjq1IM8mq04uKCg+bscAPzCz8iGkb1RC+lM+w2nAN9KL8KhevEfkeVGA+dU8kpPq
	 8yciE2YFYCvMC1ZdiGJd4Hpg6tqGyDoTL4cs/HOADWKN+14KIXUBNDNhoc6pFyzGx4
	 sGoqaVl3wvDpc/pW+yYjHUyN/ilIZnUVJcLcldIdraw8o+3no6NBnGyizaPN7WNUlJ
	 O9PxgNrxX2HfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E8D9826B4;
	Fri, 18 Dec 2026 21:28:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A0FFF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFEB66100E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OcLwnvRpDTmH for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55DF8606F1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71d;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071d.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55DF8606F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:49 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:28:44 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:28:44 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/4] clk: starfive: Add the JHB100 peripheral-1/2/3 CRG drivers
Date: Sat, 19 Dec 2026 05:28:24 +0800
Message-ID: <20261218212825.3992350-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
References: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::30) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 08879931-7998-4fc8-8269-08df5d4de45e
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|5023799004;
X-Microsoft-Antispam-Message-Info: O3fNysGAMWPGBqF1/IUtk8Kdks5HRRkObH+ntXREaiuOBpswn7xP40f2OorcY6tboSmeUffsajBT7Dm96Nft/DjfZytAt/PEmvkd3DbpPMDpxU2L9+TzD2mbMmigz7lk/1tlHW1Q6U396txgCuWPeF/l51y75Lq85yxIOqt8rjAHlicicOs+JIKcn0ENjd/A7mJFEMb4pCdjXRShzFUaaoLI1umW6s2b3WX1F1f13BzB9tCRltqV6/IQMNvAofcg72eoS2SPjTej8olvSGRmz8LEL7Tn5vVKmeazg2rRKc7xzCkKuv7VTHMgzwjpWxING9JkzjetlcHTGj5qBQiio5MK3seQ0tx9S6iFGy+nvW6fQqi1UqKEqS6ItE1OsWcZksDpmljUnrXwYT2S7VrOpIfivWbD7M/3iJ9/F57/en8YAkwcbe8PXs4DX9CY7vkiiWDeVFRLhwg5flPDEAc61vu+SPih0xk0VY9FsHjPR4UIYlaNNlzivrtdZFZ1NWJiGg1/94ypuNnVfzZdM9Txq1VUF5llZ9nWAblymLl/I4Ik5hirQ9Ap/r9IOygR48A2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Lfp+y4YozFLde4THAsIzGWh701w/IwO2udVfppkUEb8fF4th253WqaFuNGSW?=
 =?us-ascii?Q?dXHOm6FuLYs5T2tMyegPtlBXptZeyo00ZMIby4p2J+NKvjj/Ho94TvT/Ehq7?=
 =?us-ascii?Q?ki26ix/LN71qIASkuIDk1PruD4Moc98VJKuRvWUszJE9462x7cxeeZpc/J+8?=
 =?us-ascii?Q?/ryIBvYykDDZJaQUANt23sub/GuXpMGM98xdK+fSetNhkYFgd4MMTj76G8KJ?=
 =?us-ascii?Q?DrWEfaaIw5N0Wr9ARZiWmGu5Vvnr5h1nu+dB2R8C8hi1M6WWwmirUWUlzCvP?=
 =?us-ascii?Q?B3OMKFuFjlFrlAMQE7BWb9uMgInbfAjZ5SW8diLtD/35bRLEW22kmkh9PIfm?=
 =?us-ascii?Q?N6Qi2A/6eLa6WjIKer7EJpBaVeLeupGxqaJbCMepba83m9x/KkCFp7hoX1OK?=
 =?us-ascii?Q?wo80mjEifjgu46BwmURyScBL5rooscCiLGJY8O0+ZQqNnfKBTSf4BJFV0np6?=
 =?us-ascii?Q?yGwAaeHTktySrjLyo9jt+gzzD4e3t8JTuJPRExVKxLkupXfkWrRNig1AgM99?=
 =?us-ascii?Q?GpNkmOW5/NLwIxlsSA39qo3bLO+PU4MnjYY/KxteIeIyp7SHrPnFzb7eKyba?=
 =?us-ascii?Q?pBfaNUHJp5aDRp/YFvrEnlub46xoH+2LeM/6+pISYGDY6kFtXEgSfbkq/Bs+?=
 =?us-ascii?Q?L8n+jGVh9KqJzdflV/TPHbcSOLdeXIJRSl2KHT1LkstfCUsDDKcbaNfBpd+1?=
 =?us-ascii?Q?FeS3QOZAUpPM8ANOrMWkvwFi+Yj7R252FMVRz1JDPbgUNj1IUBVsVmFoEdh7?=
 =?us-ascii?Q?hujuFt7IAS1eX1MsdbYJRVH15reRr1NZkYO5HxNIGiaEzsCvJGHPS+/QbHMf?=
 =?us-ascii?Q?QQTg/xYa8nvNED5x+qtEsEdQdvKD8qcIcv2sYW0rsM1fo4gU3lu02AQgiwP2?=
 =?us-ascii?Q?PSTwn6x25GE9Z3fFugnTNjJQqxwpjVoyyV3dQBVp+pPAgSqVLeg5T2Hks5hV?=
 =?us-ascii?Q?w/AwVdV/FtqfMDW1X9i0Fg3UHzjqCjkDTiZg7gyLMHOaBRCBpLazJvE9qEvi?=
 =?us-ascii?Q?oMdGOftFrsY0vWlZPKpy7W79lXPBMWklQlI47je90RkBTgnr1C1ZojcHINPY?=
 =?us-ascii?Q?iyoO9P1YTs5Gane4YjHdABom1E2fQx8Unni5/U/sWZ8Tg0hb0a0VEzEE/FMz?=
 =?us-ascii?Q?kAI9dzYxwTEi9DxKhD9gk2ZWFONOQ0GbT+yus6dk3eQaOOZ3VyCGl6/m5hhZ?=
 =?us-ascii?Q?t0p5fAzz+FWL5sPQkrPsabz7dAQkRH/mrPSVSZN2mSWKptDWJb+BQaFXBvLr?=
 =?us-ascii?Q?sYdwDt93BbTOgVO3Hghp8gIK4L7Kue0mM8udXQp9fVcrilTV35guabfvOklW?=
 =?us-ascii?Q?R0+gEt8KM/l5my9pFIZXfcCJfcmJYLHo8a5AXWsxHPtiL93lqQPsdStah9jO?=
 =?us-ascii?Q?ayihcq60zwuCYaoU1uE3nY2H72Bc+jp3d0qRgByACfpFAwdLEN9GzoSsbTjG?=
 =?us-ascii?Q?LKqMMNR62DsCovD3zFCMGuKfqmiEYIv4N6OKbMWNdeH+tGTotC+CdyzQ9ltX?=
 =?us-ascii?Q?a9k/pitQqLFnbpPsYCRhtuA8FXFPZmgJVbrpgiax+LVSZzno7WNDU/qWo0yC?=
 =?us-ascii?Q?CXGRHx/jJgFJLsABNh0LogZldpuLolpfOSw+25mOCJVZyzoVnSe076pDL/It?=
 =?us-ascii?Q?n90VrS+McMwzEZLpkJ2iTEsRNgyTr+LO0zkIdwfuI/C+xOCd3XPdaLjC3foB?=
 =?us-ascii?Q?+7wwBArB55PEsdnfscPunQDBKapAxK8CX/zJwqtIxM8I1WxnjqphODtxY0As?=
 =?us-ascii?Q?mhOVBtXBlG5aeJm/zhqJ6guu56KVBjg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08879931-7998-4fc8-8269-08df5d4de45e
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:28:43.6929 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BCD13Hiw8AvdCGQiLXQeMYrAaV9wIoMvmGorNb5p9r3mk2Vj6ERT00KjMXdKOET3hIphjc39irsSYphMVb0dq2xeChCtWIVCSsI7oUvFxz0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0838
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

Add the drivers of the remaining JHB100 peripheral CRG domains:

  - peripheral 1: the SFC and SPI controllers, eMMC, UFS, SGPIO and
    their DMA controllers
  - peripheral 2: the GMAC2/3 Ethernet controllers, CAN, RTC, ADC and
    the fan tachometer
  - peripheral 3: the GMAC0/1 Ethernet controllers and PECI

Peripheral 2 and 3 are only built for U-Boot proper, as nothing in SPL
needs them.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/starfive/Kconfig           |  21 +++
 drivers/clk/starfive/Makefile          |   5 +
 drivers/clk/starfive/clk-jhb100-per1.c | 190 +++++++++++++++++++++++++
 drivers/clk/starfive/clk-jhb100-per2.c | 182 +++++++++++++++++++++++
 drivers/clk/starfive/clk-jhb100-per3.c | 130 +++++++++++++++++
 5 files changed, 528 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-jhb100-per1.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per2.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-per3.c

diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index 362d100ec11..21949a406b8 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -47,3 +47,24 @@ config CLK_STARFIVE_JHB100_PER0
 	help
 	  Say yes here to support Peripheral-0 Clock Driver
 	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_PER1
+	bool "StarFive JHB100 Peripheral-1 clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support Peripheral-1 Clock Driver
+	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_PER2
+	bool "StarFive JHB100 Peripheral-2 clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support Peripheral-2 Clock Driver
+	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_PER3
+	bool "StarFive JHB100 Peripheral-3 clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support Peripheral-3 Clock Driver
+	  on the StarFive JHB100 SoC.
diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index 7a45d275f8f..2d5f84a72e7 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -9,3 +9,8 @@ obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys1.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_SYS)		+= clk-jhb100-sys2.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_PER0)		+= clk-jhb100-per0.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_PER1)		+= clk-jhb100-per1.o
+ifndef CONFIG_SPL_BUILD
+obj-$(CONFIG_CLK_STARFIVE_JHB100_PER2)		+= clk-jhb100-per2.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_PER3)		+= clk-jhb100-per3.o
+endif
diff --git a/drivers/clk/starfive/clk-jhb100-per1.c b/drivers/clk/starfive/clk-jhb100-per1.c
new file mode 100644
index 00000000000..1d65549f90b
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-per1.c
@@ -0,0 +1,190 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+#ifdef CONFIG_SPL_BUILD
+static struct clk_info per1crg_clk_info[] = {
+#ifdef CONFIG_DESIGNWARE_SPI
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC0,	"main_icg_en_sfc0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC1,	"main_icg_en_sfc1",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC2,	"main_icg_en_sfc2",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SPI0,	"main_icg_en_spi0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+#endif
+#ifdef CONFIG_MMC
+	{ JHB100_PER1CLK_EMMC0_BCLK,		"emmc0_bclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_EMMC0_CCLK,		"emmc0_cclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_EMMC0,	"main_icg_en_emmc0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+#endif
+#ifdef CONFIG_DWC_UFS_STARFIVE
+	{ JHB100_PER1CLK_100,		"per1_100",
+		"per1_600",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_UFS_REF,	"ufs_ref",
+		"pll7",		NULL,	CLK_DIVIDER,	7 },
+	{ JHB100_PER1CLK_UFS_300,	"ufs_300",
+		"per1_600",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_150,	"ufs_150",
+		"per1_600",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_UFS_400,	"ufs_400",
+		"per1_800",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_75,	"ufs_75",
+		"ufs_150",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_37_5,	"ufs_37_5",
+		"ufs_75",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_7_5,	"ufs_7_5",
+		"ufs_75",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_UFS_1_875,	"ufs_1_875",
+		"ufs_7_5",	NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER1CLK_UFS_7_143,	"ufs_7_143",
+		"per1_143",	NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER1CLK_UFS_3_5715,	"ufs_3_5715",
+		"ufs_7_143",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_UFS,	"main_icg_en_ufs",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+#endif
+};
+#else
+static struct clk_info per1crg_clk_info[] = {
+	{ JHB100_PER1CLK_100,	"per1_100",
+		"per1_600",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_1,	"per1_1",
+		"per1_100",	NULL,	CLK_DIVIDER,	7 },
+	{ JHB100_PER1CLK_200_DIVN0,	"200_divn0",
+		"per1_800",	NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER1CLK_200_DIVN1,	"200_divn1",
+		"per1_800",	NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER1CLK_200_DIVN2,	"200_divn2",
+		"per1_800",	NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER1CLK_200_DIVN3,	"200_divn3",
+		"per1_800",	NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER1CLK_200_CCLK_DIV,	"200_cclk_div",
+		"per1_200",	NULL,	CLK_DIVIDER,	11 },
+	{ JHB100_PER1CLK_SGPIO0_PCLK,	"sgpio0_pclk",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_SGPIO0_DCLK,	"sgpio0_dclk",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_SGPIO1_PCLK,	"sgpio1_pclk",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_SGPIO1_DCLK,	"sgpio1_dclk",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_EMMC0_BCLK,	"emmc0_bclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_EMMC0_CCLK,	"emmc0_cclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC1_1CH_CORE,	"dmac1_1ch_core",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC1_1CH_ACLK,	"dmac1_1ch_aclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC2_1CH_CORE,	"dmac2_1ch_core",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC2_1CH_ACLK,	"dmac2_1ch_aclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC3_1CH_CORE,	"dmac3_1ch_core",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC3_1CH_ACLK,	"dmac3_1ch_aclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC0_2CH_CORE,	"dmac0_2ch_core",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_DMAC0_2CH_ACLK,	"dmac0_2ch_aclk",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_UFS_REF,	"ufs_ref",
+		"pll7",		NULL,	CLK_DIVIDER,	7 },
+	{ JHB100_PER1CLK_UFS_300,	"ufs_300",
+		"per1_600",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_150,	"ufs_150",
+		"per1_600",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_UFS_400,	"ufs_400",
+		"per1_800",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_75,	"ufs_75",
+		"ufs_150",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_37_5,	"ufs_37_5",
+		"ufs_75",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_UFS_7_5,	"ufs_7_5",
+		"ufs_75",	NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_PER1CLK_UFS_1_875,	"ufs_1_875",
+		"ufs_7_5",	NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER1CLK_UFS_7_143,	"ufs_7_143",
+		"per1_143",	NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER1CLK_UFS_3_5715,	"ufs_3_5715",
+		"ufs_7_143",	NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC0,	"main_icg_en_sfc0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC1,	"main_icg_en_sfc1",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SFC2,	"main_icg_en_sfc2",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SPI0,	"main_icg_en_spi0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_EMMC0,	"main_icg_en_emmc0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SGPIO0,	"main_icg_en_sgpio0",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SGPIO1,	"main_icg_en_sgpio1",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_SENSORS_PERIPH1,	"main_icg_en_sensors_periph1",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_DMAC_SFC0,	"main_icg_en_dmac_sfc0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_DMAC_SFC1,	"main_icg_en_dmac_sfc1",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_DMAC_SFC2,	"main_icg_en_dmac_sfc2",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_DMAC_SPI0,	"main_icg_en_dmac_spi0",
+		"per1_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_RAS,	"main_icg_en_ras",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER1CLK_MAIN_ICG_EN_UFS,	"main_icg_en_ufs",
+		"per1_100",	NULL,	CLK_GATE,	0 },
+};
+#endif /* CONFIG_SPL_BUILD */
+
+static int jhb100_per1crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg and sys2crg drivers are instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys2crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, per1, per1crg_clk_info, ARRAY_SIZE(per1crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(per1);
+
+JHB100_CLK_OPS(per1);
+
+static const struct udevice_id jhb100_per1crg_match[] = {
+	{ .compatible = "starfive,jhb100-per1crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(per1crg) = {
+	.name = "clk-starfive-jhb100-per1",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_per1crg_match,
+	.probe = jhb100_per1crg_probe,
+	.ops = &jhb100_per1_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-per2.c b/drivers/clk/starfive/clk-jhb100-per2.c
new file mode 100644
index 00000000000..ae4bb3a6ec9
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-per2.c
@@ -0,0 +1,182 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+static const char *gmac2_rmii_mux[MAX_NUM_PARENTS] = {
+	[0] = "per2-gmac2-rmii-ref",
+	[1] = "gmac2_rmii_50",
+};
+
+static const char *gmac2_rgmii_125_mux[MAX_NUM_PARENTS] = {
+	[0] = "per2-gmac2-rgmii-rx",
+	[1] = "per2_125",
+};
+
+static const char *gmac2_tx_mux[MAX_NUM_PARENTS] = {
+	[0] = "gmac2_rmii_div",
+	[1] = "gmac2_rgmii_div",
+};
+
+static const char *gmac2_rx_mux[MAX_NUM_PARENTS] = {
+	[0] = "gmac2_rmii_div",
+	[1] = "gmac2_rgmii_125_mux",
+};
+
+static const char *gmac2_txck_mux[MAX_NUM_PARENTS] = {
+	[0] = "gmac2_rmii_50",
+	[1] = "gmac2_tx_mux",
+};
+
+static const char *gmac3_tx_125_mux[MAX_NUM_PARENTS] = {
+	[0] = "per2-gmac3-sgmii-tx",
+	[1] = "per2_125",
+};
+
+static const char *gmac3_rx_125_mux[MAX_NUM_PARENTS] = {
+	[0] = "per2-gmac3-sgmii-rx",
+	[1] = "per2_125",
+};
+
+static struct clk_info per2crg_clk_info[] = {
+	{ JHB100_PER2CLK_300,			"per2_300",
+		"per2_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER2CLK_100,			"per2_100",
+		"per2_400",		NULL,	CLK_DIVIDER,	3 },
+	{ JHB100_PER2CLK_50,			"per2_50",
+		"per2_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER2CLK_GMAC2_RMII_50,		"gmac2_rmii_50",
+		"per2_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER2CLK_CAN0_CORE_DIV,		"can0_core_div",
+		"per2_400",		NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER2CLK_CAN1_CORE_DIV,		"can1_core_div",
+		"per2_400",		NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER2CLK_CAN0_TIMER,		"can0_timer",
+		"per2_100",		NULL,	CLK_DIVIDER,	7 },
+	{ JHB100_PER2CLK_CAN1_TIMER,		"can1_timer",
+		"per2_100",		NULL,	CLK_DIVIDER,	7 },
+	{ JHB100_PER2CLK_RTC_CORE_DIV,		"rtc_core_div",
+		"osc",			NULL,	CLK_DIVIDER,	10 },
+	{ JHB100_PER2CLK_GMAC2_RMII_MUX_DLY,	"gmac2_rmii_mux_dly",
+		"",	gmac2_rmii_mux,		CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC2_RMII_DIV,	"gmac2_rmii_div",
+		"gmac2_rmii_mux_dly",	NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER2CLK_GMAC2_RGMII_125_MUX,	"gmac2_rgmii_125_mux",
+		"",	gmac2_rgmii_125_mux,	CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC2_RGMII_DIV,	"gmac2_rgmii_div",
+		"per2_125",		NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER2CLK_GMAC2_TX_MUX,		"gmac2_tx_mux",
+		"",	gmac2_tx_mux,		CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC2_TX_180_BUF,	"gmac2_tx_180_buf",
+		"gmac2_tx_mux",		NULL,	CLK_INV,	0 },
+	{ JHB100_PER2CLK_GMAC2_RX_MUX_DLY,	"gmac2_rx_mux_dly",
+		"",	gmac2_rx_mux,		CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC2_RX_180_BUF,	"gmac2_rx_180_buf",
+		"gmac2_rx_mux_dly",	NULL,	CLK_INV,	0 },
+	{ JHB100_PER2CLK_GMAC2_TXCK_MUX_DLY,	"gmac2_txck_mux_dly",
+		"",	gmac2_txck_mux,		CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC3_TX_125_MUX,	"gmac3_tx_125_mux",
+		"",	gmac3_tx_125_mux,	CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC3_RX_125_MUX,	"gmac3_rx_125_mux",
+		"",	gmac3_rx_125_mux,	CLK_MUX,	0 },
+	{ JHB100_PER2CLK_GMAC3_TX_DIV,		"gmac3_tx_div",
+		"gmac3_tx_125_mux",	NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER2CLK_GMAC3_RX_DIV,		"gmac3_rx_div",
+		"gmac3_rx_125_mux",	NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER2CLK_SENSORS_PERIPH2,	"sensors_periph2",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_FAN_TACH_PCLK,		"fan_tach_pclk",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_TX_I,	"ether0_rmiiandrgmii_tx_i",
+		"gmac2_tx_mux",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_RX_I,	"ether0_rmiiandrgmii_rx_i",
+		"gmac2_rx_mux_dly",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_TX_180_I,	"ether0_rmiiandrgmii_tx_180_i",
+		"gmac2_tx_180_buf",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_RX_180_I,	"ether0_rmiiandrgmii_rx_180_i",
+		"gmac2_rx_180_buf",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_PTP_REF_I,	"ether0_rmiiandrgmii_ptp_ref_i",
+		"per2_50",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_RMII_I,	"ether0_rmiiandrgmii_rmii_i",
+		"gmac2_rmii_mux_dly",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_CSR_I,	"ether0_rmiiandrgmii_csr_i",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER0_RMIIANDRGMII_ACLK_I,	"ether0_rmiiandrgmii_aclk_i",
+		"per2_300",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_RMIIANDRGMII_IOMUX_GMAC2_TXCK,	"rmiiandrgmii_iomux_gmac2_txck",
+		"gmac2_txck_mux_dly",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_TX_I,	"ether1_sgmii_tx_i",
+		"gmac3_tx_div",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_RX_I,	"ether1_sgmii_rx_i",
+		"gmac3_rx_div",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_TX_125_I,	"ether1_sgmii_tx_125_i",
+		"gmac3_tx_125_mux",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_RX_125_I,	"ether1_sgmii_rx_125_i",
+		"gmac3_rx_125_mux",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_PTP_REF_I,	"ether1_sgmii_ptp_ref_i",
+		"per2_50",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_CSR_I,	"ether1_sgmii_csr_i",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_ACLK_I,	"ether1_sgmii_aclk_i",
+		"per2_300",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_PHY_PCLK_I,	"ether1_sgmii_phy_pclk_i",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_ETHER1_SGMII_REF_25_I,	"ether1_sgmii_ref_25_i",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_CAN0,	"main_icg_en_can0",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_CAN1,	"main_icg_en_can1",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_DMAC_8CH,	"main_icg_en_dmac_8ch",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_RTC_SCAN,	"main_icg_en_rtc_scan",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_ADC0,	"main_icg_en_adc0",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_ADC1,	"main_icg_en_adc1",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_GMAC2,	"main_icg_en_gmac2",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER2CLK_MAIN_ICG_EN_GMAC3,	"main_icg_en_gmac3",
+		"per2_100",		NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_per2crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg driver is instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, per2, per2crg_clk_info, ARRAY_SIZE(per2crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(per2);
+
+JHB100_CLK_OPS(per2);
+
+static const struct udevice_id jhb100_per2crg_match[] = {
+	{ .compatible = "starfive,jhb100-per2crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(per2crg) = {
+	.name = "clk-starfive-jhb100-per2",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_per2crg_match,
+	.probe = jhb100_per2crg_probe,
+	.ops = &jhb100_per2_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-per3.c b/drivers/clk/starfive/clk-jhb100-per3.c
new file mode 100644
index 00000000000..669cd0b3dc4
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-per3.c
@@ -0,0 +1,130 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author:	ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author:	Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+static const char *gmac1_tx_125_mux[MAX_NUM_PARENTS] = {
+	[0] = "per3-gmac1-sgmii-tx",
+	[1] = "per3_125",
+};
+
+static const char *gmac1_rx_125_mux[MAX_NUM_PARENTS] = {
+	[0] = "per3-gmac1-sgmii-rx",
+	[1] = "per3_125",
+};
+
+static const char *gmac0_rmii_mux[MAX_NUM_PARENTS] = {
+	[0] = "gmac0_rmii_pll",
+	[1] = "per3-gmac0-rmii-rclki",
+};
+
+static struct clk_info per3crg_clk_info[] = {
+	{ JHB100_PER3CLK_300,			"per3_300",
+		"per3_600",		NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER3CLK_200,			"per3_200",
+		"per3_600",		NULL,	CLK_DIVIDER,	9 },
+	{ JHB100_PER3CLK_GMAC1_PTP_REF,		"gmac1_ptp_ref",
+		"per3_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER3CLK_GMAC1_TX_125_MUX,	"gmac1_tx_125_mux",
+		"",	gmac1_tx_125_mux,	CLK_MUX,	0 },
+	{ JHB100_PER3CLK_GMAC1_TX,		"gmac1_tx",
+		"gmac1_tx_125_mux",	NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER3CLK_GMAC1_RX_125_MUX,	"gmac1_rx_125_mux",
+		"",	gmac1_rx_125_mux,	CLK_MUX,	0 },
+	{ JHB100_PER3CLK_GMAC1_RX,		"gmac1_rx",
+		"gmac1_rx_125_mux",	NULL,	CLK_DIVIDER,	6 },
+	{ JHB100_PER3CLK_GMAC0_PTP_REF,		"gmac0_ptp_ref",
+		"per3_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER3CLK_GMAC0_RMII_PLL,	"gmac0_rmii_pll",
+		"per3_100",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_PER3CLK_GMAC0_RMII_MUX,	"gmac0_rmii_mux",
+		"",	gmac0_rmii_mux,		CLK_MUX,	0 },
+	{ JHB100_PER3CLK_GMAC0_RMII_MUX_DIV2,	"gmac0_rmii_mux_div2",
+		"gmac0_rmii_mux",	NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_PER3CLK_ETHER0_RMII_CLK_TX_I,	"ether0_rmii_clk_tx_i",
+		"gmac0_rmii_mux_div2",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_RMII_CLK_RX_I,	"ether0_rmii_clk_rx_i",
+		"gmac0_rmii_mux_div2",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_RMII_CLK_PTP_REF_I,	"ether0_rmii_clk_ptp_ref_i",
+		"gmac0_ptp_ref",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_RMII_CLK_RMII_I,	"ether0_rmii_clk_rmii_i",
+		"gmac0_rmii_mux",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_RMII_CLK_CSR_I,	"ether0_rmii_clk_csr_i",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_RMII_ACLK_I,	"ether0_rmii_aclk_i",
+		"per3_300",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_GMAC0_RMII_RCLKO,	"gmac0_rmii_rclko",
+		"gmac0_rmii_pll",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_TX_I,	"ether0_sgmii_clk_tx_i",
+		"gmac1_tx",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_RX_I,	"ether0_sgmii_clk_rx_i",
+		"gmac1_rx",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_TX_125_I,	"ether0_sgmii_clk_tx_125_i",
+		"gmac1_tx_125_mux",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_RX_125_I,	"ether0_sgmii_clk_rx_125_i",
+		"gmac1_rx_125_mux",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_PTP_REF_I,	"ether0_sgmii_clk_ptp_ref_i",
+		"gmac1_ptp_ref",	NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_REF_25_I,	"ether0_sgmii_clk_ref_25_i",
+		"osc",			NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_CLK_CSR_I,	"ether0_sgmii_clk_csr_i",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_ACLK_I,	"ether0_sgmii_aclk_i",
+		"per3_300",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_ETHER0_SGMII_PHY_PCLK_I,	"ether0_sgmii_phy_pclk_i",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_MAIN_ICG_EN_SENSORS_PERIPH3,	"main_icg_en_sensors_periph3",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_MAIN_ICG_EN_PECI0,	"main_icg_en_peci0",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_MAIN_ICG_EN_PECI1,	"main_icg_en_peci1",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_MAIN_ICG_EN_GMAC0,	"main_icg_en_gmac0",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_PER3CLK_MAIN_ICG_EN_GMAC1,	"main_icg_en_gmac1",
+		"per3_100",		NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_per3crg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg and sys1crg drivers are instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys1crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, per3, per3crg_clk_info, ARRAY_SIZE(per3crg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(per3);
+
+JHB100_CLK_OPS(per3);
+
+static const struct udevice_id jhb100_per3crg_match[] = {
+	{ .compatible = "starfive,jhb100-per3crg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(per3crg) = {
+	.name = "clk-starfive-jhb100-per3",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_per3crg_match,
+	.probe = jhb100_per3crg_probe,
+	.ops = &jhb100_per3_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.43.0

