Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F82B606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RD+Q7tbQ;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Yi1gX0F3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61A2C41121;
	Thu, 17 Dec 2026 16:39:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j_8-YlKjh250; Thu, 17 Dec 2026 16:39:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B1414111B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797525581;
	b=qPxvyxEEZmPeqxjj2N5todFSSwu/N77yqtcu7hsGegEekS+XadC3jS//ngLxbTuH9GWs
	 tee0xdbt95aOhXR5U7V5vCNYp8PG9h9BX8sukgFHpXRaCJbRCK+t7R81m4PdSMsH7rlXH
	 hJmcCZyqYJg0G66EfLV3qCr/L8Ni1/TYsypCgKHAKoROfbzkqEC4jENcKninQCQJK144J
	 wObOPbfhulz083/Z+OeSPA6mSucSOzrRK6RORDWy/PzGNF5k+1/OFIMPSaJVdAS80dviN
	 OJC8LGMb8nqtltyGrxc7yHm4IzMchUakFI/4bRbivHfaK5a580A8rTssA1jcLRXzLMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797525581;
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
	bh=pS6AL+LAu1ietBdZleGDD2x4H9qf7yleCV4UUpM0v94=;
	b=q0cZj5roMi7amdGOM/VzjynaZvJ8w7o16YYFpmZkCPKr6YyM78bTixio5ghLVjliA3lZ
	 tIW0TsABzvLNznIAdHsvLenxY+nmSqhRkKlL3gHO4dVxju5DneMkXNRY3wL5E0Gb/UbHW
	 A1iq6zX/T9i4Lhq7hf0ildKwJdBRHGkxIoR6aSxLamphXU7PagIEq5YpDcLGOn2GtEC+S
	 5p3DUoYB8Mvo4o2H3JUQkECoiGU1YDZKPMTEBUXwy0blEvNKiCmfzPn6bpzvBcEsOWM3e
	 24JVzrRN2FK5Gzc43znzc8qAkRk4lMMnRfD6sQQD5DfogeDzlXDyrfza/cDU95ArYlg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797525581;
	bh=pS6AL+LAu1ietBdZleGDD2x4H9qf7yleCV4UUpM0v94=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RD+Q7tbQu1Gg96ylv2+SPmaWXYzfM3j5NdOO3fMC2ZkYDA9IRoSxvEY3/aSdCvdcZ
	 XAqcYjVwiQyJvE2rCoX8LADPk9U3nz6FqL4aSuu9YQx9KcVLRqXDEt2bu6T64oY70/
	 UyUmoiKGspOQkctky77p3lGZodCnwdm3Icuz3b922kk4YWOPOiKmVyfvBGjueEpopk
	 +GdhCK3nCTYTbOKFmeQb1xHlRND4VvcKwO9R8+aSZarmvJDp2J25ETukj9nhZw/Koy
	 2PoNizse1/l7GOdpoK0vZJ08rjgN4UpUDY9Dtlwyp0Z0vgCZAcc5y56idm5afLNHP+
	 luuH6IGWwQJVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B1414111B;
	Thu, 17 Dec 2026 16:39:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DEA81F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C468B40CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hnahbhi_LFme for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4BD944020B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=Yi1gX0F3
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4BD944020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pS6AL+LAu1ietBdZleGDD2x4H9qf7yleCV4UUpM0v94=;
 b=Yi1gX0F3NegfhJPD4S2WuRM0GOwlpY/tA06n/nlVNVHg7oAoX5vJUZ+NO3rpXd3IRzf4KvV1Om7T0QG/WEt3Q31Yox3Bag3QSsxvI0S23UJkmqbSQDaciO0OQo+i8KZ27BwO8Z8droUDWzavFlcPDsslhtZyRrN/12vGX8g7yJ/B/l2AM1wmFte85iu2M4rikhn0crCnQoRcH6hFvST1bEbfALObTvvRs3q/sMCgZ/yOsOCxgtgoMuI4MahNiGE2xs1oub3S20eMmwnVBlLE/6M4VIdThEkEWJF3bW945XcjddfWfMF9yhtsVkfCQdupKxTWtGgEG9EmIEJx97XH7Q==
Received: from DU2PR04CA0279.eurprd04.prod.outlook.com (2603:10a6:10:28c::14)
 by AS1PR10MB5556.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:477::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Thu, 17 Dec
 2026 16:39:33 +0000
Received: from DB1PEPF000509EA.eurprd03.prod.outlook.com
 (2603:10a6:10:28c:cafe::70) by DU2PR04CA0279.outlook.office365.com
 (2603:10a6:10:28c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 16:39:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509EA.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 17 Dec 2026 16:39:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:41:08 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 17:39:32 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 17:39:27 +0100
Subject: [PATCH] gpio: stmfx: Fix stmfx_gpio_set_flags()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_pinctrl_stmfx-v1-1-0df1c4d7d486@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAD4QJGsC/yXMTQqDMBBA4avIrBtIAv60VylFYpzYKTUNM1EE8
 e5N6/JbvLeDIBMK3KodGFcS+sQCc6nAP12cUNFYDFbbxljTqiVJZnRznyj6zO9e8hw2ddVoQqe
 7tnYWSpwYA23/8f1xWpbhhT7/bnAcXyZkn296AAAA
X-Change-ID: 20261217-upstream_pinctrl_stmfx-90e1f80875a2
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Cheick TRAORE <cheick.traore-ext@st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EA:EE_|AS1PR10MB5556:EE_
X-MS-Office365-Filtering-Correlation-Id: 03657afa-20bc-46b4-f619-08df5c5c54a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|82310400026|1800799024|18002099003|10067099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|56012099006|11063799006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: UORRMREIRT47GUYnHoyOpxunYnkuG1FvBlycKypunoTWdo2Fn4aNDghxhfpOyTDj6nAFU73beXTKqhHHC07nZzDVD/WvjrAjkNhadCZslYys9n02ZaPAgbP0UlQLSYArfbsyPCXjVoj4uFvJ8vuiyfQf4F1swS7wkSAtqjbJ1zScRe6vGCVF7tr5FrLzlEVtHXwQ8knbxAB/oUgoKNih3uBUqTs6mBxIXPftAiP453cey6UDxBisodeE14BU6e92TMEzoxV+uawKs/Bs0c/vF11EGDMAfvVOwkE71P4Q6Gb2RNCqEqxbBMEkapE3AtRTRH1GsfPA1wy3Dp4RYdPDBCJnLsumhjfoDuRDewvu3abcAHwwWSW09a3lzCbqq7wRhkQHZ+pS4TERbG/wRp9RE09+eLMd88t17s42oakb5z72PL/eT5fz2eTFJXQFO/OxypB9uuHo4ePu57CzISo+moBDETMMXWXjkq0RlVUeYWbsj61+14myFBBPTwTWN8P0VxImEklO3V3gTmPqbDYPhnKqVh5QHJH0UTynu4no+gPeFJQuRNo6Ka2yJR8M3JYiiaLW/sb4JLpBe0LDa4OtMSUsof766ztev3+XgzZ406GQOb9zCnXpknWC63hhmBxU55e0enojrQSZDhaKFQMKCXqgqPFRFowmL/gaxuEPX/sJPrQBhApkuMngWF+wN3zshAtW5yoKhH1K9dtopzqBzA==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YDNOegmnsha4RMGAM4YvfLIZgEsQof4kTRoqtyp12oJQM2PGNeYZdHNB3mFncgJNDwAmc1eqyRFbY4QjeWw6V2dzMkngy6jIhCpVucvO7AohTwtaTQt739zO6o9xTo1U4aGSQaSVj6axfqZJZGPutFpue/nE6p2RMG7j9KcszRNPU9lusIsezv/xhFjSeWqGJVZUZ1XGFC86xZi5NhqhIkCFkNRsHC+6sfyrGpDX14Ho1aHBl5XN8+9gzUO1fj6WWUKTaUGRspu1yLTsnt8ndND5Y/BBpGcRYA7e5dJQrXz3aBCBixhAWoeP7L8uu38lDawMWpSY57uUkluuF7pBTixMH75KJ8cIwCiywPq6UUEEPA2oGt5Y4cbe9ASC8/qn99OXDRs8EIyNMA8bx1r82Hwks1lIczanfnnJ9DKAA39mopJ/HWfzxbgOkWdA3BwX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:39:33.5534 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 03657afa-20bc-46b4-f619-08df5c5c54a4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EA.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5556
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

From: Cheick TRAORE <cheick.traore-ext@st.com>

Set the correct value for open_drain and push_pull modes.

Fixes: 22b3fe4224a9 ("gpio: stmfx: add ops set_dir_flag")
Signed-off-by: Cheick TRAORE <cheick.traore-ext@st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pinctrl/pinctrl-stmfx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-stmfx.c b/drivers/pinctrl/pinctrl-stmfx.c
index 0d5778faef9..0ed0b38276d 100644
--- a/drivers/pinctrl/pinctrl-stmfx.c
+++ b/drivers/pinctrl/pinctrl-stmfx.c
@@ -177,9 +177,9 @@ static int stmfx_gpio_set_flags(struct udevice *dev, unsigned int offset,
 		if (flags & GPIOD_OPEN_SOURCE)
 			return -ENOTSUPP;
 		if (flags & GPIOD_OPEN_DRAIN)
-			ret = stmfx_conf_set_type(dev, offset, 0);
-		else /* PUSH-PULL */
 			ret = stmfx_conf_set_type(dev, offset, 1);
+		else /* PUSH-PULL */
+			ret = stmfx_conf_set_type(dev, offset, 0);
 		if (ret)
 			return ret;
 		ret = stmfx_gpio_direction_output(dev, offset, value);

---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-upstream_pinctrl_stmfx-90e1f80875a2

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

