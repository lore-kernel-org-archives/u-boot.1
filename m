Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58ADA606A68C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 15:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mh7eXqYA;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=o5VEfLDh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B41B980795;
	Mon,  7 Dec 2026 15:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MgJt2BXfCcpH; Mon,  7 Dec 2026 15:23:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 266EE80796
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796656982;
	b=LEBHS4w9vAAtzmZOo78VyB1yAzyY7UqrEDD7DMX/jSgA3TIgPUOyddep1ik9SXxAS6Wz
	 fibWLimXIrstv/SZTiq1tVB5nrgJd+vG6BTX74FCJ5PVOjZNLmGhfOl1ErVotWMNx9vHc
	 sc5RKD97DmsYan6NaWgsZS4EjF5rUFDFkEUr9gBdCo6dbbmp2PHOYRYRMBVgsYSOGqBlE
	 zyXB6UzE5HBDhMA7ro4hfeFDKomlYqwhqYBn4U6VApB55pQErm96jx06Q9UMDorsuM2Z/
	 0a4MFdAs73CKKeNeQMK0zUl5k+cf2d/bcQELZg8hh8e7bHIpIKWDLaviGwBPpt3h7xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=pvRdvFoKDtXV0lCQzfVlWJViewhXK6yZplVB9mI2rko=;
	b=a9DDN2J7+mM+/hK/JC2s3GlSQSf1QniKSG1SsPZ/yXlYYbOQ4K/DKBffJR40Pu14QhY+
	 MpTWbpt+Rdv01AgM3/pOwHumfcKBfGCwWWpj9iTki6UyQ++7Sd201EimI2074oSfbf0Jy
	 vCk9dV8BlZsP0zLVdsb2t4draPWK2u4MEVWvh8eRpTgR2uWwvvFUlbPyugfECO+Qe55nx
	 WiAJ3ypc0EazlqihHQ5ryvkqXSzMMozf+onlcbIoMp1Az7x1d6p3xE62P1dC5yz+r/Wr4
	 gF83PNqnLd9wXN6E2t5UBYoV41nGvK/8z+W9TIpM/hePbNC7tzRLjwyO/HUvZGIVsng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796656982;
	bh=pvRdvFoKDtXV0lCQzfVlWJViewhXK6yZplVB9mI2rko=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mh7eXqYAK7up9TdtmbREqoWqROn3i4ewJXyNI2c3sVttl+fzoU0PjZAgQPztdFpR0
	 1orPeWJGYKrojqIa1mf7/UPJAi6TfSlP/E7DP4H9yFecQysLWNEBjeCYmAy6ICq/n4
	 OcX39yxrNtZwoV3+pXYehOaK7efVCnZVILUIXTZLIS6UnD4SeXKc0vfu4iPOLIgYI/
	 EY/HDXx+d5W3LUkYe6Bn1duTVFCDZGPo6ucUAjVITQansi0c0lbAn+CaAyhxGjdxkd
	 Hvw8AcEdBhH9pthkubNa/3v/cgjGDnAfasJoosv79Um/aI47DeHWK/Ds2TWQjUODpK
	 lVnrOToUaXehg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 266EE80796;
	Mon,  7 Dec 2026 15:23:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 788CC372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A6404008B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rhnxSud0SGds for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 94D9440085
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=b.hahn@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=o5VEfLDh
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 94D9440085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 15:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pvRdvFoKDtXV0lCQzfVlWJViewhXK6yZplVB9mI2rko=;
 b=o5VEfLDhBD4eY6V703t0iEY2hVDTHivj4vbHTLWjduiMCU+0kvS2lg4bHYyHpwpb06OcUSOglhqSzS7UIK0ns3MeAgI+S99bkQUXqI1RVAW4gLd4/nUZhlT3/iAuklml19Uga2cYwR2XfWDqDK8jSROWOiEnpkXbusyxsoH73dvFt/NxCjbkHQumQeJraLtGD46RGGqnvOhOaTX/r3WM3RzPn57K/Z0ZecXpuGzXXbNvFhwF5hA1cJE8O1h/hy97InkZtNKjju/WJMFUysay0l1DPwZ63paYAFCv10siXJUFtSQlNPH5JwbyhU+C+FBYKiDsCknUtkt8PfgCErMRbw==
Received: from PR1P264CA0057.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:2ca::7)
 by DU0P195MB2172.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:479::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:22:50 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:102:2ca:cafe::43) by PR1P264CA0057.outlook.office365.com
 (2603:10a6:102:2ca::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:22:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 7 Dec 2026 15:22:49 +0000
Received: from llp-hahn.hahn.test (172.25.39.126) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:22:46 +0100
From: Benjamin Hahn <B.Hahn@phytec.de>
Date: Mon, 7 Dec 2026 16:22:36 +0100
Subject: [PATCH 2/3] board: phytec: add imx95-phyflex-libra-rdk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-imx95-libra-upstreaming-v1-2-ae0b61c9e75b@phytec.de>
References: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
In-Reply-To: <20261207-imx95-libra-upstreaming-v1-0-ae0b61c9e75b@phytec.de>
To: NXP i.MX U-Boot Team <uboot-imx@nxp.com>,
 <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
CC: Tom Rini <trini@konsulko.com>, Stefano Babic <sbabic@nabladev.com>, "Fabio
 Estevam" <festevam@gmail.com>, Johan Jonker <jbx6244@gmail.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Joseph Guo <qijian.guo@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Alice Guo <alice.guo@nxp.com>, Ye Li
 <ye.li@nxp.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, Yannic Moog
 <y.moog@phytec.de>, Benjamin Hahn <B.Hahn@phytec.de>
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656958; l=15566;
 i=B.Hahn@phytec.de; s=20240126; h=from:subject:message-id;
 bh=HH8EMNOlOilIXBFK/vmv0e6lDoJlBNAY07Xr7evshOU=;
 b=G4ql1sTCqUPvnRqj/Zcn44X0fLOWtuBTiKuaXmTCM11/LM6nSEOLEQXElmyrNxKXHWwUI+tq5
 KefLeBxVcm6DBuXGm113yQ1ayNwk3H7PDfWIE1RHEqxuzAYHsGx2eV3
X-Developer-Key: i=B.Hahn@phytec.de; a=ed25519;
 pk=r04clMulHz6S6js6elPBA+U+zVdDAqJyEyoNd8I3pSw=
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|DU0P195MB2172:EE_
X-MS-Office365-Filtering-Correlation-Id: e19ca7dd-11e3-4987-399e-08df5475f469
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|11063799006|5023799004|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022115727099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: miUWvnHgNNtmpTiCw0xikSkA19HgPGb6H+s/pZYJp7LvkZ4cewq5c/vbtxHpfrUoSQcOqdDlWILbG8OkFR5LKiMxYsflmeGWMFb+uJP7mflM5tfl3X3cahicHovMbbBdfPnRv4VuaDzGHTWA5MCHYShSL5F6bC4P8moZizbnZYiwzx2pbEW0RUbAONFYlEekJVHa5xXK0gZOmD0MoDvS5P5Ptm5Nzz6WwEe3Anj8YjPV3wxXo6zXYNW3PJHBTtEQXOzPEVR4dC9VeTba/f+Kid4xTMfWtQriEFMkzEbHNRHxaWchA1f3jmv5bAhXowvPN6azFdgvugXmeCpwuDwM6WaxfibscHs6q/o5YoREQ69JpxiHr01WSSxV6k9Py2tFSeIPq7knChM6p+M9L+ihyNTCEc2ZlR1VEzat3FdslFBVEmIf3COx7Vwi/+kMNmsdOk/1B2M0QgKx8tCMZ0HE+/+hi+iK79seIdZBTROGbg1nYm9r6f1c0qOG4MRurbOwb/4g3SGci6syTYdPoKJbey9AppwlE5GdO2b+12ociNodCZisPanAXuap/RVsDOcEx5yGMdSbUpaJj92inBC/iiV1Anz6Eu0K7rNhNvjrATTvAjCc/8E8Usi0VgNQ70hmg98zCy74hw5BhjTSkLxzMQ==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(11063799006)(5023799004)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JxX/IuP8X8nY/91kf/WMUKxF4v2d0Vh/A6f/r/PhwMTxl69HM5pJhZzwzZKouqKiowHCPwwwfYu1ozb9vwYigcZOLIuEn2c+phLCZ6tnkljdxt+F7mRC8CdO9m6O/+Z/THWb62cbwfZVMqOxbX5vm46+WhCsL2IOX4gqj7cryLNRuxswPbi2RjuYYjIEVjl3/pFcyiIQ+1s3XXw1cxx9Mx6xRgocELM7wQXc2d7GQYXXfZzdYAXKTyF0fPCQ+f7PYWrPe5wUJR/DfNUqhaw505aSiyiO9Kr84nz/lcArBC1b0ILxZv8D9xzHujEj5P+igf+J8H7AdO3B/1RvZsE7lAX/oIaulWKEMBkQxHMRMj+Hg9mptW0HBagT0o1gcj4CGccQD5t3c8D5Lu48XvwvTSIz4YrmkDxoSciMaCV9Y/P03bOpQfKSYb3KxB7JuQW7
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:22:49.7517 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e19ca7dd-11e3-4987-399e-08df5475f469
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P195MB2172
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

Supported Interfaces:
- Debug UART
- EEPROM
- eMMC
- Ethernet 1+2
- SD-Card
- USB-A

Product page SoM:
[1] https://www.phytec.de/produkte/system-on-modules/phyflex-imx-95x-fpsc/

Signed-off-by: Benjamin Hahn <B.Hahn@phytec.de>
---
 arch/arm/dts/imx95-phyflex-libra-rdk-u-boot.dtsi   |  45 ++++++
 arch/arm/mach-imx/imx9/Kconfig                     |   7 +-
 board/phytec/imx95-phyflex-libra-rdk/Kconfig       |  13 ++
 board/phytec/imx95-phyflex-libra-rdk/Makefile      |   9 ++
 .../imx95-phyflex-libra-rdk.c                      |  97 ++++++++++++
 .../imx95-phyflex-libra-rdk.env                    |  20 +++
 board/phytec/imx95-phyflex-libra-rdk/spl.c         |  91 +++++++++++
 configs/imx95-phyflex-libra-rdk_defconfig          | 170 +++++++++++++++++++++
 include/configs/imx95-phyflex-libra-rdk.h          |  39 +++++
 9 files changed, 490 insertions(+), 1 deletion(-)

diff --git a/arch/arm/dts/imx95-phyflex-libra-rdk-u-boot.dtsi b/arch/arm/dts/imx95-phyflex-libra-rdk-u-boot.dtsi
new file mode 100644
index 000000000000..f58fb0855a7b
--- /dev/null
+++ b/arch/arm/dts/imx95-phyflex-libra-rdk-u-boot.dtsi
@@ -0,0 +1,45 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2025 PHYTEC Messtechnik GmbH
+ */
+
+#include "imx95-u-boot.dtsi"
+
+/ {
+	bootstd {
+		bootph-verify;
+		compatible = "u-boot,boot-std";
+
+		filename-prefixes = "/", "/boot/";
+		bootdev-order = "mmc0", "mmc1", "ethernet";
+
+		rauc {
+			compatible = "u-boot,distro-rauc";
+		};
+
+		script {
+			compatible = "u-boot,script";
+		};
+	};
+};
+
+&enetc_port2 {
+	status = "disabled";
+};
+
+&gpio1 {
+	reg = <0 0x47400000 0 0x1000>, <0 0x47400040 0 0x40>;
+};
+
+&lpuart7 {
+	clocks = <&scmi_clk IMX95_CLK_LPUART7>, <&scmi_clk IMX95_CLK_LPUART7>;
+	clock-names = "ipg", "per";
+};
+
+&usb2 {
+	/delete-property/ power-domains;
+};
+
+&usb3 {
+	/delete-property/ power-domains;
+};
diff --git a/arch/arm/mach-imx/imx9/Kconfig b/arch/arm/mach-imx/imx9/Kconfig
index 9072e63d7d16..1858a2126f70 100644
--- a/arch/arm/mach-imx/imx9/Kconfig
+++ b/arch/arm/mach-imx/imx9/Kconfig
@@ -239,6 +239,11 @@ config TARGET_IMX952_EVK
 	imply BOOTSTD_FULL
 	imply OF_UPSTREAM
 
+config TARGET_IMX95_PHYFLEX_LIBRA_RDK
+	bool "imx95-phyflex-libra-rdk"
+	select IMX95
+	imply OF_UPSTREAM
+
 endchoice
 
 source "board/nxp/imx91_evk/Kconfig"
@@ -257,5 +262,5 @@ source "board/toradex/aquila-imx95/Kconfig"
 source "board/toradex/smarc-imx95/Kconfig"
 source "board/toradex/verdin-imx95/Kconfig"
 source "board/nxp/imx952_evk/Kconfig"
-
+source "board/phytec/imx95-phyflex-libra-rdk/Kconfig"
 endif
diff --git a/board/phytec/imx95-phyflex-libra-rdk/Kconfig b/board/phytec/imx95-phyflex-libra-rdk/Kconfig
new file mode 100644
index 000000000000..18ff6666b3c4
--- /dev/null
+++ b/board/phytec/imx95-phyflex-libra-rdk/Kconfig
@@ -0,0 +1,13 @@
+if TARGET_IMX95_PHYFLEX_LIBRA_RDK
+
+config SYS_BOARD
+	default "imx95-phyflex-libra-rdk"
+
+config SYS_VENDOR
+	default "phytec"
+
+config SYS_CONFIG_NAME
+	default "imx95-phyflex-libra-rdk"
+
+source "board/phytec/common/Kconfig"
+endif
diff --git a/board/phytec/imx95-phyflex-libra-rdk/Makefile b/board/phytec/imx95-phyflex-libra-rdk/Makefile
new file mode 100644
index 000000000000..54bf4aec3800
--- /dev/null
+++ b/board/phytec/imx95-phyflex-libra-rdk/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-or-later
+#
+# Copyright 2025 PHYTEC Messtechnik GmbH
+
+obj-y += imx95-phyflex-libra-rdk.o
+
+ifdef CONFIG_SPL_BUILD
+obj-y += spl.o
+endif
diff --git a/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c
new file mode 100644
index 000000000000..87b201ecd86a
--- /dev/null
+++ b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.c
@@ -0,0 +1,97 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2025 PHYTEC Messtechnik GmbH
+ */
+#include <env.h>
+#include <init.h>
+#include <asm/arch-imx9/ccm_regs.h>
+#include <asm/arch/clock.h>
+#include <fdt_support.h>
+#include <asm/io.h>
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <i2c.h>
+#include <miiphy.h>
+#include <asm/gpio.h>
+#include <asm/arch/sys_proto.h>
+#include <asm/mach-imx/boot_mode.h>
+#include <dm/uclass.h>
+#include <dm/uclass-internal.h>
+#include <scmi_agent.h>
+#include <dt-bindings/clock/nxp,imx95-clock.h>
+#include <../dts/upstream/src/arm64/freescale/imx95-power.h>
+
+int board_early_init_f(void)
+{
+	/* UART7: A55, UART2: M33 */
+	init_uart_clk(6);
+
+	return 0;
+}
+
+static int imx9_scmi_power_domain_enable(u32 domain, bool enable)
+{
+	struct udevice *dev;
+	int ret;
+
+	ret = uclass_get_device_by_name(UCLASS_CLK, "protocol@14", &dev);
+	if (ret)
+		return ret;
+
+	return scmi_pwd_state_set(dev, 0, domain, enable ? 0 : BIT(30));
+}
+
+void netc_init(void)
+{
+	int ret;
+
+	ret = imx9_scmi_power_domain_enable(IMX95_PD_NETC, false);
+	udelay(10000);
+
+	/* Power up the NETC MIX. */
+	ret = imx9_scmi_power_domain_enable(IMX95_PD_NETC, true);
+	if (ret) {
+		printf("SCMI_POWWER_STATE_SET Failed for NETC MIX\n");
+		return;
+	}
+
+	pci_init();
+}
+
+int board_init(void)
+{
+	netc_init();
+
+	return 0;
+}
+
+int board_late_init(void)
+{
+	switch (get_boot_device()) {
+	case SD2_BOOT:
+		env_set_ulong("mmcdev", 1);
+		if (!env_get("boot_targets"))
+			env_set("boot_targets", "mmc1 mmc0 ethernet");
+		break;
+	case MMC1_BOOT:
+		env_set_ulong("mmcdev", 0);
+		break;
+	case USB_BOOT:
+		printf("Detect USB boot. Will enter fastboot mode!\n");
+		if (!strcmp(env_get("bootcmd"), env_get_default("bootcmd")))
+			env_set("bootcmd", "fastboot 0; bootflow scan -lb;");
+		break;
+	default:
+		break;
+	}
+
+	return 0;
+}
+
+int board_phys_sdram_size(phys_size_t *size)
+{
+	*size = PHYS_SDRAM_SIZE + PHYS_SDRAM_2_SIZE;
+
+	return 0;
+}
diff --git a/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.env b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.env
new file mode 100644
index 000000000000..c58a4d2c5cb5
--- /dev/null
+++ b/board/phytec/imx95-phyflex-libra-rdk/imx95-phyflex-libra-rdk.env
@@ -0,0 +1,20 @@
+boot_script_dhcp=net_boot_fit.scr.uimg
+console=ttyLP3,CONFIG_BAUDRATE
+emmc_dev=0 /* This is needed by built-in uuu flash scripts */
+fdt_addr_r=0xD9000000
+fdtfile=CONFIG_DEFAULT_FDT_FILE
+fdtoverlay_addr_r=0xD9100000
+ip_dyn=yes
+kernel_addr_r=0xD0000000
+kernel_comp_addr_r=0xD3000000
+kernel_comp_size=0x2000000
+mmcautodetect=yes
+mmcdev=CONFIG_SYS_MMC_ENV_DEV
+nfs_eth_dev=eth1
+nfsroot=/srv/nfs
+pxefile_addr_r=0xD9300000
+ramdisk_addr_r=0xD5000000
+script_offset_f=0x400000
+script_size_f=0x2000
+scriptaddr=0xD9200000
+sd_dev=1 /* This is needed by built-in uuu flash scripts */
diff --git a/board/phytec/imx95-phyflex-libra-rdk/spl.c b/board/phytec/imx95-phyflex-libra-rdk/spl.c
new file mode 100644
index 000000000000..cf64743bd1dd
--- /dev/null
+++ b/board/phytec/imx95-phyflex-libra-rdk/spl.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2025 PHYTEC Messtechnik GmbH
+ */
+
+#include <asm/arch/clock.h>
+#include <asm/arch/mu.h>
+#include <asm/mach-imx/boot_mode.h>
+#include <asm/mach-imx/ele_api.h>
+#include <asm/sections.h>
+#include <hang.h>
+#include <init.h>
+#include <spl.h>
+
+#include "../common/imx95_som_detection.h"
+
+DECLARE_GLOBAL_DATA_PTR;
+
+#define EEPROM_ADDR	     0x51
+
+int spl_board_boot_device(enum boot_device boot_dev_spl)
+{
+	switch (boot_dev_spl) {
+	case SD1_BOOT:
+	case MMC1_BOOT:
+		return BOOT_DEVICE_MMC1;
+	case SD2_BOOT:
+	case MMC2_BOOT:
+		return BOOT_DEVICE_MMC2;
+	case USB_BOOT:
+		return BOOT_DEVICE_BOARD;
+	default:
+		return BOOT_DEVICE_NONE;
+	}
+}
+
+void spl_board_init(void)
+{
+	int ret;
+
+	puts("Normal Boot\n");
+
+	ret = ele_start_rng();
+	if (ret)
+		printf("Fail to start RNG: %d\n", ret);
+
+	/*
+	 * Pass 0 as bus number. SPL does not make use of the aliases in device
+	 * tree. Will be i2c5 (FPSC standard) in later boot stages.
+	 */
+	ret = phytec_eeprom_data_setup(NULL, 0, EEPROM_ADDR);
+	if (!ret) {
+		ret = phytec_imx95_detect(NULL);
+		if (!ret)
+			phytec_print_som_info(NULL);
+	}
+}
+
+void board_init_f(ulong dummy)
+{
+	int ret;
+
+	/* Clear the BSS. */
+	memset(__bss_start, 0, __bss_end - __bss_start);
+
+#ifdef CONFIG_SPL_RECOVER_DATA_SECTION
+	if (IS_ENABLED(CONFIG_SPL_BUILD))
+		spl_save_restore_data();
+#endif
+
+	timer_init();
+
+	/* Need dm_init() to run before any SCMI calls can be made. */
+	spl_early_init();
+
+	/* Need enable SCMI drivers and ELE driver before enabling console */
+	ret = imx9_probe_mu();
+	if (ret)
+		hang(); /* if MU not probed, nothing can output, just hang here */
+
+	arch_cpu_init();
+
+	board_early_init_f();
+
+	preloader_console_init();
+
+	debug("SOC: 0x%x\n", gd->arch.soc_rev);
+	debug("LC: 0x%x\n", gd->arch.lifecycle);
+
+	board_init_r(NULL, 0);
+}
diff --git a/configs/imx95-phyflex-libra-rdk_defconfig b/configs/imx95-phyflex-libra-rdk_defconfig
new file mode 100644
index 000000000000..f02a9c934032
--- /dev/null
+++ b/configs/imx95-phyflex-libra-rdk_defconfig
@@ -0,0 +1,170 @@
+CONFIG_ARM=y
+CONFIG_ARCH_IMX9=y
+CONFIG_TEXT_BASE=0x90200000
+CONFIG_SYS_MALLOC_LEN=0x2000000
+CONFIG_SYS_MALLOC_F_LEN=0x10000
+CONFIG_SPL_GPIO=y
+CONFIG_SPL_LIBCOMMON_SUPPORT=y
+CONFIG_SPL_LIBGENERIC_SUPPORT=y
+CONFIG_ENV_SOURCE_FILE="imx95-phyflex-libra-rdk"
+CONFIG_PHYTEC_SOM_DETECTION=y
+CONFIG_PHYTEC_SOM_DETECTION_BLOCKS=y
+CONFIG_SF_DEFAULT_SPEED=40000000
+CONFIG_ENV_SIZE=0x4000
+CONFIG_ENV_OFFSET=0x700000
+CONFIG_IMX_CONFIG="arch/arm/mach-imx/imx9/imximage.cfg"
+CONFIG_DM_GPIO=y
+CONFIG_DEFAULT_DEVICE_TREE="freescale/imx95-phyflex-libra-rdk"
+CONFIG_TARGET_IMX95_PHYFLEX_LIBRA_RDK=y
+CONFIG_OF_LIBFDT_OVERLAY=y
+CONFIG_SYS_MONITOR_LEN=524288
+CONFIG_SPL_MMC=y
+CONFIG_SPL_SERIAL=y
+CONFIG_SPL_DRIVERS_MISC=y
+CONFIG_SPL_STACK=0x204d6000
+CONFIG_SPL_TEXT_BASE=0x20480000
+CONFIG_SPL_HAS_BSS_LINKER_SECTION=y
+CONFIG_SPL_BSS_START_ADDR=0x204d6000
+CONFIG_SPL_BSS_MAX_SIZE=0x2000
+CONFIG_SYS_LOAD_ADDR=0x90400000
+CONFIG_SPL=y
+CONFIG_ENV_OFFSET_REDUND=0x704000
+CONFIG_SPL_RECOVER_DATA_SECTION=y
+CONFIG_PCI=y
+CONFIG_SYS_MEMTEST_START=0x90000000
+CONFIG_SYS_MEMTEST_END=0xA0000000
+CONFIG_REMAKE_ELF=y
+# CONFIG_ANDROID_BOOT_IMAGE is not set
+CONFIG_FIT=y
+CONFIG_FIT_SIGNATURE=y
+CONFIG_BOOTSTD_FULL=y
+CONFIG_OF_SYSTEM_SETUP=y
+CONFIG_DEFAULT_FDT_FILE="imx95-phyflex-libra-rdk.dtb"
+CONFIG_SYS_CBSIZE=2048
+CONFIG_SYS_PBSIZE=2074
+CONFIG_BOARD_EARLY_INIT_F=y
+CONFIG_BOARD_LATE_INIT=y
+CONFIG_SPL_MAX_SIZE=0x30000
+CONFIG_SPL_BOARD_INIT=y
+CONFIG_SPL_LOAD_IMX_CONTAINER=y
+CONFIG_IMX_CONTAINER_CFG="arch/arm/mach-imx/imx9/scmi/container.cfg"
+# CONFIG_SPL_SHARES_INIT_SP_ADDR is not set
+CONFIG_SPL_HAVE_INIT_STACK=y
+CONFIG_SPL_SYS_MALLOC=y
+CONFIG_SPL_HAS_CUSTOM_MALLOC_START=y
+CONFIG_SPL_CUSTOM_SYS_MALLOC_ADDR=0x93200000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x80000
+CONFIG_SPL_SYS_MMCSD_RAW_MODE=y
+CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR=0x1040
+CONFIG_SPL_I2C=y
+CONFIG_SPL_DM_MAILBOX=y
+CONFIG_SPL_POWER_DOMAIN=y
+CONFIG_SPL_THERMAL=y
+CONFIG_SPL_WATCHDOG=y
+CONFIG_SYS_PROMPT="u-boot=> "
+CONFIG_SYS_XIMG_LEN=0x3000000
+CONFIG_CMD_ERASEENV=y
+CONFIG_CMD_NVEDIT_EFI=y
+CONFIG_CRC32_VERIFY=y
+CONFIG_CMD_MEMTEST=y
+CONFIG_CMD_CLK=y
+CONFIG_CMD_DFU=y
+CONFIG_CMD_FUSE=y
+CONFIG_CMD_GPIO=y
+CONFIG_CMD_I2C=y
+CONFIG_CMD_MMC=y
+CONFIG_CMD_MMC_REG=y
+CONFIG_CMD_PCI=y
+CONFIG_CMD_POWEROFF=y
+CONFIG_CMD_USB=y
+CONFIG_CMD_SNTP=y
+CONFIG_CMD_CACHE=y
+CONFIG_CMD_EFIDEBUG=y
+CONFIG_CMD_RTC=y
+CONFIG_CMD_TIME=y
+CONFIG_CMD_GETTIME=y
+CONFIG_CMD_TIMER=y
+CONFIG_CMD_REGULATOR=y
+CONFIG_CMD_HASH=y
+CONFIG_CMD_EXT4_WRITE=y
+CONFIG_OF_CONTROL=y
+CONFIG_SPL_OF_CONTROL=y
+CONFIG_ENV_OVERWRITE=y
+CONFIG_ENV_IS_NOWHERE=y
+CONFIG_ENV_IS_IN_MMC=y
+CONFIG_ENV_REDUNDANT=y
+CONFIG_ENV_RELOC_GD_ENV_ADDR=y
+CONFIG_USE_ETHPRIME=y
+CONFIG_ETHPRIME="enetc-1"
+CONFIG_NET_RANDOM_ETHADDR=y
+CONFIG_SYS_RX_ETH_BUFFER=8
+CONFIG_SPL_DM=y
+CONFIG_SYSCON=y
+CONFIG_SPL_OF_TRANSLATE=y
+CONFIG_CLK=y
+CONFIG_SPL_CLK=y
+CONFIG_SPL_CLK_CCF=y
+CONFIG_CLK_CCF=y
+CONFIG_CLK_SCMI=y
+CONFIG_SPL_CLK_SCMI=y
+CONFIG_DFU_MMC=y
+CONFIG_DFU_RAM=y
+CONFIG_SPL_FIRMWARE=y
+# CONFIG_SCMI_AGENT_SMCCC is not set
+CONFIG_IMX_RGPIO2P=y
+CONFIG_DM_PCA953X=y
+CONFIG_ADP5585_GPIO=y
+CONFIG_DM_I2C=y
+CONFIG_SYS_I2C_IMX_LPI2C=y
+CONFIG_IMX_MU_MBOX=y
+CONFIG_I2C_EEPROM=y
+CONFIG_SUPPORT_EMMC_BOOT=y
+CONFIG_MMC_IO_VOLTAGE=y
+CONFIG_MMC_UHS_SUPPORT=y
+CONFIG_MMC_HS400_ES_SUPPORT=y
+CONFIG_MMC_HS400_SUPPORT=y
+CONFIG_FSL_USDHC=y
+CONFIG_MTD=y
+CONFIG_DM_SPI_FLASH=y
+CONFIG_SPI_FLASH_STMICRO=y
+CONFIG_SPI_FLASH_MT35XU=y
+CONFIG_DM_MDIO=y
+CONFIG_DM_ETH_PHY=y
+CONFIG_RGMII=y
+CONFIG_MII=y
+CONFIG_FSL_ENETC=y
+CONFIG_PHYLIB=y
+CONFIG_PHY_TI_DP83867=y
+CONFIG_PCIE_ECAM_GENERIC=y
+CONFIG_PHY_IMX8MQ_USB=y
+CONFIG_PINCTRL=y
+CONFIG_SPL_PINCTRL=y
+CONFIG_PINCTRL_IMX_SCMI=y
+CONFIG_POWER_DOMAIN=y
+CONFIG_SCMI_POWER_DOMAIN=y
+CONFIG_DM_REGULATOR=y
+CONFIG_SPL_DM_REGULATOR=y
+CONFIG_DM_REGULATOR_FIXED=y
+CONFIG_SPL_DM_REGULATOR_FIXED=y
+CONFIG_DM_REGULATOR_GPIO=y
+CONFIG_DM_RTC=y
+CONFIG_DM_SERIAL=y
+CONFIG_FSL_LPUART=y
+CONFIG_SPI=y
+CONFIG_DM_SPI=y
+CONFIG_NXP_FSPI=y
+CONFIG_SYSRESET=y
+CONFIG_SYSRESET_CMD_POWEROFF=y
+CONFIG_SYSRESET_PSCI=y
+CONFIG_DM_THERMAL=y
+CONFIG_USB=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_DWC3=y
+CONFIG_USB_HOST_ETHER=y
+CONFIG_USB_ETHER_ASIX=y
+CONFIG_USB_ETHER_RTL8152=y
+CONFIG_ULP_WATCHDOG=y
+CONFIG_WDT=y
+CONFIG_SHA384=y
+CONFIG_LZO=y
+CONFIG_BZIP2=y
diff --git a/include/configs/imx95-phyflex-libra-rdk.h b/include/configs/imx95-phyflex-libra-rdk.h
new file mode 100644
index 000000000000..0ac1284b85e5
--- /dev/null
+++ b/include/configs/imx95-phyflex-libra-rdk.h
@@ -0,0 +1,39 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Copyright 2025 PHYTEC Messtechnik GmbH
+ */
+
+#ifndef __IMX95_PHYFLEX_LIBRA_RDK_H
+#define __IMX95_PHYFLEX_LIBRA_RDK_H
+
+#include <linux/sizes.h>
+#include <linux/stringify.h>
+#include <asm/arch/imx-regs.h>
+
+#define CFG_SYS_UBOOT_BASE	\
+	(QSPI0_AMBA_BASE + CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR * 512)
+
+#define CFG_SYS_INIT_RAM_ADDR	0x90000000
+#define CFG_SYS_INIT_RAM_SIZE	0x200000
+
+#define CFG_SYS_SDRAM_BASE	0x90000000
+#define PHYS_SDRAM		0x90000000
+/* 8GiB SDRAM */
+#define PHYS_SDRAM_SIZE		0x70000000	/* 2GiB  - 256MiB DDR */
+#define PHYS_SDRAM_2_SIZE	0x180000000	/* 6GiB */
+
+/* Secure DDR region for A55, SPL could use first 2MB */
+#define CFG_SYS_SECURE_SDRAM_BASE       0x8A000000
+#define CFG_SYS_SECURE_SDRAM_SIZE       0x06000000
+
+#define CFG_SYS_FSL_USDHC_NUM	2
+
+/* Using ULP WDOG for reset */
+#define WDOG_BASE_ADDR          WDG3_BASE_ADDR
+
+#ifdef CONFIG_ENV_WRITEABLE_LIST
+/* Set environment flag validation to a list of env vars that must be writable */
+#define CFG_ENV_FLAGS_LIST_STATIC "BOOT_ORDER:sw,BOOT_system0_LEFT:dw,BOOT_system1_LEFT:dw"
+#endif
+
+#endif /* __IMX95_PHYFLEX_LIBRA_RDK_H */

-- 
2.53.0

