Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7A2606A33C
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XreHaCO+;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ln6sVCdB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EED4280D21;
	Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FmAIX4xQdNKe; Tue,  1 Dec 2026 14:49:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D875D80FA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136599;
	b=HJNrcdbr85uDH5bkkKfwvBcemJUTf0b4vTky0VWuWmPHdcm4zCqvWinqmkR8wrediJ+N
	 brtOY/zemzuWJ6y6PECB5mStklPzzi9Zpm49OLkB1unL1ZBxsCNS9WaYmdim4qGqNBOps
	 bGM8wX7rHUMb7OckKtDARTcxFslg/MVFxTw16hdoSE/sLWjKUal4IoPBZWIA0ftfhy6u2
	 xYI8XrEiLkHcnL69r0nbxM5pytmhcxD9JEgChiSVdSyEMm7dKygDDRHHkkDpfg70DbeE0
	 w8WyMFadbYfugaHEYSO0b9MD5BIY28Uc4zI1JIUi2iaSXSBg1fPhLfZDBDpxIqXF0mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136599;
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
	bh=eNfhHcp/DufmgCLxE421zAEvEWT8FmoYRq60NLnyscY=;
	b=IPXgA8UTGL5XvcNLrl1W44XHRuevan51A1yyfA1OmLH9bvKqf0YpfshLoYsAOkJj/N1r
	 ALO3XBddTQkAKXD44yluc4G7FrseltO2A4PPaXdrCD7zi1oY6XNj+ohlEEoxaYqahPpk8
	 Z07O+OM6FAECOLed01NPkf7KtU7YTpv1T3mvzv05Z1TN/QQFyOdiGgKFlpobite5xX/1B
	 tgSZ8i5fcT08w3m/vlapBXpuZbEhghHfQu4ciNrrkzFZVPD+8vFGcDImbQsvHPc1n824z
	 W7MVXzpOFqZ4DnSwxngw1BZRp6ACezNIiOIsCqWwyfqIR83ahr2ZVDbbJ1VKcwIdXiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796136599;
	bh=eNfhHcp/DufmgCLxE421zAEvEWT8FmoYRq60NLnyscY=;
	h=From:Date:Subject:References:In-Reply-To:To:CC:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XreHaCO+zO27Km5579JL1of6FfNMVBehzi4fFWR3iadv4dgYM9aKa2+e6+AjygSVr
	 mtIdWVPm5qdlSF1tpVHRZa5e0Awam++gVNubgjG2fnwDB43c8ynU1gmhyPSo9yk2LI
	 lXm9mN4k5eT9u8p9r91RkKYaiXS+GhTGzWFMJVHKNsKQYyxgjiYujC37K2GHHU7P/h
	 eymbl9K2HooV3yUxmtpZ7oJrrCcXxrP0E9T4p/KWWB34vt1n2m/WOI3bIcyFEwUkj5
	 L2BpvKco8fsKIiZv/WYlxq4VtsiC4sr7e2WAOZcnsbp0lrRzgQ8mSh4tftxTddQNlM
	 1rYHHi1EwWI6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D875D80FA9;
	Tue,  1 Dec 2026 14:49:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 725C1325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5854D406C8
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TPr5T3mV144C for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:49:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61058405BF
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=ln6sVCdB
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 61058405BF
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eNfhHcp/DufmgCLxE421zAEvEWT8FmoYRq60NLnyscY=;
 b=ln6sVCdBcLslVVltM1blTUmY50zd3/Yxr0K6GxKBW4f9aFbmrhgi2cvz3XMVD+WvWf+qqfexmW2Su8gqYWO/0IlWOY11RUS5N7it7bYW/7aWgT9fuXMoBSaqpaHbI9uGG65HjbBn3GFBorr4JXKao/J1b2yFLZSGPBI6oJXXq3l1OvY7FBxJ595fQhCbQoGcOjFEL/p+tzvydtkdsnWbtwF0JN6g9Q3ihWltwhUdFcviFX4Q1tDExD1FCt5x0kM2XCZpowZ2xe+9akxF+HRPKv8FuF2NCwShZg4cAYittlXfbue6SyAfPJu3omUyKqtQiP4gyNUNKeplAUu9zYK8qg==
Received: from DUZPR01CA0252.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::22) by PAWPR10MB016675.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:4de::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.4; Tue, 1 Dec 2026
 14:49:51 +0000
Received: from DU2PEPF00028D01.eurprd03.prod.outlook.com
 (2603:10a6:10:4b5:cafe::19) by DUZPR01CA0252.outlook.office365.com
 (2603:10a6:10:4b5::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:49:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DU2PEPF00028D01.mail.protection.outlook.com (10.167.242.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 14:49:50 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:50:54 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 15:49:48 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 15:49:46 +0100
Subject: [PATCH 2/3] clk: stm32: Replace dev_err() message in
 clk_stm32_resolve_clk_name()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_clock_update-v1-2-a81cd2bfbb77@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D01:EE_|PAWPR10MB016675:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b80d01e-9d22-4c22-1bab-08df4fba5a79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|22082099003|18002099003|261102123227099003|261009223027099003|10067099003|56012099006|261021121427099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: AfSCO947py3MdjzOiqhfOFJw4aFYsCYT4kfy/hdM83D6zgpmKysB+xfZfuN+2Tsa8uxwiX02KHz6iVRbxioPMDUcFvBIbrIhiFEkISlR3aSU75zBiy4zaW6AQZohQ/mI+Px1gMPaFfU9rgizyRoQooN6h16Cie3NExC/OGEJ1WCcyOZWZ6g6MqiDT1Gb1X5M+6xdti1myUMql3zJO3cXJUnY0X80Osi4t7/gWd8VW6kWrORiPkY6NgeYYVygiZbdw4hxAxYpdOIGq4jqr7sz2S/zhYur244LxyNIXMdRK5VfF0BSavYmrm3+nE1V+5eJtehERuhCLqkRE5x3Vl6k8mdkDKj1Y714WUqcp9I/LYDnaqw6IuVzRPJ4oQNBRekdILvD11vuTtWMSRvv7Ojw9vY28BMqox7IyBDAC8fXFwxWZXkjuALApNNG+KZTgs8fcwk9VE6U+EgAWKnV1u7y3gSj3Z+hKBgO/6oN+EU1aQ1ku5DMArAKTGbxABp+/Gu/1UvJdFP3zbVKOjNTQtb/OtqUm04vX3CSxt/H5vYBhClPk+8Bgf5KzQsxiWMuq+W/3dn0qX03ImuWhVYpQ4WqgV2hyWInhXIchcJn6Sbxz6nh/50sq+dJ7sYv2xoVSs6KTQFbZ/4JSHrAvzNfFk/spltpdQoLBf47t40CoDsK9nFlLqe9Fe2ya8OObPN9N0BwzvhGi7aXkWC8hop4KfK0pw==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(22082099003)(18002099003)(261102123227099003)(261009223027099003)(10067099003)(56012099006)(261021121427099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jfzWBHQvXPXirslgkp2YOxu7B+X1g5z98gxJp6VmkBxJSDLdDBwMJ9/a+8hENhLgZSVYnpT3sTVgPiRvkJa+bGf58r+r4iNW5mbmsNZriGd14WBHaBKyge+JpLu5IgYJTNxRDDB1wSoEg1JxiFeWMeDROi0kIJr/vqr0txhx9vzlCXdBynKWv5P339wpleW2IGVLCs35RFUaMvIojeGciOyjXA21AMePn8Q+leiFBMDcVNabq4+vAsvPoqp8TNPZdYKvvGCao0VQn4kzOpJr4ABCU3tsnRybpUGBefDxOSvQ/As3qE/28VNv9Dzv3ERcI9lXv1Z53HP6ZbTKd+wWOiaX5BrID9btUaq4ZEr/DN85JGYzMU8sapM4OdIQA0SxhTU2kns1mK8EqB+FaJQR5KYOhFLxd1JWZxTZK/5Zlm4wrip1oIXVD6OPwlZdTIA6
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:49:50.9119 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b80d01e-9d22-4c22-1bab-08df4fba5a79
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D01.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB016675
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

Due to the particular case of DSI_TXBYTE which is not a SCMI clock and
not declared in rcc node into SoC dtsi files, the phandle associated
to DSI_TXBYTE is set to 0 in rcc node which cause
dev_read_phandle_with_args() to return an error.

Replace dev_err() by dev_dbg() in clk_stm32_resolve_clk_name().
Add the clock index in dev_dbg() message.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/clk/stm32/clk-stm32-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/stm32/clk-stm32-core.c b/drivers/clk/stm32/clk-stm32-core.c
index cd6bdee5412..76f8b1461b3 100644
--- a/drivers/clk/stm32/clk-stm32-core.c
+++ b/drivers/clk/stm32/clk-stm32-core.c
@@ -69,8 +69,8 @@ static int clk_stm32_resolve_clk_name(struct udevice *dev, int idx, const char *
 
 	ret = dev_read_phandle_with_args(dev, "clocks", "#clock-cells", 0, idx, &args);
 	if (ret) {
-		dev_err(dev, "%s: dev_read_phandle_with_args failed: err=%d\n",
-			__func__, ret);
+		dev_dbg(dev, "%s: dev_read_phandle_with_args failed with idx %d: err=%d\n",
+			__func__, idx, ret);
 		return ret;
 	}
 

-- 
2.43.0

