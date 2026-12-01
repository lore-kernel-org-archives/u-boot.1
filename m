Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64B1606A32A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tWhr1sOz;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ON3eWkcv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EAD3081104;
	Tue,  1 Dec 2026 14:50:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C35ohGqi8kxP; Tue,  1 Dec 2026 14:50:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2536D81101
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136603;
	b=rV+0sE0C3BW6qoAIQo9ygNBax/uDjSD8SR6DcZkg328hRYM8/nJSUoGOiDtm80cjT9kr
	 7+EYdfS840OvThtzyHhj4gUMeJt7kE2784xWesP7RszSIrPEex94zwGzqHv/ltLHPOkAv
	 iqMY+9Clco+3Z6lSnfv+k4JexS3G9qU1ANDg2T052Btn++TjrY7ILAtHJ2vPAAh4Giv7l
	 x3565iTM26u0n6QONSMSZ4XYKLpFFDbquSiIKj0AViXy9TWApJAUdzaya8OV4T6U8+zt5
	 TdLQX0gY1GG8gju5i/wNwMzOSAXi2sDOX7J8b7cO1GzVCIGzk8xFay78JYVSZASId8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136603;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=twp8S2bnz2xA1+cRPC9K2mjhAOy9WXjqyCStzpcKhc0=;
	b=eWmxO+IqATnZrfZxG9TGfdFDoDOWkrzYYeyTLfXWOqJyHOmJ5E/8ROmyOHOtIULdty/C
	 FX+jNLE0GCugMD2WgHVPJpW8Pn/3FR7n+UZ3XygLbOaK9BC33GY/kvQ1SoWuOX1mvnir3
	 +t2VesDYNUdaiebuaOIMUX/NOme895VrJZktQzYpBUSIPIPB3tkCXo57xZOhEC5AiqNkn
	 7mtSWYw+1ZAd5WiyeK64FN34PS0fYMmztzr97OIFQcQm3U84ol8AO1J+k1lDDX9hVQOGk
	 NP/QB+EHSYuLm3RiqugjT6le10IsqF+D2iSWahGepc3Kt2/RPWxsaNTjld2cSqvC8IQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796136603;
	bh=twp8S2bnz2xA1+cRPC9K2mjhAOy9WXjqyCStzpcKhc0=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tWhr1sOzwttlGWfsvx/VtQw28kGHdA+HNM9a8dSoxViEKLDOYT0gzNqOTKLP+HSaj
	 Qb9YWOHYPIofa2+aIC9Di7VPscdZhATS9Wdfwd2e7J6hXt/Dq+0B6rujZ78DOWiY3V
	 y4zzh0rWV3OELFBonyj1rQuy5DmGUCG9R2tgO4poiQCTtvBcNvQTcDtLw/mLQGUlHH
	 aNyeXtCkt0P6dIvi12EiiCPA43yHn/06bI7EmV4QEWwYymuNUo7t7SomtV6zFZp0S/
	 o2yuG2hK/KSkhad7ROuJ+hTwwQIvE78jf2aisPd1qyPy+qwiBlqHcJGmenGsjItEzz
	 tKqwt0w1rFEbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2536D81101;
	Tue,  1 Dec 2026 14:50:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 01B71325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:50:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E7C1D40611
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VvFUMqpR7sgt for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 82C8D405BF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=ON3eWkcv
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82C8D405BF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=twp8S2bnz2xA1+cRPC9K2mjhAOy9WXjqyCStzpcKhc0=;
 b=ON3eWkcv7UkZHkLUkBNHHWx4MFuNtRbLgKi8pKYAtwxCWE6dHB+XKtA2/tGjC/MmdL20XFB8cOcJqZ2mXIOa+e2i0Ib351FWypc0Tz3qWcJy4ilyZ1SfCOAHj46cirIVQxFXbPRzQKCvOQ4CyzEOoFdSfljzg7r65tCRc2i0ljaoRtHV7IIR9rqV2tYJwAf3N2jvcUwetFoWfk8gzUdCB4pcqbfeZTN0UnxYRaR3PkkBK/wHDxN221gEdEnzkQQAqsFHamkNPs4dG6nOfyGFxozspspF9QSNCqAKDTYiW6kBrc+49t168HeVWDhTc322xPtXwg++vRwuFEgWW4DZcg==
Received: from DU7P195CA0018.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:54d::18)
 by DB9PR10MB5188.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:33f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:49:51 +0000
Received: from DB1PEPF00050A00.eurprd03.prod.outlook.com
 (2603:10a6:10:54d:cafe::3a) by DU7P195CA0018.outlook.office365.com
 (2603:10a6:10:54d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 14:49:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF00050A00.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 14:49:51 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:51:08 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:49:49 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 15:49:47 +0100
Subject: [PATCH 3/3] clk: stm32mp21: Remove FLEXGEN_28 which is reserved
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_clock_update-v1-3-a81cd2bfbb77@foss.st.com>
References: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
In-Reply-To: <20261201-upstream_clock_update-v1-0-a81cd2bfbb77@foss.st.com>
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Lukasz Majewski <lukma@nabladev.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Tom Rini <trini@konsulko.com>, "Gatien
 Chevallier" <gatien.chevallier@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF00050A00:EE_|DB9PR10MB5188:EE_
X-MS-Office365-Filtering-Correlation-Id: fff62fd3-7d81-4043-afa7-08df4fba5aa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021123027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: gj33IeU9auUz8t1RKRSq0y9wx8alq897wFlkesqVMRx8/2Wh+TDM1x4J0/g/iAXPMZ/7/U35DfdqKVKaDxriWRGobuH2t7na2YPDbQFSDIaMnuGZUxMMjsPlDUgPDqA8GlA2XPvR/saz+dtnfY5w+JlmJsoj1zOSxzfMP4uDNbYm6H1STJDuUR+Hk5Q4sNxeHHZ/qxNjGXvgnwifWQatNauAtl0IKSs7Y9bWu+DNLLhQ0by5oU2i3McyW84qsZfTYTLUNgNUR9S28QQLkuG3AhLUamCR41PAPOqBB8g/30Z/U/WtnATBbYVr581vK/Z8ZUsmU/KOp58vYPlr7Egi0G7D9WXUg5e+RANSqynAVJdFZJWHrkysGbZR/WA83n4Xzw2IERtLQdpIznm8fBYADji29KZX7XgJtdz0qXMpw4P2hOXNfrM1AapVWqYqOoreZ/NJUUF/8OVVxvmNY3FBadqALP7yVimBwo7xmsjVE/qySr2ra0s8A9m1GMHTStwQLpKprTu8xEyoOaKSnG7vaVct/hJ441MtWugHfUXLgmj72CzWAQX+Mr64TNOW4rfqoPLsd+H4Ry1x71ScFjwUsX8v9OHQmne3j0cBujtQZd/a0pXiWyQVtrlciXFT1YnMOGo6ytGra1+cuVZSMCZl2/0IuZJ2FolDMc58enKOVZ8rk1xGywHlU38cDMYqTCOMM5QJu5mLZVOb/xmh9snmRg==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IKTF80vHOetzilDH81D/eB0TSarA1jomAPWpjL3FVlP7Y17nW9aHw6zMB5jDpYlzyorUmcSVQVJ2YizjiDr2qwOX63+AK4HteRGJhaxPaTKJJYJZuNORrpxdQs2bgitEjH2ikkAddPVOd/BDarXOoofd3IXpixG/55D36qL7WrILG0hDXK5RRkeWrCzhOjvXrb7ZF/erfW8sdBOTumVupeXg6DFLBslgfMLIRDPfxBSRJe7SQ/cQitiEvxWvrd05Y4301LuQvw72fQVNo49yDAqPOLd6Woey++3XK7qPUU9uiGIYcJWQIlXUg806EmOd8BE0LDJw+OxL77EX1ApclrEmOUo1jx4lGfB7WXjNbdIQMjfFUqL8umsJh3RvZpeEKCM3QbHKhgl5sIJSQuWrpewUhx0/yH+/OqW+adHNP+die4r3JOnlNu1Kjzh+8pfm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:49:51.2053 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fff62fd3-7d81-4043-afa7-08df4fba5aa4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF00050A00.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5188
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

enum clock list is not aligned with clocks declared in rcc node
in stm32mp211.dtsi.
Remove FLEXGEN_28 which is reserved.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/clk/stm32/clk-stm32mp21.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/clk/stm32/clk-stm32mp21.c b/drivers/clk/stm32/clk-stm32mp21.c
index ad990b6ad93..c3a9ca5a4c2 100644
--- a/drivers/clk/stm32/clk-stm32mp21.c
+++ b/drivers/clk/stm32/clk-stm32mp21.c
@@ -76,7 +76,6 @@ enum {
 	IDX_FLEXGEN_25,
 	IDX_FLEXGEN_26,
 	IDX_FLEXGEN_27,
-	IDX_FLEXGEN_28,
 	IDX_FLEXGEN_29,
 	IDX_FLEXGEN_30,
 	IDX_FLEXGEN_31,

-- 
2.43.0

