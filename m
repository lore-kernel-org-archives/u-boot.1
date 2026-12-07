Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5C4606A68F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YPINIraS;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=NEW3JInf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 239E560619;
	Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWqPRmwJZeUq; Mon,  7 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3377B606C2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656979;
	b=s9deB5JXhwUpJJF+0gZqZeyWGMVghWvWZ/o0xZgtVoiz0mpho6ESqOCPxOI+wDnzbrbE
	 yshnNRkY1pkeAeDUnTh8RQqsyC/ZB93cnT3mDs3thmSY2qCtyAqO29vfoE45zw0Rln2Mm
	 xLJOmUIUo89SXc/D85RDenpmfPuaml+/W71bJUqkh1hjjGEPBIAY/93xYRz0owfMzrwtN
	 ZyBEEJYANXotrwavo+Nz3s9uQnXFl1pRZMCliGZLyePP/Z/AJqKVBMRJ9ET+YTLoDIAbb
	 ltdI3SA6jyLGqXDSsm6BKcpZESdvFeQKo83LWSffdamOtLVGFvFzl6mWaeK2DV8FjLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656979;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=1T3McjRC1vjf8iFRAqz0Umu+Rkr0r6gJsZDvNVHYjcQ=;
	b=mj6Fzb2QndHI8ncbenUIct454gI4bvc3uxMWKULYjpI2SfYFfAX9P9qRRjhv+gMo/2bA
	 u23gY1gS5vJhXhJaAFLH1WQ9zPjpOLj3XquXKUjvaXMYP6/hpU7BHYfEoIpefuZ23wCVd
	 Polmwhi5kfGyAV2Q0LvUwS4U8J09ejfMnDmJ2I9+YHY2NDCAmf0DWAlLcNOL8QxDs7LEF
	 OToBRCUNnhDB8eRzpr94TRhqgWw2+3WCgxqxKbbkFQ/dg3muWRotNyNmkRef47JyVbuF7
	 0KXQWoX6Hgqen5OSlRldJVxfVBbMZMYgomyrXRFUCJP2XQjItdHhiiw6B2/4TeBu6Cw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796656979;
	bh=1T3McjRC1vjf8iFRAqz0Umu+Rkr0r6gJsZDvNVHYjcQ=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YPINIraSXS062fY03WxwSy0SjaVGTGU1uWr9NUe0oxJIJfbi8JXX1aLeXYMxHFy4w
	 pNG1M+goF4NYYA1SP2vfmi58GJR7exwA7SOr1+LTNI4HXZXgI8/fnaQYsq20JYmklM
	 P36Hotew0l3CDAzsRc0AnUalNDvTF8vYnbxSjJt94+3F7Jko63ooE75UyjDiKxw/+w
	 iJE8081PJP0Ah72ZZwcaU1GkljhAN+oKB4zCSGm8OLQmleb0flZRfCEhZRzK+T1b2k
	 AEeH7mNklOU8JAuhb34arRtgdywx3bY+e7btYZDe+XR0kWhtL0n+ltKP1/JDxIxvcR
	 N4dmejgA8G5jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3377B606C2;
	Mon,  7 Dec 2026 15:22:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 66F9B2A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:22:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 58D9D4008B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YW-y4VuXuiOk for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 15:22:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F10C40085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=b.hahn@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=NEW3JInf
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F10C40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1T3McjRC1vjf8iFRAqz0Umu+Rkr0r6gJsZDvNVHYjcQ=;
 b=NEW3JInfvnVFUyHZ3f6bpMUjh7Svl0tZBNKD8ToJVHZwkloiSuEaejLxkTUUjnhiKAl+54iHsUMFiK0YbcKp8AnZyj3TgfS9oHzP0I2wnAtNfhffNXS4hfNQUsFoj2Dqp6M5ftuG69Pq2xK5zPjzYVE6i+WHOJTRu8cgWP4Kaj9KcLmf1W4B31KjzE32uVPnDSgbprVSws+BQJJRyLSTDdG8gDoGEVYiQhz6Vk8QsCLRjg6/giid0g5rSfcBUixV8JiWBoCKUrzCnRh8jcoEIub3SkZEpe/eWsgLHUf//xIVy4P4APfbkrAG2pq0ecVvZPxe6B12nUFaqSrQymjQmA==
Received: from PR1P264CA0066.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ca::20)
 by DU2P195MB2442.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:46d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:22:48 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:102:2ca:cafe::86) by PR1P264CA0066.outlook.office365.com
 (2603:10a6:102:2ca::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:22:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 7 Dec 2026 15:22:46 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:22:45 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Subject: [PATCH 0/3] board: phytec: Add imx95-phyflex-libra-rdk
Date: Mon, 7 Dec 2026 16:22:34 +0100
Message-ID: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJrbGgVzEu2jLCEKlkBgwJ4
 e4WWL7F/ysoCZPCo1hB6MfK35RhLgXEzqeWkJtssKV1xpYV8rDcb/jhIB7nUSchP3Bq0VXXYBz
 5WNcEuR6F3rwc5+frtM6hpzjtO9i2P/yDAhJ7AAAA
X-Change-ID: 20261207-imx95-libra-upstreaming-673b16eac88e
To: NXP i.MX U-Boot Team <uboot-imx@nxp.com>,
 <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
CC: Tom Rini <trini@konsulko.com>, Stefano Babic <sbabic@nabladev.com>, "Fabio
 Estevam" <festevam@gmail.com>, Johan Jonker <jbx6244@gmail.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Joseph Guo <qijian.guo@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>, Ye Li
 <ye.li@nxp.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, Yannic Moog
 <y.moog@phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656958; l=1940;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=CPnTtH3oFvhsDMuIXlOrBG9fh/7j/sfTmeGiDnjU5uI=;
 b=Zt02WHhVn0ksIUw0ddsvrmtNbHecsmTV4/rRd68LrgHWeCSzBjY34lQhxNVxZhaLvX7VfEvEs
 sOMIS5Ne790AzHgcHhnvMT4y9urYAJ6GlxqDLuvqTpXH9SJLhkthEd8
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|DU2P195MB2442:EE_
X-MS-Office365-Filtering-Correlation-Id: 25e73641-1946-4b79-8ea1-08df5475f26e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|376014|7416014|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|13003099007|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: tbVVqB76uyzJEHfP+rU3D010B/Kx/ud20MzLomxPgNDmUorEltZ2xEHRGilGNVk4Srn+2Wc2z0T/q8GdL0loLX+vyYWOJO7K675vDbI+k9IYA9n1rAnudr1XI/IWYpCUs7B1WR9yHPBqVUlxVuJJ8m1oPYarrQhtSO/x/DaLesRfGkbsC/r2Grhf5rlJZ5nI9zyQtVo7TOJGR+7GbvxaLIV50e4VgR2wH9RkC9D37Kp5EpHWCM9eqHwaT+A5eRaWdwZvvKzMY2uHyIJzHqWxjFfemKv0uKLRJL/proPiwjNh5zOieKNpWlmVbsxC82prADAv/wFevUUwx8RWOben101ENv0p+Y92UA2IOOhMbLSvcT1NR5pANVos+W8G49zKr9ifkFZt1QxLKlzDYMskPWjS9/Zatk6jJWA4YK0qDRYVKknH/YaWt7Y+ZNXeo/K+/E+dpm2exfkiZosrreMJfSuKhsQuBepQCiNvv4bmzGMB6PluCDSvdRff9pciggksBtMx4ABiJbKxecqmPVI6DRp5SklknwQ1STFLHALiKBZrJ+xOaqq3SX0yo+GPCUVaucGJU1PpLRitewG2h7P6hGaD4u11i+PGKzARC5mea/FiT8zC9vCUlUxYf/1Qccbdh5VV3z4bS99Ic37895bPxwQgdjNpcLAE0sZTgYnr6P0=
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(13003099007)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CVHE5IuFc3RHJsfFBQ6OITbtfdXll6Vx6c/lJYep0UZHcoMJRTcQgDV9KCz8f3NA73kOV6Pa336ca3nC1EpFBdIJ7qr1m8Dv1z3tGHbqkgjQnSddpl77v12NdaBcJKdi2o0Y5reJm4zjcBUqXSwrGUHacebX1WRJpyDB7PDBLoK8hbEsvPJiLhpbRazq49PYimCWqz+Bl3DH0DeAVuODmaEA9oV9jzRTeiHYRq0nYTDMYDCdIu47W1n5cl8Fyxx/UOh6lQurHoHjJiiCgYLmGJGkAFFsWjlM6gVahXTTOrYxXJbNtuzlFrB+79jzWrjEMDQmkPikOQSkGuoOkkXQ4w5iT6gAVpQyfxSRjLEGkzYlH9rzQ9Qe4uYJouKZIZkJR4AH1dGYCN9N154V72Anvi5akaMxD7Zw+eBLEEGE2B5RzM7yDeExhhuY/rWOIgmf
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:22:46.4305 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25e73641-1946-4b79-8ea1-08df5475f26e
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2P195MB2442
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

Add i.MX95 phyFLEX Libra RDK board. This is our reference board for the
FPSC SoMs. For this configuration the i.MX95 phyFLEX FPSC Gamma SoM [1]
is used.
For this board it is intended to use OF_UPSTREAM dts. The devicetree got
accepted on the linux kernel mailing list [2], but is yet to be merged into
master branch.

Product page SoM:
[1] https://www.phytec.de/produkte/system-on-modules/phyflex-imx-95x-fpsc/
Linux kernel devicetree patch:
[2] https://lore.kernel.org/linux-arm-kernel/179632832159.1022101.10442691774109153302.b4-ty@b4/

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
Benjamin Hahn (3):
      board: phytec: add imx95 eeprom detection
      board: phytec: add imx95-phyflex-libra-rdk
      board: imx95-phyflex-libra-rdk: Get RAM size over SCMI

 arch/arm/dts/imx95-phyflex-libra-rdk-u-boot.dtsi   |  45 ++++++
 arch/arm/include/asm/mach-imx/sys_proto.h          |   1 +
 arch/arm/mach-imx/imx9/Kconfig                     |   7 +-
 board/phytec/common/Kconfig                        |  10 +-
 board/phytec/common/Makefile                       |   1 +
 board/phytec/common/imx95_som_detection.c          |  51 +++++++
 board/phytec/common/imx95_som_detection.h          |  15 ++
 board/phytec/imx95-phyflex-libra-rdk/Kconfig       |  13 ++
 board/phytec/imx95-phyflex-libra-rdk/Makefile      |   9 ++
 .../imx95-phyflex-libra-rdk.c                      | 131 ++++++++++++++++
 .../imx95-phyflex-libra-rdk.env                    |  20 +++
 board/phytec/imx95-phyflex-libra-rdk/spl.c         |  91 +++++++++++
 configs/imx95-phyflex-libra-rdk_defconfig          | 170 +++++++++++++++++++++
 include/configs/imx95-phyflex-libra-rdk.h          |  44 ++++++
 14 files changed, 606 insertions(+), 2 deletions(-)
---
base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
change-id: 20261207-imx95-libra-upstreaming-673b16eac88e

Best regards,
--  
Benjamin Hahn <B.Hahn@phytec.de>

