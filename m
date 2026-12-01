Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440B3606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 00:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nxJ4ypi8;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=iKVzsps1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B63260809;
	Tue,  1 Dec 2026 00:47:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mseyul4SuqQA; Tue,  1 Dec 2026 00:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A460607D4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086045;
	b=NM9D4DlbJ0xEQI18cZu7FcO8/8w/l4QcjAyOVSncFrDZCXx/ruqbbLH76Eg8XNBqbp4Q
	 Ffb6neSAGgQEIKDR16JZWgh2JsFAecfiHfIFv3la88+Kjq4IOrup8wiUJXX07jtpblHwM
	 Xm9S7clM44ST88Z2DLsgcr5uKHYKd7a5H7jnyw09b/lcR9F/S2Ash+P7pVEeDPOBWxTkm
	 /TXDufype6Awka1ONalkwdF1SzoiWLML/71qXFi21YL5sZikvs7xL3kPGda/KZ4F20nAY
	 oN4gO0h1p+t0y/zTQly7vymPZgIFRsZUEasJQDORHs3WaxdsHri1Djs2vA8aRj+LyeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=N13cwSVEmZZh5+WTvqah2PueqW1xXMuGxmKVf6mPak4=;
	b=UYe8UiHSPcwyhH+CY37o2MbX0Sk1HlxYdK0iansOHfpcKAw4lz1gv2UQTgwDqDpDn1zB
	 lJZ0p2CT8Gg1pujc/grIChuuO42JAgkAq7I9byZ5r6rhviWT27e7Tozpvgtp5g2o5SZWP
	 3OIQC+cazFVY2z4CT0rDlbIRaLCt4QGw6WrXnqthxOkMCaOqY+D61vccLRoy0BHmQB11F
	 Df9vGSfLXKbAKZxQ81yO8La6rV0X1cmTgHQxfsxUmxPEjiNiZAtf11f+Jkisce4g3J7/R
	 jrSdIdkpTOtHglkvow8Kw0y8SqYaECspdVyDAIek5aRLTyk2LL7OR9O2Oex6RtCcmag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796086045;
	bh=N13cwSVEmZZh5+WTvqah2PueqW1xXMuGxmKVf6mPak4=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nxJ4ypi8UF8OZpDGpvr2ZuFl4Qr3WvJ4XacL38eFanYtAgbWV7C2bYtiRRX2DMeGQ
	 qjjuYcm1PAC7+886FfEDUUyuxwc9ZPiBTnl3yODV7Ej8fTXE366HbABQsuXD95SDdo
	 AaZgtz2/aiAUOezUrxz6Uy64bF96MmpzLgvvpHWuN/3G4m/utWqHkSPZYbew47ijOV
	 zQOFcH2Bt6LvZwWbjwLv8jOblAZn6JMxqvBR8ZTycSsf9suwZm+qCWDOr1rqibDGCE
	 fEpcdqoA4eefbpHIZhV948s0TMCS7l0KG9ADUwRhxATi1+l0r24m6CPH5X2E7Y8Z3A
	 fCDuXPAR6P7nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A460607D4;
	Tue,  1 Dec 2026 00:47:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 330C1373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 20B0080F82
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EMSEEdgjez7D for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 00:47:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DB32A80F6B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=iKVzsps1
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DB32A80F6B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=N13cwSVEmZZh5+WTvqah2PueqW1xXMuGxmKVf6mPak4=;
 b=iKVzsps17UGl4eGQOdIiaxH45Bowi0arAQ68dmwCOx7GPSkzYhD/F2uUfAWxtMWtfOKoIDZ1NHNDYq13MApH5sPaL33r7guDJTQgGBBoVXxQy80tM9qELp04uDLLfyLPY8jKAQJXrsE0G2x2YSMopgfpSg3czEvbFoIbvuoTsvoYaHWh/mQKEdsgi5uuf9v7ay6NNs1qy6F6ZjwZE4cPyf9yuw8klRmpEz0WtLh/77IGYfqrhVVo/mZ9PfNJ8i1k68Ko98BAgBgj3Wq1UpeeRKiOlTjt8glrJjV5EwoDUu+hpsEizqfV98vp+Sn3+TzNIoJbD72DD9rrK/AzBRWrhQ==
Received: from AM8P191CA0021.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:21a::26)
 by DB9P195MB2086.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:3c4::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 00:47:05 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:21a:cafe::2) by AM8P191CA0021.outlook.office365.com
 (2603:10a6:20b:21a::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 00:47:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 00:47:04 +0000
Received: from lws-haller-privat.phytec.de (172.25.39.212) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 01:47:03 +0100
From: Dominik Haller <d.haller@phytec.de>
To: 
CC: <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>, "Dominik
 Haller" <d.haller@phytec.de>
Subject: [PATCH 0/6] 8GB LPDDR4 support for the phycore_am68x
Date: Mon, 30 Nov 2026 16:46:33 -0800
Message-ID: <20261201004644.381033-1-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|DB9P195MB2086:EE_
X-MS-Office365-Filtering-Correlation-Id: 0cc7fa01-5e7e-42b5-e272-08df4f449e79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|261009223027099003|18002099003|6133799003|10067099003|11063799006|56012099006|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: VsAKfQoriwUfPSmtG+qGyFjCAsJ2j7uYHIWpCX0qzhkFf/X9G/xNUU2HqadYhOYwyPtIwgTKRvaqJjDmwTDPJ+wvyTtQZVlC+eOOUpG5FQuij2UhNr84H9teRFKL+IWeWvUFEkDziK8qfGhe+t0XG2kd00OQbS4ktpRIvL5j8+w871EkhD9W2SHbYcC19nM6vVBokiO34mR4QDaUkM9625aT+RQdTyWr0/IOojh2vhcdH4PwIdtnxsakM2s/BWjUOTKTFjGDw6ZYyhL/9wCqLdRpvGuiMI63HDOkuDLTyhkq77KbL+nQ2IaAS7ZwZBpvSjrw5G71ZDG3TfgUmTSTclqG5pcnrsPPFSjxw9uThR+qyGu5PuPUTrZCtNPjPBAjrp+yzUF6jXZSJU1/Q62NLuNSHLSbUaDCeAyVxyM/VGW1YpSXNnQw/PQI+KLeuvSzG1Sg1YkC4cLwPaqcxeQnPQQ9P8qX8TWvuESB6vacTFLM4xxWoc9cCx/8LayoBjXb9FBCeUhrMKuhGGBwuOQH3SAAEyC9BDe9wGNvvOVcbzskhKzLyrgbnayODAANNU50p135PLiJHhfLYuPe2k5DwBaBwQwc3fpzEmPbMst99pr9CQlW1U1G4b4FPECHRG4rvx5vpsHM/uRPBDidhs2XBlCe9DvXgMjKXiBAP1SKDW3KLhdnzB/EKKUClDNHh/0idaUvBnW8UI0jJ0PGdIjD1A==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(261009223027099003)(18002099003)(6133799003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 21Fr8N2seMgN2Y0XfAZuE8e/r/fNqnSm/LhtDfUIwkpTiMDOuAeDa3tFpZChAd+H4Ud5ZLAxe6i9VrmCdJXzhKQarY4UsDs4tzkhZCF5jUNoRvGi+gHjI6Ot5GPEtAEMTRopDqixCJvAbkKeVhkbEInxzpU282kmLaqHVP/A189bA3xu3n+QAp6HDppF9jkJyl94reJ1NMC3JHdSzg6yoP8jo0xoRbNFWkA5516TPXAWJhWK2HXmQ1MunnL+PcM28vrrUoMZvQgUE9vfD2fbTwTaRbyCyGToK+byX+eBPNzjAVbklbs7xob0j8n5I9zxOg3jN1b3M0eoxfXQD8z0etM18LOY2VdGY+IzLo+dyoJyEWiNnJt3jaDAuZfYxyMupvT+USjCU1M9qLYDIB47yovEVTLT4X0hViI2mqGVh1DQhkybbpqdjOLtnj1GUboL
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:47:04.4623 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0cc7fa01-5e7e-42b5-e272-08df4f449e79
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P195MB2086
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

this patch stack adds the phycore_am68x to the Phytec eeprom based som
detection to support an 8GB LPDDR4 option in a 2x4GB configuration.

In order to support both the Jacinto Multicore Shared Memory Controller and
the single instance controllers of the Sitaras the config deltas are embedded
into a struct where the msmc properties can be ignored on the AM62x.

Tested on 4GB and 8GB phycore_am68x and 2GB phycore_am62x (1GB delta still
gets applied cleanly).


Dominik Haller (6):
  board: phytec: k3: Make k3_ddrss_patch SoC agnostic
  board: phytec: Add phycore_am68x to som detection
  arm: dts: k3-am68-phyboard-izar: Add bootph property to wkup_pmx2
  arm: mach-k3: j721s2_init: Call board_detect for non TI boards
  board: phytec: phycore_am68x: Support 8GB LPDDR4
  doc: board: phytec: phycore-am68x: Document runtime DDR size selection

 .../arm/dts/k3-am68-phyboard-izar-u-boot.dtsi |   1 +
 arch/arm/mach-k3/j721s2/Kconfig               |   1 +
 arch/arm/mach-k3/j721s2/j721s2_init.c         |   2 +
 board/phytec/common/Kconfig                   |  11 ++
 board/phytec/common/am6_som_detection.c       |   7 +-
 board/phytec/common/am6_som_detection.h       |   1 +
 board/phytec/common/k3/k3_ddrss_patch.c       | 135 ++++++++++-----
 board/phytec/common/k3/k3_ddrss_patch.h       |  56 +++++-
 board/phytec/phycore_am62x/phycore-am62x.c    |   8 +-
 board/phytec/phycore_am68x/Kconfig            |  28 +++
 .../phycore_am68x/phycore-am68x-ddr-data.h    |  78 +++++++++
 board/phytec/phycore_am68x/phycore-am68x.c    | 161 +++++++++++++++++-
 doc/board/phytec/phycore-am68x.rst            |  15 ++
 13 files changed, 456 insertions(+), 48 deletions(-)
 create mode 100644 board/phytec/phycore_am68x/phycore-am68x-ddr-data.h

-- 
2.43.0

