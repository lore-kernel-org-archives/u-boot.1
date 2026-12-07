Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8882E606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wCG512Ty
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 667A560765;
	Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HyJ5lizkUUuC; Mon,  7 Dec 2026 13:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBA9A606F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649334;
	b=fDdlyVrcsa5AXFJEOooMbxiGEDt1hbPtGslrXADy6AXPb71KsAwKrLvbY84Z9dTzc5+n
	 Z0J2WwwtGFeNnacUTL0KuDfAJKpDc6jB3TsQZgQnm5gRgH0Ad27wHGfIXL5RCXdUo0rCZ
	 MWURij5aBXl3T5GfmF0y6XhOktWQw7DtmNhEsQrOXgnhd8rp1hsnJo3r8hIgH5UObVptR
	 8pqxZjnAm7pYfiERb9zZKiM74GrvbYGOZNaEIf2KQoeAWE6tWQHyuG+3NXwWm3w0n6VGr
	 Al4HeqOkUpKTz3U5e5tPCgmOJzx2WMtdX006fwuyHOTqq6Kj1h1qFAWq7qBTE8uKSag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649334;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2Ynayyk4Ioc3wl8AU+X1YDa7QdsXtsliyvil2Cq4QrA=;
	b=FGD/udFEJgyLy4jsTJwXx3AlOPECtC9oslAKf69SZYk5FfqjZMMVgwLZWRFAMQdNuWFY
	 B88LO17nuUYBk/R7uzqII52kb4QofmqpFBd4e2eCa0OrXLazisyfhchsTqSKx7pSVHGaL
	 oWWWvPbtet2RHKmoKlKRdhXD/Za8iI1InxHCvcZvXGIS8W5/RVx33JgGlHF56lyFPFfq0
	 VhYZR6dOq/syG4GY3W53YAQNBijNkS8AgcH8xMsnxc2lcdILfXLpjdBtaZlkaO/YhWywX
	 mIwSAOUTf7nEey2h45SXYuAtvTGvDhVRZhDOIhadfUl9v9NrOxoxAjdIQLSKz9h+dsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649334;
	bh=2Ynayyk4Ioc3wl8AU+X1YDa7QdsXtsliyvil2Cq4QrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wCG512TytH3TAl5pXhsxJ20fBByFAlN8ZpCnL4E3lXGKjxPTs2OIPsjs67CRaS40q
	 AKkXN6Xs6Xe0qdGAP1o8BkFQfeD989NxxzPkk6xlRtHZFsT3dhwX/qnFoDZQABE1AQ
	 cbaZSiT4VXhVvvh58Ii8bqmlwFnna7DCxmHs8M3jHzPlyTPXOMBQSOEdZTKxhx8ct5
	 pmO1BUdfeZRKBUkE1ijdCQ6g9Z2VA3c9U151LnA8Go/I3L+WphdhfzHSO3KbWMLw2V
	 k+ND+oW9IotWtmaqXpLU/22b0cERBA38Kw7BYb3fw88JMtiN+yYx95Op8N4V3rrdLX
	 av0+/zkPOhpqw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBA9A606F5;
	Mon,  7 Dec 2026 13:15:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0347D2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:10:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DD78440085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:10:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qOBqVFtOvXv5 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 08:10:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 14E9D40070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::719"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::719;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20719.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::719])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14E9D40070
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:10:01 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0728.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Mon, 7 Dec
 2026 07:55:09 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0639.017; Mon, 7 Dec 2026 07:55:09 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, gsmecher@t0.technology,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/2] xyz-modem: Do not wait for an idle line after a header
 timeout
Date: Mon,  7 Dec 2026 15:54:45 +0800
Message-ID: <20261207075445.2033253-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
References: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0728:EE_
X-MS-Office365-Filtering-Correlation-Id: dac72f7d-7624-4ca8-e9b5-08df54376a52
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|18002099003|22082099003|38350700014|261021123027099003|261022075727099003|261021121427099003|56012099006|261102123227099003|10067099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info: 0RNLbgOg4lnchfhwfYF2QOUtzIyGyXcwg+V7oGg9WMEUltefZmlmAtn5A6yBPscaKxF3Y0RwQ7xDxdZao8LetEXCzDqNXAO0nl3BimqNin1H+GZNNiA4/n7XeTRb29+MF6597G5T/c4NedC6JBv7m3rVq8YTUoiw0qNYYFu6R9ne56xqGEFyWbYn7V8PVSynq1UKOdWawv0mrJnb4mOiNvZyexaJgSUk+K/uW1lUVKmajadxvMWwZhWcSIgttjh+oXJ359FDjh+fhak/pGtIeaDX42o+jNzm23xEtOKirmkIysQZnasXioFTU/XSoRWFW8l/Bu/ZyJ1Y687zlZBpK1cH1i/kWrM7GJVzsbE3wEUmoXitMJ5oaG83JtcuiVaDV2GYeAIANikBLXUdJ3R9EjPrP8UGR92HL+ypd+/A90CnU2L/VKXdrHB3w0VMdAVEDTruDTEXOZmdHBDd8iItRQcLSSSWRHChLdgavynoolGy7S922YEDgYr4Q1fYo12vW706GUmpxClFJzKOCf5ZG1jYfH/D8ju2Vv9CTVcWmmZAFDZoShW6KbOf9Ve8RRBC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(261021123027099003)(261022075727099003)(261021121427099003)(56012099006)(261102123227099003)(10067099003)(261009223027099003)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0moMXq+vBmVU60/6yyU8QDkMyeC4dymCzC4VaFAPHen5hqJtJQ6ZU3sIUbps?=
 =?us-ascii?Q?7nKCOal4PHIKGpUnbLGFAScnU/OBY3BnBDrV6KBTiSdKhebbld4nxnhhN5MZ?=
 =?us-ascii?Q?X/Y4vXlb2NDIDd8aQa8v0ykGG7FpozsBEL8njytBVF4BT0NuilQPkUGa86d5?=
 =?us-ascii?Q?oxLH3mLsX6cPKOUfstefvtcl3l5rXurN4ikaWu5lUfLAgEd4AEXvFp+ZsIG6?=
 =?us-ascii?Q?qTkADnc1ssXNTpFJcwKd7n6W09JrPfLAdrib+XGcjIr5E3EEhunLHhSRqHfW?=
 =?us-ascii?Q?tMgHkiMVx2+Ab7T1n5Zb0FtfWO9EVyVFXlb/VbhIMcNUkGRuEHTC1Hm2kxJH?=
 =?us-ascii?Q?pMsRPJaOeXxGWMDYZt0G14ZpWCJVcu3Y4Yn2OcnfwdDg+hSLUwLG6/gvlT+5?=
 =?us-ascii?Q?d4xzpLMrQimlbaIakF2JQ+zmHGf+4Md+QYDKvlHIQ5sP0FuMKFtQiHAvUW3N?=
 =?us-ascii?Q?lyAoBpmnpr6LaBDPagK+RZS8+VVdZonjf/QbMuD/GT/OYi540ianMQPEa+pK?=
 =?us-ascii?Q?wC4OnVyPBKEa0T3OrgvC1yGWtYYTrFj10UGAzxliMycPKv8nZe+Dz7cRpslp?=
 =?us-ascii?Q?4yQOUmPtQtxN0TTEsquNNMjrl85vPXyBC8isFB5OJVoERSWRGsyLvZoTEhYv?=
 =?us-ascii?Q?6wJIMFyM/jkNKexqF4XWgwJqOy85ttUqkRxFJO11slO7PNalyVCEzSJgAZQg?=
 =?us-ascii?Q?zOe7imuETn1hSNLsxXlCdB1FOCO1metOAwEPHPCtZUAg3wBO4eM5AwBL8apb?=
 =?us-ascii?Q?o5N7VnI9nyM2vHzvWNRMWWyLaFdyqDOJQs5cOxiEPOiwCxy3G8YQJnOJIaop?=
 =?us-ascii?Q?/LXuL76iy64vPNS9gIrxuFuDxiUvtZOW52VF0Mn1aaRCWCulzeGTZrzzUJ99?=
 =?us-ascii?Q?zEpB9CWfF6JkDnsLtecPzboYl/HneZelehYfalrBwG4WCVa6f4XwzqkfGgat?=
 =?us-ascii?Q?jNBDelCcVjLB9rg7xZhsTWdZ+eTMx1/CRUkLgVuJsBWoZyMgA9QtBXJg9sJc?=
 =?us-ascii?Q?jMNT3ug8RUzAHVyiXHJX2kb3PLJRE7kwFLiSAEyygVCioV6Qn4PAdG6L9Wjv?=
 =?us-ascii?Q?JGwYvpq9LF6mkmgpRL5G0r4JfU39aZwvhntpyCocrlLg/Wfiz5GsWAAsNXV1?=
 =?us-ascii?Q?xroCPfnet0YiWI0m+jphlb/uDaoCzgWx025MCzzt+rG1ETvEdLTJph/dkejv?=
 =?us-ascii?Q?VmGrRdGrWSane+sYlTJkBHFAv4R4UKFjmr8kN8oHaoxj4s5FsUProjnAOJhl?=
 =?us-ascii?Q?uUSnxDEaNGk9IyPSG1uDYKzlNwva7rAe2GkqSwScTZ62PllslJ3fMjp5drZa?=
 =?us-ascii?Q?p3c1DVElEILg625dxCE4sWOchqo7J6WlPicphizljVcbHqhLtB2++n6LxY34?=
 =?us-ascii?Q?7xfeQBAyMMdi5d4BRn1awux1ZY/Mvz1rM2tx39/qaAWpAufuuyWq2LP0yNYZ?=
 =?us-ascii?Q?HJy4x192b1HzpNoi3YIZjw1NWdPKWSnz6Q60SJ8cH1ILl88KujTC9lPaQzo+?=
 =?us-ascii?Q?mITUBL3i/Uvjxxu04m6BIqZCpF3rf/JE9E8D3kAp/IuzSe+xuG8k9J3sbn6B?=
 =?us-ascii?Q?VG6Pg8LC9k5k07DesxWFSJakwhbE+Ta7ecSw91anT3gFZFt6PhmBTQj4EPrZ?=
 =?us-ascii?Q?iu3WbEXnifN/7Yn8R/Qf4pKz5O7AfSS8aPHzCk6tNImoJ4ZCoxXngrxE5Jcm?=
 =?us-ascii?Q?/lzL1XG8Im+tNhbWuNEPZqIq9jBlMzDawqmF7YwMq+nii22K+dtv7huqDTjF?=
 =?us-ascii?Q?k0dh8+m93NW+Be537k1xdFjgUJ29dGM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac72f7d-7624-4ca8-e9b5-08df54376a52
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:55:09.5451 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IEUpEIDqUH1RQ637R2gJwjM64YLAG9PwTXgzaRWNwOV/mEoX3hfE6pvX8zCVXEobq/Wl8oR3URAxXYTShscip3KeRebocjTFB0Hcu3cXCeY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0728
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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

When no header character arrives within xyzModem_CHAR_TIMEOUT,
xyzModem_get_hdr() calls xyzModem_flush(), which reads until the line
has been quiet for another full xyzModem_CHAR_TIMEOUT. The timeout has
just shown that the line is quiet: CYGACC_COMM_IF_GETC_TIMEOUT() only
gives up when no character is pending. So the flush adds a second
timeout to every poll retry, and throws away the sender's reply if one
starts arriving during it.

Drop the flush from that path; framing errors and aborts still flush.
The 250 ms delay before the next poll is left as it is, so each retry
gets exactly one xyzModem_CHAR_TIMEOUT shorter.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 common/xyzModem.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/common/xyzModem.c b/common/xyzModem.c
index c4232d5bcff..3bcb1d812b6 100644
--- a/common/xyzModem.c
+++ b/common/xyzModem.c
@@ -323,8 +323,10 @@ xyzModem_get_hdr (void)
 	}
       else
 	{
-	  /* Data stream timed out */
-	  xyzModem_flush ();	/* Toss any current input */
+	  /*
+	   * Data stream timed out. The line has been idle for
+	   * xyzModem_CHAR_TIMEOUT, so there is no input to flush.
+	   */
 	  ZM_DEBUG (zm_dump (__LINE__));
 	  CYGACC_CALL_IF_DELAY_US ((cyg_int32) 250000);
 	  return xyzModem_timeout;
-- 
2.43.0

