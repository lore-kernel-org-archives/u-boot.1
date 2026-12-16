Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C272606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NzDmUlxS;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=fg/3XvCv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B57140ED0;
	Wed, 16 Dec 2026 03:49:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fabVBrRKDcFq; Wed, 16 Dec 2026 03:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2330F40E4D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797392968;
	b=g7rYDbT8Izeaej//kxCM8NOC2FEhw8mEfp9gs+opTRvVfRG6W4QOLEAN+fwZf9R6r43S
	 Z31dFfwYmBKdLJKfMWkq3BM08mVsjjfrW4u7Auth57SBJQVsn5nhkERRO79tH5L3OdUGp
	 hr29KhO2iLPoiSANr2NV7TA73C8JUD+Jdynpz7PsaUPJdLbzeHvv3F3ZhIicQ6ZppLd2n
	 HKNbaMvZbGzM2OTCXECEEdH96B3pus2qJgPUvFIpDef3Xmg2SPfYReRdw8YL66+AwUjWh
	 TUHknSdlSEPR6uP5zKqFB2keRoVB9Gz/4KMkMPiMUfVAqvutkbr52TDF69OB6+gZDxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797392968;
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
	bh=o0b80jU7i0UdFSIaFiarL1FLNghdR9KSB4AYeUOmOdk=;
	b=aovvGF0LeEaJ7+BcZE80b0TZ3WlYOJJmo95hZ/HzldNLodLzeoO0un6yXXutYmn3VCy9
	 NjrrxR0Jc5sdXcLhVR/1hMqURAG/aOB6ZIwgGF6qc/hvuB167sAQAGE3rDUPHrobucbpe
	 SGREomZ2kJeRQ8hj1o48s5KXu39SwbBbh7u9xkfW/KC64mWdvgSc0Xg+p/unYWMk+gZ+s
	 U3AQ0j+WL79Io/lZZNDUURzgXv+XYv94QBEjX9ttY+2IA6CqrxttKHZEqS5hYMHYO5lGS
	 dGL6jQN2jx0W7GsqiLHl4H5j9kjI39Z7NAnRS7X5wwDpKOfouvYfx97Ih11FfTbTOAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797392968;
	bh=o0b80jU7i0UdFSIaFiarL1FLNghdR9KSB4AYeUOmOdk=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NzDmUlxSBl3CubgMdSIGspinmr9phkkUfumuwav9BQoYBB/VDGuLPaxB9JGBNcL6n
	 N8RfpYHEaUHhfpfT1F8Aztet+QSp3k7mdSPebg2JbUxKKyC8UKR0zpC2/kBeBmDbb4
	 gj0ihT8M6TV/g8Ix30Qr65+F9alfuRAuR/U1/1Ys+e7bCl/KoFTA1PNX8sQ0OOYcjL
	 NC9hSk0qIk+xENzyJeitf6alyT/FHiBGAsinDngKj4lT2vp01P0stvT+1wb/hXeS/d
	 Ti3mq0UpdXH94PxQSuj9dKvxuAjb1VI7H1lqf0hM7VswdExHwmJPj2TTFPvadiSK1D
	 jvvH4tx85m14A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2330F40E4D;
	Wed, 16 Dec 2026 03:49:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 79B16364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 771C440677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KjormSgO3yEj for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 03:49:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1D84440634
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=fg/3XvCv
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1D84440634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 03:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0b80jU7i0UdFSIaFiarL1FLNghdR9KSB4AYeUOmOdk=;
 b=fg/3XvCv1CRcg+4kvl1oItsSAvHV8GrYoDkFEi16HMik+f8585inFo6wIes7BWjUSlcSi1uKQs8Pbta1bytFN6ngZW1tdyf9wo4SFND4UCwwtGiq0Jkh8UBfPb38EJWFr8B28KwhHO7tFApWtWgXms5OdxPV14R+N4eeAimcHgb/aoLQ+HLmUfJEALPFcOae+Hjex7x2GTtxBjHrvwA6jiAd8T4ZN2udfLJaytJ73Bx6G9F4c6jL0FW69NdCU4IC4ft0dHkz+OAoN5riBstDrH3rknbxSgZOlFHee89qZuZmKFfoo2k9e3ysWVj6cWAih2bw3K4TvudVZEwQUuxOhg==
Received: from AM0PR02CA0121.eurprd02.prod.outlook.com (2603:10a6:20b:28c::18)
 by VI1P195MB2360.EURP195.PROD.OUTLOOK.COM (2603:10a6:800:1c0::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:49:18 +0000
Received: from AM1PEPF000C1ADC.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c:cafe::8b) by AM0PR02CA0121.outlook.office365.com
 (2603:10a6:20b:28c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 03:49:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1ADC.mail.protection.outlook.com (10.167.242.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 03:49:16 +0000
Received: from lws-haller-privat.attlocal.net (172.25.39.212) by
 Postix.phytec.de (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 04:49:15 +0100
From: Dominik Haller <d.haller@phytec.de>
To: 
CC: <upstream@lists.phytec.de>, <u-boot@lists.u-boot-project.org>, "Dominik
 Haller" <d.haller@phytec.de>
Subject: [PATCH v2 0/6] 8GB LPDDR4 support for the phycore_am68x
Date: Tue, 15 Dec 2026 19:48:50 -0800
Message-ID: <20261216034901.744538-1-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADC:EE_|VI1P195MB2360:EE_
X-MS-Office365-Filtering-Correlation-Id: a4c5c211-6a48-49e4-c347-08df5b278eb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|13003099007|18002099003|261026121527099003|261022075727099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: z1S7Y8v+DI9/WUGIU4LP7Q+7710CWCuiZ6gx3uwPlKxZKry1co1XZjIdfOL7IXGUyFQF9TtPreji13UPAP5Da6Rvx4WuWI2QpFdqP9iZPsKSbVIouuZWrjZF6VOm1N8jqJxwj+btzT9oK6uW5ptkMYf0prmzjfD38FxrBF630DVLVDuzRLci048l4IDb9VrAINi37pAuRHHlYgcQPyzBbmuOlmyX/TZOdw7xMuBa1Ma0XNls1AHX1j8dYACevrrJcuQaXinkKqhxpXDieffUmUkBfnWtrPB7b8yBnWKbUYZGU+3/vPQLSbfeeZo/IuksA6pKIoI50xigCz2tRs8IfjRmAc8wXPYJWq+qD8lno/UfTZ7AR8SYzub4zmPkpoqTs5DSTG6d+1+o7Q0IMNzhfjRLn9ja++f59LKlYR46nKkFAPF2qlMjqbon9ZAreDy7lPJuEvglDOoC0kjRYNmWOMU1DJGVcbWU/Hg9F4CHtPL2ojpm8C5Gj6Om2o+I8/fJi2zkulqNWUT67UYug4I3EWEZ0NzlQgpEGEqnzBNL/XAIANjrR+1tjvoMRFfDS7D45OBtdnD3Qwj6kra/DSEEObQAv7wm2gK6Dx1JXG2WqJ0A6Pmuov+TYfIu4do+vBQmKHo60KGDgJwzO02AvYsMOg==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(13003099007)(18002099003)(261026121527099003)(261022075727099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s2VGijVu60WUqauX1TpWMBAYOHWMA/sY80hm0reRUMm7fAgA534EEQIUpBUTVVBIFe9DJq5GslioAllGUGItcgzsMmP3FfOT3Y6GozBhqecD4Lar1V3C9eJmUTzaNBSn/0v0UnT/1ukExPISXeDMJEZOd3MidzidN6zu4lu5Qi7Id8SI4Ua1afFp42vENf0TfS8eOiEDKu3GBQ5+Y9Ap18+KFhcPXBLhzoGtjGsLHKnWM8dAtRzVl3WDqqZIJDJFN5CLjFmI/daMIcW3UJb8Pp7WZhKrNBlOc5F/ROlvOLyqCt4N2uxq48t51bqAzHjYlDWdb3P/IIH8d2lB9RxEsPQ6QBA9dFrytnmSOIpWU0yEj/go0wqZ9IetHmdnK8l4DmeMllhTOyMtkBHtoddOT8LbVeetZkzAwi+x04UmsFJvhj0E/5MZoYq9VsRRBS7v
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:49:16.5692 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4c5c211-6a48-49e4-c347-08df5b278eb6
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADC.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P195MB2360
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Changes for v2:
board: phytec: k3: Make k3_ddrss_patch SoC agnostic
- Remove the extra struct ddrss *ddr_patch and directly use ctrl.ddrss
- Remove unnecessary NULL initializer for ctrl.name
all:
- Add Wadim's Reviewed-by tag

Link to v1:
https://lore.kernel.org/u-boot/20261201004644.381033-1-d.haller@phytec.de/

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
 board/phytec/phycore_am62x/phycore-am62x.c    |  15 +-
 board/phytec/phycore_am68x/Kconfig            |  28 +++
 .../phycore_am68x/phycore-am68x-ddr-data.h    |  78 +++++++++
 board/phytec/phycore_am68x/phycore-am68x.c    | 161 +++++++++++++++++-
 doc/board/phytec/phycore-am68x.rst            |  15 ++
 13 files changed, 458 insertions(+), 53 deletions(-)
 create mode 100644 board/phytec/phycore_am68x/phycore-am68x-ddr-data.h

-- 
2.43.0

