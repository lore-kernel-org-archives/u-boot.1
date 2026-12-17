Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0375606A6A4
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MdEBU6Rp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=AYFcQ5M+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF3FB40CB4;
	Thu, 17 Dec 2026 14:40:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BveAXTi5OgIN; Thu, 17 Dec 2026 14:40:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BAA2041021
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797518436;
	b=p1vdQXjeT46oDcDIYv3rL9tUgy94oZt25sl8PPOVwku9Lg9sg5tKGIih5syx7mgQJXQx
	 epCIQc6SqXr+QrWvPY3BF+XrtxJfNnG6oaHoRmU08alZPqx1teYt+0quX3Ii72ef/0Pmf
	 Q3xCPQi8HQvvH5lMiQqTiPLjxDzUSt/rEBr+V+G1iGYQBNiKhIvP7GtpM7j0AaAL6XoV9
	 kLuJQYn+03sfBgcnvt5sekveUISFPXo2up0L2c7EOZdocL2/Bxsrnx5Xqrf6EuyZil0lJ
	 m1PdVL9jUFxMWBnxBbqev55zwE3tvRTyvuoNOcBhGK6FFTIirzFWJZBpl952P6/qu2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797518436;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=nn2yM1Y2Abn9OBUbrmcfdgZvvtDehtdo39mbDyvIG+k=;
	b=LHZK7WJuZcVdPHN0DrX6vQ91h9kkDQ9Zz6KIpKAzJc/jBH5iCtQVaDixNX+3cZC5Em9E
	 7lQUNA4J3BXYpyx81pT4KO0aIJdPxtkTDWRSBPsELfsmWzqTYKWxLnl2YlXEer4B9z/zq
	 n54qGXlTAXojZKKEdC7VcU9RmtPL08n0rnb+Uw8ysv2HL3cbKetwxVpVNwQgDfOb6vRWX
	 3VlEyoZ4vj6WFlx+XFa0h5DFaeSB2dcl+8/f/uOS15efIRk+7HgXb8aeISAoA74XG5G6/
	 cUjP2vx3h/agmzzK94Qf6N6oZIlCAESAQG5n+NplJwfsVJIBZbYqRjq8AcKNjkCRB8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797518436;
	bh=nn2yM1Y2Abn9OBUbrmcfdgZvvtDehtdo39mbDyvIG+k=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MdEBU6RpnFmZdgiwPZwvVSEsjuk3fcoN2o02zo5vMWeH5pSKJxr3wVJ2qALM/n++9
	 YsGJ2SNKx5j4pcYXH853dPJDpVzwTh0baS0s66afdITsEso/4PkRIcWJ1IOhZX1Jb6
	 jKKcWsFFGbFKuVOE/1DDbbHsBy2KyPf2Vlic9iWIcQkrPJo5RWfpHQRy+gUhobSj7G
	 ItETEBdoO395vkodx5BT19+/+YiT9kYjD2Syleetzly3qG/zu8nj09sLtMouZT/62m
	 myWS6u4RSzgBi4dE92xlEEcMSlpmT9x9W3esLFmchAy7rDVMj/3ZNZTrrGnVUIXtnn
	 nxjlUHUlmYzYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BAA2041021;
	Thu, 17 Dec 2026 14:40:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A85BAD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8DDA340C83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CRo-5zSBXaHb for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 14:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 257D7402DA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=AYFcQ5M+
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 257D7402DA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nn2yM1Y2Abn9OBUbrmcfdgZvvtDehtdo39mbDyvIG+k=;
 b=AYFcQ5M+2wW0MF6ZrJjlEkDfHLNU67U2PLrY7ANJ9Qq5VK0XFvJJYdP8cmJ4kuD1KrD8xR8sSk45iZO8/DYN+vV97fTQf1pnmKukbN4gh1OtPdTxwt8CCogiX5ZbvLCMBmQr7/x/BKnUn28iBfkVtX8789AyVGwrFF6LBz9ZtL8mEjrXry+AmjA77+ZP+zDmcGWAP3+QhoQkFOGO2orqdgwBB8kUyLmhvcWfBoVIy4fGIpae3ofKMykYhpyvJE+Qp4nTgpcyyZ1D/+d6o1vOoa1PXTIL9IhPJ2zXH+VbIBCQ/ZlSvJi1MvTuJZj+jIRU/jF4CRmTld7GwZLXR/iCKA==
Received: from DU2PR04CA0004.eurprd04.prod.outlook.com (2603:10a6:10:3b::9) by
 AS4PR10MB6229.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:58c::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:40:28 +0000
Received: from DB1PEPF000509EB.eurprd03.prod.outlook.com
 (2603:10a6:10:3b:cafe::66) by DU2PR04CA0004.outlook.office365.com
 (2603:10a6:10:3b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:40:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB1PEPF000509EB.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 14:40:26 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:41:23 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:39:59 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Subject: [PATCH v2 0/3] pwm: Move duty_ns against period_ns test to uclass
Date: Thu, 17 Dec 2026 15:39:51 +0100
Message-ID: <20261217-upstream_pwm_fix-v2-0-aae71f38a9cf@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADf0I2sC/32NwQ6CMBBEf4Xs2RK2KSCe/A9DSKmL1ARKugU1h
 H+34N3jm8y8WYHJW2K4JCt4WixbN0aQpwRMr8cHCXuPDDKTBUosxTxx8KSHZnoNTWffQreVrjT
 mUmEBcTZ5ivGhvNU/5rl9kgm7Z2/0loPzn+Nzwb33R7+gQKFIocKsPKu8vXaOOeWQGjdAvW3bF
 6cMsYrEAAAA
X-Change-ID: 20261217-upstream_pwm_fix-ab9a9a152416
To: <u-boot@lists.u-boot-project.org>,
 <uboot-stm32@st-md-mailman.stormreply.com>, GSS_MTK_Uboot_upstream
 <GSS_MTK_Uboot_upstream@mediatek.com>
CC: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Thomas Perrot <thomas.perrot@bootlin.com>,
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Igor Belwon
 <igor.belwon@mentallysanemainliners.org>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EB:EE_|AS4PR10MB6229:EE_
X-MS-Office365-Filtering-Correlation-Id: 3e8a3678-5676-44ed-76b3-08df5c4bb0d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|82310400026|376014|7416014|1800799024|11063799006|56012099006|261009223027099003|261009221727099003|261009223327099003|261009220027099003|261009221227099003|13003099007|18002099003|261022075727099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: nN5Lq08Jo3CxZDwkrPl2ey5E9e5sjWUGMXnawegtQBpAOiyYoHwDsRgVA9e5PbZj9jOnCKIPtxU9aQuXnGT3rjxWKC+M/AQ7EWrCRB3ptrMk2u5YRzG5paFfmhOuCgCcZXWz2pHYAEU+Zr4ZBsHH+I6NREaRFesZSzvaTfn27QflVz/12csd8B5ljG3hVxOy2XaJWV/vbLT8Fg0hhGesV8n/LAS8x4x1I5BCkRJAyVt+f2Pxx+TJEQw0i97pC0d5LLonhKmJt/kvyLBcvVPpAQb7wlDKkveE22C1CAVHm0Pi88B+FFdtQzTmdpOeL6I5iX27oxEldcrikWnvmJ19pR+v1mZCk4KbuocNvN7pBjddvyouFm874FRrG5GkA4Oxr8SZUbeYy7lBNZJ4Zd8vmZO9R+qPyyc+Kgfdvv/ODkM8R7ljldcxexQvB7rdOjHBcJUnqUVW+1ydKwg9TQadc5qJw64xWBbiPMpBZvoWoO/nFnW70jg0ayCAOmnIPJqLiIJ1Euh630HxZCutK7dCG9K6KyxjstqX28JBYBddzojtkvHhb6isD/rjXue7iJ6SjRVpYidpcKDIURV3cp69KzPRcASbArUw4zugd0herX5bbJDgwP6KHVgxl7YFVRjP5C2HJ8+nZeSmbm/9dn3ljFW7h+ot/xCDHk0yZxJB46g=
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(82310400026)(376014)(7416014)(1800799024)(11063799006)(56012099006)(261009223027099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009221227099003)(13003099007)(18002099003)(261022075727099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hRODQFrn7i+tAb1PBMSWZKI36R+gTSSXNwF3Ee4SFAu9HImNQYuWD86gnjazHjDXDzRnyrYC617K5o9KU4Csjy7ObKnXb4W13nR5XEFdb61wt0aSwAhmz0hf7vIbJQhjuZAJidS5MNxJSPRoMfJmQtEoORhklA0GtZg2Suffu9k2b63W5izh6Nst91HOYKWhfOfUWw7PDirPusA1obzFnhLuJhuByKhLIpBr2bmJi95MdnfbyV9rrbkf4eaFNO+JOxGiuQ2e4pZ3fUalj6bpxdRT0uVwW1BlET8p1inlmYFySETAzLET5MeoaoH0o+/BJcvgBNqbvxJTIXdxpqQhK9jqxI9iJWwfHepGjI2Pl7dJA4c4+N2qmSHMtuy/yLRvFNayoi9JgQ959+iLiU1iCaDbXjWmwuTnMfgEHLCSsCOlp0sWD2ZjePQASndeMYUo
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:40:26.7439 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3e8a3678-5676-44ed-76b3-08df5c4bb0d0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB6229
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Move test which ensure that duty_ns is lower or equal to period_ns
  in PWM uclass.
- Remove this test from pwm-stm32.c and pwm-mtk-disp.c drivers.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
Changes in v2:
- Remove period_ns against period_ns test from pwm-stm32.c and
  pwm-mtk-disp.c drivers.
- Link to v1: https://patch.msgid.link/20261217-upstream_pwm_fix-v1-1-4e414107845b@foss.st.com

To: u-boot@lists.u-boot-project.org
To: uboot-stm32@st-md-mailman.stormreply.com
To: GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Cheick Traore <cheick.traore@foss.st.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Thomas Perrot <thomas.perrot@bootlin.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>
Cc: Weijie Gao <weijie.gao@mediatek.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>
Cc: Igor Belwon <igor.belwon@mentallysanemainliners.org>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Julien Stephan <jstephan@baylibre.com>

---
Cheick Traore (1):
      pwm: uclass: Check if duty_ns is lower or equal to period_ns

Patrice Chotard (2):
      pwm: stm32: Remove duty_ns against period_ns test
      pwm: mtk-disp: Remove duty_ns against period_ns test

 drivers/pwm/pwm-mtk-disp.c | 3 ---
 drivers/pwm/pwm-stm32.c    | 3 ---
 drivers/pwm/pwm-uclass.c   | 3 +++
 3 files changed, 3 insertions(+), 6 deletions(-)
---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-upstream_pwm_fix-ab9a9a152416

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

