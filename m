Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38291606A33D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AXcaf8Dt;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=L4UtZoWt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09EAE81EB4;
	Thu, 17 Dec 2026 16:57:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W4RiOCqx7Nvf; Thu, 17 Dec 2026 16:57:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C2CB81E9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797526630;
	b=EHykifs2rnIrSkIYcH+L2d645ahaBmGjo/bCTBJNZLF7NaV0K68HyhFV2WzF1uMeuNdS
	 gYiOwul0K0RDscr03NDXeGudoyUISOLh1uUZY8R1DFSlQheNixIRq3YzNCd697V9mjbu+
	 gdhG1uykbHlzqMmxgcqKnFBhN0ofaDt7OdFPc4niofGT9sgY9ZRk4rob5T+A9kuJ12ZM9
	 UniXCDMT6d6b6RKVW0AYrHS7EfUFciLrowuNqLKGZCApZXVSXGzDc8GishxeI+Gy0IwW/
	 bxWf9OzQRiMVOte14kdpEzshfPbH+mxNMpUNV6E/DiiDYcCwxG1zFy62JhHSN8PYzdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797526630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=gS4Wc9LlWn5K4FIbB8m6pfGrXslCm0IZpKPDq9PiTtE=;
	b=GBRv3ioV0mSizuxne93cCh6lLABFNO5+DKNLeRDv3Dd7r8vYDXQ5DdGNKwtv/VA21Fbf
	 Bbk7KPCcRVbLwlT8+ir8LDDdX9OLb2CVPTgspZ4Jj+ka1Sr7BiOqyuNMPEsraXTN1v1d3
	 SK1EWDS8XzFD19JAi9++m0oyS6KRYnQdFyXFOxaHV8iz9fkUtS+kTpDuep9eXcQhRhX6R
	 M8lwxtDngnTVrY4olF35irwrqdLSjk7b+3HJgahEFxebUcpWSyOerXkAyMJoQnoEOX63Z
	 i7SMlm7hbFLv9OPqaMTRBrCZrIDJM8Ht/sOc1sIkGXB7yV7yBukoQuRQFqqjyatEOoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797526630;
	bh=gS4Wc9LlWn5K4FIbB8m6pfGrXslCm0IZpKPDq9PiTtE=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AXcaf8DtRJVBSQ/0G/uf3iX0qgK2TYQcTEv7fE++GgS0Icu8kRvlvcos8+Zd7c27r
	 bTOT1yTwMQkmApW+a6qeXOd3rmoD3GcqWJpktOrRPcZdbJNKfny6f/LMakQp2VuG73
	 NlW2qpvsfHsP0W7GmkzrajEhIeUJGEvJ82NzX2+iMJBgGfPbSb/YN0L+Yup1fci+1i
	 9X9tuXbFkvHWcDPRfSmOH6I24qt8ck3/0nRDZRng9YI4dbfoIc97u5MtLnoUtRlEwO
	 bs9h8Efo7dMMmZdmi6Rqw0lRNNZ8IymGPejtBBDSOhbLcUh4If6Prsi0enTZHwCRvQ
	 CIerb2+7NeoUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C2CB81E9A;
	Thu, 17 Dec 2026 16:57:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D1C6AD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:57:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3C0B60F2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:57:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MlGa3HKrpaft for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:57:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58950606F5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=L4UtZoWt
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 58950606F5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gS4Wc9LlWn5K4FIbB8m6pfGrXslCm0IZpKPDq9PiTtE=;
 b=L4UtZoWtoLT4P/TAp6x9inEKyvymx9Wib7hFmXOv2kTMNwicwN5SJS1KjijkPaXcDrYjOL/tTpDUdSWFSJ7iVp7I6cBvOJJXs0TLVyfTk55aKjD17E7Z/m7gTBJFXvrcPYJq+2U/LIQ1vJelPJa+CiGjL99cneeXDnPVu/zBE080G9jr7tDBxvzwVcC783DiUNCQ/Jy91LM9pbOdKQhb0s/3OZQuT+6eFPJbCQMmwUEBBlPp7nczr1HvQ/T9vk8T10uccFsCthGx9DpPkysn4kC6O/xXo4Mb0btBT0t0emt2+71gV8dFKMWdt+4y1S5JbR/JeJQTh0pCUJD/16w4+Q==
Received: from GVX0EPF0009E4BC.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::66f) by PA1PR10MB8795.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:453::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Thu, 17 Dec
 2026 16:56:59 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com (2603:10a6:1d8::16b)
 by GVX0EPF0009E4BC.outlook.office365.com (2603:10a6:158:401::66f)
 with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Thu, 17 Dec 2026 16:56:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 16:56:55 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:58:18 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:56:54 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 17:56:48 +0100
Subject: [PATCH] dm: button: bind button only if node is enabled
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_fix_button-gpio-v1-1-fb7a99d5547b@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAE8UJGsC/yXMWwqDMBCF4a3IPDfgxKa3rYiI0amdQpOQSUpB3
 HujPn5wzr+AUGQSeFQLRPqysHcFeKpgfA1uJsVTMehaX1DjVeUgKdLw6Z/8621OyTs1B/aqwTu
 Zmz0bgzWUe4hUJnu67Q5Ltm8a09aDdf0DP8J4MXwAAAA=
X-Change-ID: 20261217-upstream_fix_button-gpio-319e58b45510
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Theo GOUREAU <theo.goureau-ext@st.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D3:EE_|PA1PR10MB8795:EE_
X-MS-Office365-Filtering-Correlation-Id: 64ca8b8e-7fbf-40d4-ca09-08df5c5ec16d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|23010399003|376014|56012099006|11063799006|18002099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: VvcOgLVAL3LN00ipEozWY0RmDDgkL6Ll70vp4OtKez49PbKecC8OyT6YXyRxVp+bmMu/y9/b+HtYRO63WxY7xVSM3xFVz8/7AKffF0ovNSGEFldnJMLH/RrUvm7drJmfTddR6feb8SWOc9LCDjZP75J4C0rLHhZIJ2AatSTJx3DobZ2AB89t4dVlS3/UUNA5JZMH05hpvR9T6dEUlyb7TBh0kWAYYoV0GwVUQGq44qy/Q+wiQxT/0S10CSf6iiD9Hon/5VH5mxfdMq9chNc8m/hqYogpQ6lE7kifTGfgDL7HE9VIiIS6/ndHwRdte6j3TrGCdhCLIQAqOiXx7IKw1QuJBUQIHq5fp4qEsZrYMt6rov+0W5bjnxGT6eFyOU2iNDo2n0c2Y4QSonQRCnRnXWdn4AiHNv2kvwJhlah/YtfB8g9xh99Sa9SO9UcbzQWRODieeeZ9RV7sqv13K1Cq3Xx3hWQ+xR/egEPfdglunrcCabBifoUVEScDEO5vVg758Nu7du+fEOe04SzLHwikJWoJJvh78iYx3he80kTmtzcftDArWz6YuKd03LpQVovqAN5nWJrFY5fRDSW0X5iovdSemd3e6XD9pT5AxfSQX4e78Q57NJYHn6QKngevrAJLHn6yBExHGfAvoh2HLVEQp6HgDh3QpMVu3lR4OQLrKeRFB6ZklEOQLciNlpAHs8F9aSuUeXP5/0YrKUUioAnm+w==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IPygWtvdxGj+XbpFQFG0vGGQwg5RAUa3lWxBlon8Ws1E9QqDgWyqx2haMz4YmHYNDcBiuyzFsmcToRkITElf8JB81AIpNWdSvFnREbvOrmsyttuBTJHmD0tzJMFC2suKbt96K29W8DpZoayFX2o00ZRpMOPFHGTCb62+6mTgMLxUTHV9z60a9MYgz3fzuov8Y85JH3JFAMR+Cq6igbyESGyKUExNqTYucdqPF0+JOTL95yAKEQzzjevbiF+8PTXyoTwEJHFdb98cCqKd8l8Yh+ze1sMmyXdm+wAGZtKUJ8qshmriAYXbLjiI/smprvUaTb78eVXMUj9COjrnp2SyPBuMVtIsxlTPldo/VOugyB2jKOIUIb8tlgZuYh4diuFEjG+EjrNgT8TFzk4Xas6p3GThkbVsWAVAtEWZvfBM5Ws01kPHEMNORwiZdAmAvcqh
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:56:55.0661 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64ca8b8e-7fbf-40d4-ca09-08df5c5ec16d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB8795
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Theo GOUREAU <theo.goureau-ext@st.com>

Check the 'status' property of GPIO buttons in the device tree. If the
status is present and not 'okay', the GPIO button will not be bound.

Signed-off-by: Theo GOUREAU <theo.goureau-ext@st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/button/button-gpio.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/button/button-gpio.c b/drivers/button/button-gpio.c
index 31b85c8150e..3eccf4ddf78 100644
--- a/drivers/button/button-gpio.c
+++ b/drivers/button/button-gpio.c
@@ -90,6 +90,9 @@ static int button_gpio_bind(struct udevice *parent)
 		struct button_uc_plat *uc_plat;
 		const char *label;
 
+		if (!ofnode_is_enabled(node))
+			continue;
+
 		label = ofnode_read_string(node, "label");
 		if (!label) {
 			debug("%s: node %s has no label\n", __func__,

---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-upstream_fix_button-gpio-319e58b45510

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

