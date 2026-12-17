Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B69D606BBB6
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K4jouM/c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6803160F9C;
	Thu, 17 Dec 2026 18:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SAUaaa2KP78E; Thu, 17 Dec 2026 18:53:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBDD060F92
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533590;
	b=kEs1LMn7hs4JIGXqWbB8V93Qka8h180EBjqLwsWQX1tm6sw5naGcors2/X33C9pbHiwA
	 5sYb7VXk23Nr850qk9NCa1HigB9+uC6nEow1J6Pi5Gmayh2IECM8FY3vf2LeyV7RxV0M/
	 1r1kOKRm9IifQwnXe6gtqggUn/8h7VTcBENYACwRsJ/amWfL3VioGRNE4OFTcMmizcLFi
	 gwRT2YAjwhUq0le/iUqJetPyt21NbKmIKpaeOU8TykW81yqxBAP5QrSe27pBol067+6d2
	 vuJDd8HDGy8Edvmjdi149UdeshBc7HzHH4m19+O//W1LkQVTwbm8rm7fymF9Y1gJDXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533590;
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
	bh=DPYjAHF1a/iV/vkRJyhQorPFPDPTNp5xe7cJ2t0olLY=;
	b=J/Ej/opyfYqN94Z2stUNmHDPrG1Z9yHApQi3TJAFY/ipAte80cR8iMb0YHfYp9VcE9GJ
	 KY3YxRI4qnNPJL///vW5WpU3QpnPZjtNta7wCxmr8teLgvNIu7Fgf7cxf4lKJRQq+TlKW
	 pRZ0eWa7Qsw5Z8mDWFzSR/WWSqOgNKqNo8Ncm7gfs7xvkLbTPd+JMpAmjEhY3k6iTS51e
	 XWV1jSYHlyEaXWPGmgMxIrg8PofKh3FwLaedLe+8kJFlD8OIzRXTOZ+Pi/yKwKV6Xj4Ou
	 uWsMGCJ7ocAoAcKw2upK4Jw4g+sWgRqhrD7THvg8CuyouMKaUqByYth+D+eBniu2JXA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533590;
	bh=DPYjAHF1a/iV/vkRJyhQorPFPDPTNp5xe7cJ2t0olLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K4jouM/cBFEEdmucmvWXvy19cdhT9lFKBQqAMkNGaEVKTWWYUsHWYmyM/kWHpjIoh
	 Bq9dkHDYOlhWNk+tbipoty1Wrz0LrdOMX/w/v5YtFgngvEjF18VEoT2EkgiUUYpQqO
	 o+fxMhuoGSt2YJ/DR7Z8phzt/debp4pkhSweY4jaojUpCDi+7DylyXWROz/7ZhWpJt
	 Bz6jBl5QAtj9e2VVa7GSyGLORBICHtyVxweACYSgy0vP83stNB8jPZcC/As95W9yr0
	 pw1R8NAQNR76CvpHMfmbK3b5YcLcnNcuSqBHDvm3FfXUIdGYqe8IRk1lGhsjnctIB5
	 Pof2Zn2S40SYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBDD060F92;
	Thu, 17 Dec 2026 18:53:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 412A843D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 32F7A4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zhpJlGxqFBYk for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:53:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3DD65400B8
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3DD65400B8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:53:03 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:59 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:59 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/2] ufs: Add logical unit listing, creation and removal
Date: Fri, 18 Dec 2026 02:52:39 +0800
Message-ID: <20261217185239.974023-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
References: <20261217185239.974023-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f385b92-74d3-4052-bb9f-08df5c6ef826
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4u1bHlgGAXrVBJwcEf/ZG9lwYxTlDVOaR0Z6vvaCkS9S4OMnQaL+tLobmpx6DDebVJhKldpR5Z46xKG1TCwYW6G9gWL8upNimayDUnl+kq9XKdiG9Ax1Yy+1LkNuhkb4qxZFX9Dc583VuY75XX2T3jy3q9HJe83NVp8+luGArs0Rly1q1GRjEFJmP94V27Ku2diK7tIgRyVtKaWULBXsMb6T42yOUhKQwDLEmB98+3Bfa8LxZ6vz5e9DZW/i5sumoObgYbLlhRvz9sfo65UDYjNrjyvlmOG2S7XjslbHtzWnpv84epl0ZJk2PdKsmNm2x3A+oMqqHew4Io7Mu6SsP2vegYAvkKHB4HqFBQTS/6iLmFckdze4z5RUaR2hC+eKHkvugfJaE/TcVOboVuLlY+LpNnNJaVjh/L1X0XCmHOvdCeN8zZuV+CI0mXNlq9Aaj5cLFgsHqNckzjHKkyLfOS+mYA4RY1/OFZNfLQ/8k08sGmhyg9QxSp1W7qe3v+gH1SXREiNePpHzDLmF1qoryiskLvywyLOG5IX8H2L+0cWCtna8MDb282rBmu7EQ9KM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?C7qEaMrrVlyxx0j0Ve2eNugQnyEeLE9KHVY+4VF/5Qj7w3pKa//Ovxbd4yZo?=
 =?us-ascii?Q?0jJrertZn9zM5GeSTqQEfRw8EvLCDdfpPYiQBdAudhVrkan/xSlWHWc8RK0w?=
 =?us-ascii?Q?f8U9sLPbkiiGd58eVtXD79pAfTtiUV7gZQMzE+nIxeoFOj/EBor05r2bkrW9?=
 =?us-ascii?Q?VEjQbOMfQHA/5HcHTHBVuEWSmfMBcPMqFN4tB7OXHbT26ECUdd4NYhRPqcBY?=
 =?us-ascii?Q?4hL5l5O2nr1MiGrvzr/4YOWUWoHg+dCjT0tQx1qeo0CC8hoFoOANVSLXGxSm?=
 =?us-ascii?Q?ESLpXEOxkDPf5gpeWYBZmKIaoemEb0ujRFcJSGaLn7HsF9sKWEl/aEvRpBXH?=
 =?us-ascii?Q?wNlrskgi16tUmatIAhc5Rj+VIq5q0h8KTkN9tKBLG6ZMiUlSNt2/VfMKblT/?=
 =?us-ascii?Q?azq9GwZYXQ1vbw/0Uo6usmAsYLECABBgckDJtuTM1trXnhaWkILZwZCcuhA/?=
 =?us-ascii?Q?HuqgSZBzen0I5BRqH236yB3hBTTcP/YOonPl2zhzLRT5rJGYIF6Xb965o80o?=
 =?us-ascii?Q?9/eI/q340gwd+i+KTNIY3nwkXZ4KPCccTCgGGnPPSMWTicK2/jW2BrsdMJ3z?=
 =?us-ascii?Q?bjjMaeTxBRhLtq9JJpL7FlMIq/2LuFqpkzlYFWnmvp7D/kO4gI7tDF/clK57?=
 =?us-ascii?Q?fRcaV8iEjl8pVSYqJOi24mWTma8edad4sZxnekafdF2vkxhLlLHFc86y1eqK?=
 =?us-ascii?Q?u2LLbZkw3NDwF1A8VMAnsQEFzfxhogTwNrxonw7UHHMBBOPpgJg+6JUD55+h?=
 =?us-ascii?Q?yIF1KBdoU/ipvc5nvVPENmA+N4xgChSBWf+x4CpRCAFXGcAFlVG4KCKLWlLn?=
 =?us-ascii?Q?3oxgBzWFJQnDdnIUOP6YujacaHu5TtiVJOW77LUblp2zAYhGNZabR1aaWFco?=
 =?us-ascii?Q?kEX1nAF+Qbzy0I7I464zMPjtNVvDmzNM+MLtkOw0bTTxqcCzglgeQr+zdfBb?=
 =?us-ascii?Q?Jqty9afqyS/xQ1HOEfX0ug3I2FEDDhVRf+Ki4MiZX9N7K+g3oq7jCOscN0Wo?=
 =?us-ascii?Q?vgtM7elJeS7AaC89zg+HB/ti/LEEnr/5nb541Ym4J8VTksTU62PNefCNYhq1?=
 =?us-ascii?Q?vuHHPclxT4uMzDXtrrVEoemu1PEGYSriegFAly61bfWHh8NNqenwuEQBIC41?=
 =?us-ascii?Q?y1fmfrYCkia+nfqBG6+d07Y+VokNOpYSUrE8qw3c22utmtAZUlBp68MOQkA9?=
 =?us-ascii?Q?QUru5LIONUzTVp6ULkmpjEasee1EidavKrMIBv0SFh0CowWe2XKvtVZyPGjj?=
 =?us-ascii?Q?eavJtf6HVD+0vu5qVT8ytqkOTvE1LdlJ9totSdEgJuEVsSSx834JFLAAMOaN?=
 =?us-ascii?Q?qfmzw2ZZULNORunuQ5/gNBlkPZSIVYGXXcM3ugt7TMetHAOjUXeAnai7IEFM?=
 =?us-ascii?Q?mkHLsJtlkzzy+fX1BBA7zl4wbBY8q/Fq5UnoCp0rhk7WbSruTjYCFFqe9DkD?=
 =?us-ascii?Q?PTcowpkELyCeUpwVQZTARNlKuHIuUPdkQwiCRzGNnai8vjS1soqSvoXNie7w?=
 =?us-ascii?Q?06M8rA2ta+Ebra0PhsoUj0za5l/i0wyf2ODw3YEQXiRTZYAf1ZYn4MlG0obL?=
 =?us-ascii?Q?4VP0mGHwS9KrCZFobMEGMjkQvQOZYSGDLeEZ4POYuyVPpQJ5ei8EaPgsrIcq?=
 =?us-ascii?Q?1p5Kcj9qof39urxcFEqBA22I7H0xZHn0SGiOVg+xfcfoVH4AFn3Akjqn0uAk?=
 =?us-ascii?Q?TI1CBxLIbdpKWSx71YmCm8sfj7MIBKxNxzMzYikCjyG+lTDEsWRpYk2Y5QA8?=
 =?us-ascii?Q?nAAHmnPh8a5uywXOBq5q6KY2F7fnAC8=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f385b92-74d3-4052-bb9f-08df5c6ef826
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:59.1237 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7eBvwPp3pBmcELkURUJdW4N0t8rnczciX1ZlhRijmPyjWMKAHWoQpvjApbAqZBfwiNgh6F6G5rd6mMdumYC+ZeXJBeQ7+W29bYC8G3mvj3s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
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

A board that provisions its own UFS device needs to see and change its
logical unit layout, which lives in the configuration descriptor. Add
three entry points for the ufs command:

- ufs_list_lus() prints each enabled logical unit with its size and
  whether it is boot LU A or B, and how much of the raw capacity no
  logical unit uses.
- ufs_create_lu() enables a logical unit as normal memory, with its
  size in allocation units and an optional boot LUN ID.
- ufs_remove_lu() disables one and clears its size, boot LUN ID and
  write protection.

Both of the last two read configuration descriptor 0, change the
unit's entry and write the descriptor back. The device applies the new
layout at once, and it resets the data of every logical unit. Only the
units that descriptor 0 holds can be changed: LU 0-7 on a UFS 3.x
device, even one that supports 32. Probe now keeps the offset and
length of a unit's entry, from the device descriptor. The printed
sizes assume 4 MiB allocation units.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 204 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        |  26 +++++
 include/ufs.h            |  37 +++++++
 3 files changed, 267 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 5d9359b60a9..f446ddcff5a 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -63,6 +63,8 @@
 /* maximum bytes per request */
 #define UFS_MAX_BYTES	(128 * 256 * 1024)
 
+#define UFS_BOOT_LUN_ID_MASK 0x3
+
 static inline bool ufshcd_is_hba_active(struct ufs_hba *hba);
 static inline void ufshcd_hba_stop(struct ufs_hba *hba);
 static int ufshcd_hba_enable(struct ufs_hba *hba);
@@ -1733,6 +1735,17 @@ static int ufs_scsi_exec(struct udevice *scsi_dev, struct scsi_cmd *pccb)
 	return 0;
 }
 
+static inline int ufshcd_write_desc(struct ufs_hba *hba, enum desc_idn desc_id,
+				    int desc_index, u8 *buf, u32 size)
+{
+	return ufshcd_write_desc_param(hba, desc_id, desc_index, 0, buf, size);
+}
+
+static int ufshcd_write_configuration_desc(struct ufs_hba *hba, u8 *buf, u32 size)
+{
+	return ufshcd_write_desc(hba, QUERY_DESC_IDN_CONFIGURATION, 0, buf, size);
+}
+
 static inline int ufshcd_read_desc(struct ufs_hba *hba, enum desc_idn desc_id,
 				   int desc_index, u8 *buf, u32 size)
 {
@@ -1744,11 +1757,21 @@ static int ufshcd_read_device_desc(struct ufs_hba *hba, u8 *buf, u32 size)
 	return ufshcd_read_desc(hba, QUERY_DESC_IDN_DEVICE, 0, buf, size);
 }
 
+static int ufshcd_read_configuration_desc(struct ufs_hba *hba, u8 *buf, u32 size, u8 idx)
+{
+	return ufshcd_read_desc(hba, QUERY_DESC_IDN_CONFIGURATION, idx, buf, size);
+}
+
 static int ufshcd_read_geometry_desc(struct ufs_hba *hba, u8 *buf, u32 size)
 {
 	return ufshcd_read_desc(hba, QUERY_DESC_IDN_GEOMETRY, 0, buf, size);
 }
 
+static int ufshcd_read_unit_desc(struct ufs_hba *hba, u8 *buf, u32 size, u8 lun)
+{
+	return ufshcd_read_desc(hba, QUERY_DESC_IDN_UNIT, lun, buf, size);
+}
+
 /**
  * ufshcd_read_string_desc - read string descriptor
  *
@@ -1848,6 +1871,9 @@ static int ufs_get_device_desc(struct ufs_hba *hba,
 	dev_desc->wmanufacturerid = desc_buf[DEVICE_DESC_PARAM_MANF_ID] << 8 |
 				     desc_buf[DEVICE_DESC_PARAM_MANF_ID + 1];
 
+	hba->unit_desc_cfg_off = desc_buf[DEVICE_DESC_PARAM_UD_OFFSET];
+	hba->unit_desc_cfg_len = desc_buf[DEVICE_DESC_PARAM_UD_LEN];
+
 	model_index = desc_buf[DEVICE_DESC_PARAM_PRDCT_NAME];
 
 	/* Zero-pad entire buffer for string termination. */
@@ -2184,6 +2210,184 @@ static void ufshcd_def_desc_sizes(struct ufs_hba *hba)
 	hba->desc_size.hlth_desc = QUERY_DESC_HEALTH_DEF_SIZE;
 }
 
+void ufs_list_lus(struct udevice *ufs_dev)
+{
+	u8 *desc_buf;
+	u8 idx;
+	size_t buff_len;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+	u64 unused_size_mb;
+
+	buff_len = max_t(size_t, hba->desc_size.unit_desc,
+			 QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return;
+
+	unused_size_mb = hba->total_raw_dev_cap / (1024 * 1024);
+
+	printf("LUN  | Size (MB) | Attributes\n");
+	printf("-----------------------------\n");
+
+	for (idx = 0; idx < hba->max_num_lus; idx++) {
+		ufshcd_read_unit_desc(hba, desc_buf, hba->desc_size.unit_desc, idx);
+
+		if (desc_buf[RPMB_DESC_LU_ENABLE]) {
+			//Block = 2^(logical_block_size) * physical_mem_resource
+			unsigned int size_mb = ((1 << desc_buf[RPMB_DESC_LOGICAL_BLOCK_SIZE])
+				* get_unaligned_be64(&desc_buf[RPMB_DESC_PHY_MEM_RESOURCE]))
+				/ (1024 * 1024);
+
+			printf("%02d   | %8u  | ", idx, size_mb);
+
+			char attr_buf[64] = {0};
+			int attr_len = 0;
+
+			if (desc_buf[RPMB_DESC_BOOT_LUN_ID]) {
+				if (attr_len > 0)
+					attr_len += snprintf(attr_buf + attr_len,
+							sizeof(attr_buf) - attr_len, ", ");
+				attr_len += snprintf(attr_buf + attr_len, sizeof(attr_buf)
+							- attr_len, "Boot LU %s",
+							(desc_buf[RPMB_DESC_BOOT_LUN_ID] == 1)
+							? "A" : "B");
+			}
+
+			if (attr_len > 0)
+				printf("%s", attr_buf);
+
+			printf("\n");
+			unused_size_mb -= size_mb;
+		}
+	}
+
+	printf("-----------------------------\n");
+	printf("UFS unused size (exclude RPMB): %lld MB\n",
+	       (unsigned long long)unused_size_mb);
+
+	kfree(desc_buf);
+}
+
+/*
+ * Only configuration descriptor 0 is read and written, so only the logical
+ * units whose entries it holds can be created or removed: LU 0-7 on a UFS
+ * 3.x device, even when it supports 32 logical units (those continue in
+ * configuration descriptors 1-3).
+ */
+static int ufs_check_conf_desc_lun(struct ufs_hba *hba, u32 lun)
+{
+	u32 max_lun;
+
+	if (!hba->unit_desc_cfg_len ||
+	    hba->unit_desc_cfg_off >= hba->desc_size.conf_desc)
+		return -ENODEV;
+
+	max_lun = (hba->desc_size.conf_desc - hba->unit_desc_cfg_off) /
+		  hba->unit_desc_cfg_len;
+	if (max_lun > hba->max_num_lus)
+		max_lun = hba->max_num_lus;
+
+	if (lun >= max_lun) {
+		dev_err(hba->dev, "LUN %u out of range, logical units 0-%u can be configured\n",
+			lun, max_lun - 1);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+int ufs_create_lu(struct udevice *ufs_dev, u8 lun, u32 size, u32 attr)
+{
+	int ret;
+	size_t buff_len;
+	u32 unit_idx_off;
+	u8 *desc_buf;
+	unsigned int size_mb;
+	u8 boot_lun_id;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	ret = ufs_check_conf_desc_lun(hba, lun);
+	if (ret)
+		return ret;
+
+	buff_len = max_t(size_t, hba->desc_size.conf_desc, QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return -ENOMEM;
+
+	ret = ufshcd_read_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc, 0);
+	if (ret)
+		goto out;
+
+	unit_idx_off = hba->unit_desc_cfg_off + (hba->unit_desc_cfg_len * lun);
+
+	boot_lun_id = attr & UFS_BOOT_LUN_ID_MASK;
+	if (boot_lun_id)
+		desc_buf[unit_idx_off + 1] = boot_lun_id; //Write LUN Boot ID
+
+	put_unaligned_be32(size, &desc_buf[unit_idx_off + 4]); //LUN size in 4MB units
+	desc_buf[unit_idx_off] = 1; //Enable LUN
+	desc_buf[unit_idx_off + 3] = 0; //Normal Memory Type
+
+	ret = ufshcd_write_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc);
+	if (ret) {
+		dev_err(hba->dev, "Failed to write LU descriptor for LUN %d\n", lun);
+		goto out;
+	}
+
+	size_mb = (size * 4); //Size is in 4MB units
+	printf("LUN %d created successfully (%u MB) %s\n", lun, size_mb,
+	       (boot_lun_id) ? "(Boot LUN)" : "");
+
+out:
+	kfree(desc_buf);
+	return ret;
+}
+
+int ufs_remove_lu(struct udevice *ufs_dev, int lun)
+{
+	int ret;
+	size_t buff_len;
+	u32 unit_idx_off;
+	u8 *desc_buf;
+	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
+
+	if (lun < 0)
+		return -EINVAL;
+
+	ret = ufs_check_conf_desc_lun(hba, lun);
+	if (ret)
+		return ret;
+
+	buff_len = max_t(size_t, hba->desc_size.conf_desc, QUERY_DESC_MAX_SIZE + 1);
+	desc_buf = kmalloc(buff_len, GFP_KERNEL);
+	if (!desc_buf)
+		return -ENOMEM;
+
+	ret = ufshcd_read_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc, 0);
+	if (ret)
+		goto out;
+
+	unit_idx_off = hba->unit_desc_cfg_off + (hba->unit_desc_cfg_len * lun);
+	desc_buf[unit_idx_off]     = 0; //Disable LUN
+	desc_buf[unit_idx_off + 1] = 0; //Remove Boot LUN ID
+	desc_buf[unit_idx_off + 2] = 0; //Write Protect
+	desc_buf[unit_idx_off + 4] = 0; //Clear Allocate size
+	desc_buf[unit_idx_off + 5] = 0; //Clear Allocate size
+	desc_buf[unit_idx_off + 6] = 0; //Clear Allocate size
+	desc_buf[unit_idx_off + 7] = 0; //Clear Allocate size
+
+	ret = ufshcd_write_configuration_desc(hba, desc_buf, hba->desc_size.conf_desc);
+	if (ret) {
+		dev_err(hba->dev, "Failed to write LU descriptor for LUN %d\n", lun);
+		goto out;
+	}
+
+out:
+	kfree(desc_buf);
+	return ret;
+}
+
 static int ufs_start(struct ufs_hba *hba)
 {
 	struct ufs_dev_desc card = {0};
diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
index 68b88986663..062e9bf892e 100644
--- a/drivers/ufs/ufs.h
+++ b/drivers/ufs/ufs.h
@@ -434,6 +434,30 @@ enum ufs_geometry_desc_offsets {
 	UFS_GEOMETRY_OPTIMAL_LOGICAL_BLOCK_SIZE		= 0x44
 };
 
+/* RPMB unit descriptor parameters offsets in bytes */
+enum rpmb_unit_desc_param {
+	RPMB_DESC_LENGTH			= 0x00,
+	RPMB_DESC_DESCRIPTOR_IDN		= 0x01,
+	RPMB_DESC_UNIT_INDEX			= 0x02,
+	RPMB_DESC_LU_ENABLE			= 0x03,
+	RPMB_DESC_BOOT_LUN_ID			= 0x04,
+	RPMB_DESC_LU_WRITE_PROTECT		= 0x05,
+	RPMB_DESC_LU_QUEUE_DEPTH		= 0x06,
+	RPMB_DESC_PSA_SENSITIVE			= 0x07,
+	RPMB_DESC_MEMORY_TYPE			= 0x08,
+	RPMB_DESC_REGION_ENABLE			= 0x09,
+	RPMB_DESC_LOGICAL_BLOCK_SIZE		= 0x0A,
+	RPMB_DESC_LOGICAL_BLOCK_COUNT		= 0x0B,
+	RPMB_DESC_REGION0_SIZE			= 0x13,
+	RPMB_DESC_REGION1_SIZE			= 0x14,
+	RPMB_DESC_REGION2_SIZE			= 0x15,
+	RPMB_DESC_REGION3_SIZE			= 0x16,
+	RPMB_DESC_PROVISIONING_TYPE		= 0x17,
+	RPMB_DESC_PHY_MEM_RESOURCE		= 0x18,
+	RPMB_DESC_CONTEXT_CAPABILITIES		= 0x20,
+	RPMB_DESC_LARGE_UNIT_GRAN_M1		= 0x22
+};
+
 struct ufs_hba;
 
 enum {
@@ -740,6 +764,8 @@ struct ufs_hba {
 	u32			version;
 	u32			intr_mask;
 	enum ufshcd_quirks	quirks;
+	u32			unit_desc_cfg_off;
+	u32			unit_desc_cfg_len;
 	u32			max_num_lus;
 	u64			total_raw_dev_cap;
 
diff --git a/include/ufs.h b/include/ufs.h
index f6e27d90e43..8b4c01b5f87 100644
--- a/include/ufs.h
+++ b/include/ufs.h
@@ -20,4 +20,41 @@ int ufs_probe(void);
  */
 int ufs_probe_dev(int index);
 
+/**
+ * ufs_list_lus() - List all configured Logical Units (LUs) in a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ *
+ * This function enumerates and prints information about all existing LUs
+ * (Logical Units) on the specified UFS device.
+ */
+void ufs_list_lus(struct udevice *ufs_dev);
+
+/**
+ * ufs_create_lu() - Create a new Logical Unit (LU) on a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @lun:     Logical Unit Number to assign (0-7)
+ * @size:    Size of the LU in blocks (4MB per block)
+ * @attr:    Attributes for the LU (e.g., bootable, read-only flags)
+ *
+ * This function creates a new LU on the specified UFS device with the given
+ * size and attributes.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_create_lu(struct udevice *ufs_dev, u8 lun, u32 size, u32 attr);
+
+/**
+ * ufs_remove_lu() - Remove a Logical Unit (LU) from a UFS device
+ *
+ * @ufs_dev: Pointer to the UFS device
+ * @lun:     Logical Unit Number to remove
+ *
+ * This function removes a specified LU from the UFS device.
+ *
+ * Return: 0 on success, -ve on error
+ */
+int ufs_remove_lu(struct udevice *ufs_dev, int lun);
+
 #endif
-- 
2.43.0

