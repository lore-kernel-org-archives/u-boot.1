Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1999606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 00:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XHuzINti;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=Gglr4Egl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86DCD40785;
	Tue,  1 Dec 2026 00:47:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tb49F9ZE8tKi; Tue,  1 Dec 2026 00:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC98E40781
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086048;
	b=UcGSkOj58UAYElKJsmbYbhuZ0bXsWzgS0WM4xpmgJozvI8Xvx+oo7L/VcE99IwvUrwYV
	 fTLdFSIb47zpJ3k4FsfU1mEHVO0+RflzprDFvnnEdyrQ6VOqURdfAsnQcmgjsEIpmBOum
	 NvG4F0IiccNX8/aBl+SoaYWDKf3326T/h2ArpXB1evsGOgNDmpsZu9IC4roojv9EqkhRl
	 I+85/g2QalrasNU9w2uv+YqZiHdsuDXli/YvM99eNAzP3UMvS/dm1WT50JeVH5EPYV3DC
	 XitRaIHv1FX2VUnAgDp8AmGPpDhVutYex0zMWE9SfiPnUIbOSbuieLCS64kY7PaB62g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086048;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=n9mvNKUI/nwOoE8/Oa4RpafH/YZFscDS+fH7zu30c24=;
	b=Lgts9cXD+q2qPU3PBwGzhTfsC1FfdiunCLJ3ybFHJFxpurBjJXVzyA8mCk9YMWUr6tD9
	 J5aGCiVjMvFJw923EIlWQ1PkSZqcOer2ync+TZNigbGBb8gix93qBvxZomsG1tVaGGVEP
	 SS4ypM7hv+uGhVxeesrLxXHTbFe1hkLtHGid1/dIy3p9fRTUtgxRx2J5n6KtffR+eunKD
	 w1MD1T2Gakdc78fTwiecNjs+RBe9haYvFo4iR2qu65ErMPX0STtVf7wwY76FkrsqhBC6l
	 wynBg/nj9REo7VTcCFXh0jJZt3rp11OTFjHDrrF0HcGSZnFiR+winiK9FkG1uf7lgpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796086048;
	bh=n9mvNKUI/nwOoE8/Oa4RpafH/YZFscDS+fH7zu30c24=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XHuzINti76e/GL84QwPRZtysCMqJjYP9SEvlqiDU9JyroPj7fb4cexjJyCBLdV/sc
	 L7Fdfejp0yV8vAb7mxwZqvUSbzRy2h2w7d/ztCrjesXzxNME+/Jqsr5jDlvvnV4Qy9
	 Yst6Idpe25/odqNLk0WCewpv0i8KZqxEFFFrxH6JiT3CEwk5tgAi4p+yXHou/LwGAn
	 LbgPsPKr79MpKUmRMTVQ5yciklfM4B8i+KBGMN0fuQUZbRAXNXEEH/1Sfy+NHscZOr
	 XtTszTqWC953Qe/6BO5V9gAZTCZK56lRb+8zB5SeA9DaC7GoaFp6CGJSGZOBYHHSqF
	 IQSFCtE79ZxlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC98E40781;
	Tue,  1 Dec 2026 00:47:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C332849E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B043660809
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sXiV3B81qSg2 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 00:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD18F607FB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=Gglr4Egl
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD18F607FB
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n9mvNKUI/nwOoE8/Oa4RpafH/YZFscDS+fH7zu30c24=;
 b=Gglr4EglObhv/T3hK2yddoOUJ6SNw3q8y5rpufO6XqZ9oMDx4AFUoyqxw76zwFss5EWnUAXgqlKu3+5nobjSoAmU+6AB+P8xlj02DWjp7gTZRzbKF8cuoP2tzXvjEWCVGPKbP6FD6M+zbNrDHrWef1ysgod2T1ARx06Ugqw0LQD44pXHK1746yJaOIk4Hfg/eVNiVA3FjkgD3NcDyrqAmeDg48ViIRn/tMBod3pzhG53Qpq+xshP8jRqx+gicDwXa6iUwmKeC/OSII1kK3zjN5O+g7W37c8ccIMzK8NrvYqDQ7uaqha42os07wuUMy8emZd4Q12heL35s225zxxZhw==
Received: from AS9PR06CA0300.eurprd06.prod.outlook.com (2603:10a6:20b:45a::7)
 by BESP195MB2931.EURP195.PROD.OUTLOOK.COM (2603:10a6:b10:f6::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 00:47:18 +0000
Received: from AM1PEPF000C1AD5.eurprd02.prod.outlook.com
 (2603:10a6:20b:45a:cafe::ad) by AS9PR06CA0300.outlook.office365.com
 (2603:10a6:20b:45a::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 00:47:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD5.mail.protection.outlook.com (10.167.242.100) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 00:47:18 +0000
Received: from lws-haller-privat.phytec.de (172.25.39.212) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 01:47:16 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Dominik Haller <d.haller@phytec.de>, Tom Rini <trini@konsulko.com>
CC: <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
Subject: [PATCH 6/6] doc: board: phytec: phycore-am68x: Document runtime DDR
 size selection
Date: Mon, 30 Nov 2026 16:46:39 -0800
Message-ID: <20261201004644.381033-7-d.haller@phytec.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201004644.381033-1-d.haller@phytec.de>
References: <20261201004644.381033-1-d.haller@phytec.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Postix.phytec.de (172.25.0.11) To Postix.phytec.de
 (172.25.0.11)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD5:EE_|BESP195MB2931:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f8014e6-0d1a-4dd0-2126-08df4f44a6cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: lBehrwpU9oR3Zeq+TAoNwJzZd7hjLpoPqeXLb1Yz1TmxDuXKKR/gfxe6hDxE1xRrE2qdhROMnyQvQkqoZs97H+c8TNy5PPBnNBH/YZGlPwTZBmot9RI1HHvhD45uZjbuvSezc3CI05wc2SHC7NEBIHkxTuUvZvOaPt0OxpUIOi5uINkSERAlGVBAaqA+pdk6Rklqcfm8fcOBo9ranxabPX8ay1zhSyUFtP5OoU3hStF00OSf03s+4ZbTPfeTKTBrI5jKDIjIEWdYutdGsxOU3NjRSVcsQDM+iUh46TYUTEA6wofCJFWr6NLogNIpkss4aSAPMFWng2/+TIg+2eXOGqEr7FWO9XmFtTL1ncxmwSheYZRxIF4aLWkkockTR3QEY6mxA+Vjci3wnZ6h/eR2A8KZta8136YizHPx44BEQJRLyUXy5sxGkSUQZ3ZOqiOef63IPqV5JeiQTJkHZ8KJWzNX/x+OUwMH8ML8P7gg5bZyFDWhO9dpXEtw/+ZBiATJuwOjrQ9Yp9D3o6wd64xVH/BwFe6IVEGGtSX60eIfEC/fOAW/pY+6LsVyMq+Ao+wojfjcHEZdiIj1hqQUZRP6mA1JgwspohBjCfY5E+htRwNFUo7qqP5DMZbs2PO1PrEvD++MxzxBRnFpYGKP2PwRXhh9Z0T7wS3+7+eNdYi3EihhllDP8Je1bX5zZX91XCfm
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: pQUvDmrxxS+Ov6CX1CNw2xfd8Wpq9YPzqOE5e0Iq/Loi1Tq78TSWOSjKd9ZKzhnCMg91idtkde/XUmpS4iqS79PNB6rBp6x9Io1e+YRTgypVk4XkNshXSOTa6eK2w0cowuvfQcGC29Y5eRrS8zqWFPdUEq21c9B3NX/JeZNOhxkaPGQkwTSzoUzXbTSgzcqsYPthMSa7fCDU65zgrgFfHJ3XPPwQzYRW5lqEkhFNJfwnWo57+mCfLMgWuYEh90MlTH2IOoaHoa0J+THq4EASf9/fbRnfVPhoFdawVI/8YJVb4hEnTsRYl4NeL+UMNQf44QHDXx0Gqr8lU61eBQMcofsgMZH8SVfNg6z4pWwZbUK/X1LnYFHAprG57u41CU0LT/t/2t456CPDBcVhKz3hKtRkvIYeiAlgsDC9tLQGs8v7RjVCMi9JPcO6ciOXGpZD
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:47:18.4298 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f8014e6-0d1a-4dd0-2126-08df4f44a6cd
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP195MB2931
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

The phyCORE-AM68x/TDA4x R5 SPL detects the populated DDR size from the
SoM EEPROM and falls back to 2x2 GB if detection fails. For boards without
a populated EEPROM or if no detection is needed, the detection can be
bypassed via CONFIG_PHYCORE_AM68X_RAM_SIZE_FIX and one of the
CONFIG_PHYCORE_AM68X_RAM_SIZE_<size> choices.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
---
 doc/board/phytec/phycore-am68x.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/doc/board/phytec/phycore-am68x.rst b/doc/board/phytec/phycore-am68x.rst
index 974dc53a30a8..5cde07cc7748 100644
--- a/doc/board/phytec/phycore-am68x.rst
+++ b/doc/board/phytec/phycore-am68x.rst
@@ -157,6 +157,21 @@ Boot switches should be changed with power off.
      - 00000010
      - 00001100
 
+DDR RAM Size
+------------
+
+By default, the R5 SPL detects the populated DDR size by reading the SoM
+EEPROM and configures the DDR controllers and the U-Boot device-tree memory
+node accordingly. The phyCORE-AM68x/TDA4x is available with 4 GB (2x2 GB) or
+8 GB (2x4 GB) of LPDDR4. If the EEPROM cannot be read, is invalid or reports an
+unsupported size, the SPL falls back to a 4 GB configuration.
+
+EEPROM-based detection can be bypassed by enabling
+`CONFIG_PHYCORE_AM68X_RAM_SIZE_FIX` in the R5 defconfig and selecting one of:
+
+* `CONFIG_PHYCORE_AM68X_RAM_SIZE_2X2GB`
+* `CONFIG_PHYCORE_AM68X_RAM_SIZE_2X4GB`
+
 .. include:: k3-common.rst
 
 Further Information
-- 
2.43.0

