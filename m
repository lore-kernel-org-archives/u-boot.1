Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CE606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 00:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jgTamWgj;
	dkim=pass (2048-bit key, unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256 header.s=selector2 header.b=BhGCYwzI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A84280F6A;
	Tue,  1 Dec 2026 00:47:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkiAFztsGLac; Tue,  1 Dec 2026 00:47:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9717180F59
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086040;
	b=A0aJEYg6pMwY2mYfJu3tc0qPvhPs7MK9/5Gx2aWtDcZb3D0sjgfGGCDoU1YuR3pjaVLL
	 +tHPJrSrIhQIVORIuUjXQxgKQWqaNdKc4iL2i0EsZhQB3i/tQhyZYxBF3lbUD2CWK9jV2
	 CnFBgdrHsblWTgUAg4GlnL6wUsS3PzX00DuHAZUbMXz0LKWKjcQHCYFE6nfR69wgGAN1L
	 grkbMDNZziwVwdZ4gEbnXhqXOQ8mYR5hZnt2Grmoc77RaxZGMmAFS832VAh/dblaaNjTk
	 g79dGKVdytwnS62GBJUFR+SYfKsg/X16yG/LEcMk6T8IQHfspq5ZTBx/1DugmsiM5Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086040;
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
	bh=pj8wPgxwaptc4I/oPJSZk7872IYeZ29hHNhvMk68cAU=;
	b=Cmfn498zBjD9Opeq5LTgKPDK9DANqy6Al8lFqWrBruar4m/+/AnSp6Eai/IVGhIlHsl1
	 9rlzjTm/UAsg/wbkdt3IMr78kI0SMvP57juX02W2xbJl7fA6pv1vcElI8mgUgW/prx114
	 1nLyw65dUVDw6fzlPMeCeUic4x/hBxL0JKO1d8L7p+0rY8oBCuM1mXApbOOQM2vosHtdH
	 gNrO310ih+4ZUXnlC1xrPMUJ7N74Auewch2LUgvzpdgIh/ZVD3AD8QIz+GkqARc/b5Y1V
	 ODB/L2272dHm/LTCNEuuGFXRwwodgXjfae9vO8OVfm0jJs6fYWQ1rKyV5llHVRECRqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796086040;
	bh=pj8wPgxwaptc4I/oPJSZk7872IYeZ29hHNhvMk68cAU=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jgTamWgj5i+NfPr0dWgaM9vQFERz8pog+r0VVu4XIRQat4P1M2CGLdfqFSbTeBVzc
	 WU7jKBc5YJ0ztAeRZCH0cC2H9aiu6y3P/5ffjamycBnVZp5ZAJn4ZilVGGwyMRVj4F
	 GIN6WUubzRKvSl5UwWTLiWndTy4ELtZ4bRhaLugDMGplhe+YcK9ZVYHotGHlaL7675
	 jUIoJgHN9sP6ZMN/skCb0h6Bd2aoceKbILMJYJzK6I+sqR0D0HicUbTv+B7eOcP1de
	 A4qbdgnMkDORtmf8Ap6/enxqOdva5UJYdvD+lmB3WMWfz0bqB0g6zsjFuQ+v4AJwSB
	 8Xb/9LxHHIKjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9717180F59;
	Tue,  1 Dec 2026 00:47:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8C84D373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E26240349
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 30w-BaWL74jk for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 00:47:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82DE74009D
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=d.haller@phytec.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=phytec.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=phytec.de header.i=@phytec.de header.a=rsa-sha256
 header.s=selector2 header.b=BhGCYwzI
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82DE74009D
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 00:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=phytec.de; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pj8wPgxwaptc4I/oPJSZk7872IYeZ29hHNhvMk68cAU=;
 b=BhGCYwzIfUt7rdi2fp8XogDdmWdEPj5tz/Z+NxTAhGi8TnyG3k0aX+P5LgrVNFygbx7Wh6tbrTQ8RxBa2yJ0HTL8jwXqP7IsWx50t/4zraA4RrrEu/Bp0GmKZT06NEuCNz1V2s6HlFaZS9xxmqwMP5SQVBimEVfHUfoNj7eTnr0PxyXCdIzybkbSLpF2FcvcgnNnG5llWkgKpG/BjBpmki2Pl72G3+yF/5cNjmDVNcpZaWCT8/y10FumF7dK57LxCn5Vq9Z+mWMLERkFlQW4iS4+2BepUOqStY/vpXDXiwOAS89kSQ40Xu3PlM3jmR7S+DLcCOzHaF+RhywTROCAjw==
Received: from AM8P191CA0003.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:21a::8)
 by AM9P195MB0869.EURP195.PROD.OUTLOOK.COM (2603:10a6:20b:1f4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 00:47:11 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:21a:cafe::88) by AM8P191CA0003.outlook.office365.com
 (2603:10a6:20b:21a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 00:47:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 91.26.50.189) smtp.mailfrom=phytec.de; dkim=none (message not signed)
 header.d=none;dmarc=fail action=quarantine header.from=phytec.de;
Received-SPF: Fail (protection.outlook.com: domain of phytec.de does not
 designate 91.26.50.189 as permitted sender) receiver=protection.outlook.com;
 client-ip=91.26.50.189; helo=Postix.phytec.de;
Received: from Postix.phytec.de (91.26.50.189) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 00:47:11 +0000
Received: from lws-haller-privat.phytec.de (172.25.39.212) by Postix.phytec.de
 (172.25.0.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 01:47:09 +0100
From: Dominik Haller <d.haller@phytec.de>
To: Dominik Haller <d.haller@phytec.de>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>
CC: <u-boot@lists.u-boot-project.org>, <upstream@lists.phytec.de>
Subject: [PATCH 3/6] arm: dts: k3-am68-phyboard-izar: Add bootph property to
 wkup_pmx2
Date: Mon, 30 Nov 2026 16:46:36 -0800
Message-ID: <20261201004644.381033-4-d.haller@phytec.de>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD7:EE_|AM9P195MB0869:EE_
X-MS-Office365-Filtering-Correlation-Id: 0dd382c4-8d69-4fd6-046d-08df4f44a29a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: oDLzDIzBNedNZuZEolwmntS9Cb6GRv6/h1/P9xc4sRhzGgmVjpt7VcHyoaQThfl34WGqkpJ1k/25Cc5wsH1GwOW2YSGRp4EFYp2ncCNPLMyfpLGm8UZhb+Brj7qUe3kUNKFwYW4yooMfcjIHn1ITEmAHZ4QLtR8umOg9jBvrMqylOpDnx0ju6jgFe8xEuEOiGWP0XTbgAB8KJ8wj4u7TfavLVPu5S8y3T+nOUwnk7yh8H8hCwVWW78+UJWl2ZTIGqtyG9jbaPyC9Zx4BFwFkf7AbrMKwdhRX1uUw8XXfjjDPyFXd1dHJjhQ5EUcxW2e6tI8nJQDoGStbTR2sBP906+2jsbqZ4k9b/9OuJ+D7t9MLFyflu6LVmCW/DgfeMi/Ew6ol9cWNA4PkuC9VDDBJWc2Y6vGLs5ZSM5ZBgUTrv53s2qtpPfN7B8i1r4pcouhTsPY2qD19oSz0jVygPBKQNJDUMsmR3aYKXbrqfGp0a+x/b/iHHAWDv/YKSAytp4xTgoBt/Vy1zT6QWgI1QKE/Jbzn8g3x1GFQQgsplWPCU1vlONpj7Ua1JUAWGf+JcAgZsOcKwqp8zUn/nqykE4GzkUkVkrJkMNkyZe81Va1z/CNTaze9w8jNdCcOs0TH0ZbKPwekDWKzJytK15cRo4js2+rLw8zbbADEtgnOhsaXjftppfng6VtAByFeuXPBl6dN9Dhr5BMabttIAkrZK99/XA==
X-Forefront-Antispam-Report: CIP:91.26.50.189; CTRY:DE; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:Postix.phytec.de; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wC5P5JkilxGkbR3NHUhzSFFMc+3I2omDzm4ayfQeupyBTLGhVy1IQ5cOpAmjnHy2UcQe28pPTRyJAcY2PZFzysyPT0LFIeHfImLpSsrzHVYlVo4x+xc0A5TshkWOOytakg0YaUD4Lpq43G3/cB2V60dXjLmULJjOHaxrNqBiU0suF2X5OeAOsyrbGBZEE1M7aKXM8r0SVDi7pKBpXYXjkuUZ89BHd00QcsvXRSVlnbG7fil2bB7WjHheSpIewhUk81pNzV3lqi05vjDWpEc/2SZsW3lMjl8FIvgabXpXSnz49fW+2ms2jGUNCLPARfLYxYR1EW54m805E1BmmtWE57kUnbHs9nFnW6rveMLzR7ozO4kSosBwSCn1EzkdEqmGxvb1H/IT8x7QhY+1EcwjJKXZj4HQTqMhe9g9P0xDPdzPXAfyIRDdB0YunVPG+llw
X-OriginatorOrg: phytec.de
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 00:47:11.3841 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dd382c4-8d69-4fd6-046d-08df4f44a29a
X-MS-Exchange-CrossTenant-Id: e609157c-80e2-446d-9be3-9c99c2399d29
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e609157c-80e2-446d-9be3-9c99c2399d29; Ip=[91.26.50.189];
 Helo=[Postix.phytec.de]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P195MB0869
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bootph-all to wkup_pmx2 so the wkup_i2c0 pins can be configured for
the eeprom readout.

Signed-off-by: Dominik Haller <d.haller@phytec.de>
---
 arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi b/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
index 503ed69d123f..37556533358e 100644
--- a/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
+++ b/arch/arm/dts/k3-am68-phyboard-izar-u-boot.dtsi
@@ -9,6 +9,7 @@
 #include "k3-am68-phycore-som-binman.dtsi"
 
 &wkup_pmx2 {
+	bootph-all;
 	mcu_i2c0_pins_default: mcu-i2c0-default-pins {
 		pinctrl-single,pins = <
 			J721S2_WKUP_IOPAD(0x0a0, PIN_INPUT, 0) /* (G24) MCU_I2C0_SCL */
-- 
2.43.0

