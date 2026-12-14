Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6782C606A336
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sUzBHvkn;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=EYE8BUwj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E89D680DD7;
	Mon, 14 Dec 2026 15:32:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uZbJOlYul_uF; Mon, 14 Dec 2026 15:32:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2FF3780D0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797262359;
	b=ryIglTY+rMh/jjo+xniomf9pdQ9tJuqwC54Qu/GxzLJHxfkmfaJNeS8taKzDMkJZvt1x
	 gOAp8PNdANxzL2SMGoG1YKYBIs/x94hEP5IN0DvVds15UccSuBTqJzZuxL3/PMGFuSgi7
	 x1yfmUQzGs4xi0N6D+l5L6gphR3zL5xyViiW2yLcPP3AOjBVBPN1DhYVSw60q4KSgpTZt
	 3PngPjiqsMxhKB1wJRtQyRe9P5JjHJAt4oeOcvKI0qNHdITHFxIhC8IAQ5wy0WXCX5Gsy
	 0iCIi1rTa0+7/vR0zzKEF6378T7LaSi4Sh0SGeqoS9Y9GNIPSdD8T+cbm9eftc+Nwtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797262359;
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
	bh=E+B7pNj4uFBnjxmmgrejoVUz4jlZfef76e3OlYb6a5w=;
	b=AJCilfB+lVYEDdND3gcUIG0NA+rKuXOCL9fg27LI3fpdQhQFwhvHIUPhpgDrJSXbD24F
	 ZtNUdzM69Yt1xW5suVW2EwJDdxpHNZtswZDGaX2CSBSXl9T6GKvYUuydV/pQDS/35Wjb0
	 i92NQEUBHYSs7ivK80KLp1du0Y3FIRtD5/6WxgQy4SHeDtXt1lonLxya1GcSjdNhIlPIv
	 SaFpfrlfDWQn4vUQkg6ulDEjubVdqPvHgiBYtU7HYB5I9j+6Fj5GxbPDajVxgjoCJwKRu
	 GR8hb2lqHFgGUa0d4qwiKqf+UirEH38ywkWNY4LQbPcKFKYl3HdjBtNKiDzzj7+E6PA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797262359;
	bh=E+B7pNj4uFBnjxmmgrejoVUz4jlZfef76e3OlYb6a5w=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sUzBHvknEM0hIQ8NsWZCmgyXnuVXuZk4Y82sCLqxYmSqDIOPVORN/Md1dGYtzOGNI
	 BF53gAumBGRPQKHzM8+YDLhMWlQRGEJxPchzxtmHk7Pu8eO3EvC55pmqoAAP4j6gxi
	 scwIy+4mXG3exu7Lfp3waMBCjh4YgsAEAYEFTJgU8d1FHeV6Wav8NzPLiMGW3HUr0g
	 cbcKUAHfBDu4sB3hksrnaOIPqcQxj+/+TJihDpnkfsq6GJB2DSWuk17HVOBd0hCMpZ
	 gUcvhB5EmGT4iyI217ZkFo3al8vpMnRzbSGPFcprBoVVe6JYgvU5UTGHrXF0Oldf+t
	 DYEb27QKzM1gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2FF3780D0F;
	Mon, 14 Dec 2026 15:32:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 323BE2DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:32:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2369240663
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:32:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7i-n3oFRlf_v for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:32:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C910E40662
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=patrice.chotard@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=EYE8BUwj
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C910E40662
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E+B7pNj4uFBnjxmmgrejoVUz4jlZfef76e3OlYb6a5w=;
 b=EYE8BUwjiwesERBocBzzIcSHTBa1twoPLQ16jD5ZYWcpqikjS3o+Lm83IWBcaKCSEYS+uZ5jcNJXDexkN9oy3JByO0+Xs+vzudSILwgnJDT0K791Boni3p2Ea05zpyQReqLcxKKm/wKg6Yw2dto+GoWGXcczaqQTgqS0mff6VwXNVPcW7zOLivIJdiRL5mZ1bTYdWgKlev+40Hqu6mXE5AE1sJpUd7IogzJN+5X0S/mcU895ZtYDhqbq0IwbJK/+qchjEFFZL//j31s/Cbfhht5zO6rNRj1KNajLT7zimA5JQJUiDu5C/M1Li2hq0YJIbTQHN6Nmyzb7oNyB+9ku7A==
Received: from AS9P309CA0020.EURP309.PROD.OUTLOOK.COM (2603:10a6:20b:45d::25)
 by PAXPR10MB5406.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:286::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.7; Mon, 14 Dec
 2026 15:32:31 +0000
Received: from AM1PEPF000C1AD9.eurprd02.prod.outlook.com
 (2603:10a6:20b:45d:cafe::96) by AS9P309CA0020.outlook.office365.com
 (2603:10a6:20b:45d::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 15:32:31 +0000
X-MS-Exchange-Authentication-Results: spf=fail (sender IP is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=oreject header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1AD9.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:32:29 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:32:44 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 16:31:21 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 14 Dec 2026 16:31:19 +0100
Subject: [PATCH] serial: stm32: use STM32_USART_FIFO_TMO_US define
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261214-upstream_serial-stm32_fixes-v1-1-1ed0753cdc1a@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAMYLIGsC/yXMWwqDMBCF4a3IPDdgJqLVrZQi0Yx2Sr2QiUUQ9
 27Ux5/D+TYQ8kwCVbKBpz8LT2MM/Uig/dixJ8UuNmCKuUadqWWW4MkO9Xm0PyVhMFh3vJKorMD
 06cqyMM5AFGZP1xCB1/tuWZovteEkYd8PIDvZv38AAAA=
X-Change-ID: 20261214-upstream_serial-stm32_fixes-47208d9973d3
To: <uboot-stm32@st-md-mailman.stormreply.com>,
 <u-boot@lists.u-boot-project.org>
CC: Patrick Delaunay <patrick.delaunay@foss.st.com>, Tom Rini
 <trini@konsulko.com>, Valentin Caron <valentin.caron@foss.st.com>, "Patrice
 Chotard" <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD9:EE_|PAXPR10MB5406:EE_
X-MS-Office365-Filtering-Correlation-Id: 86d11e24-5d49-4211-60be-08df59f77706
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: E4Cpvbu9H9eY1+UVcx0fIMvIrooxgkurALVAkI79rcg3fBPgqoIwV5D/yuBgVltkNzSTcEHjVUKSFdS/S/AcpbMYeu/rXNuwBr9OOi6jWHZEDgEDczWPk+Kt1t4jE82yDKN7hcU4QH1w+LcpgPhhAmco/UhztQQAR3P6eVmfi2wsdQHndUEjYEUdokS3ndvkkgUVDSXr1t5jj9LU3h90nzzoYh1AwAHFQaR3Q2N1zqSaXKf3Ll/0R09H1S+ZLTNAav8abbPrFqE3YoxQiUC+7z5fK1u3q6BOLqLYx4JKKQCj8uYKyz5DDAzw1m+/uQ+i3ASeoCXDqkerdIk3L/57M/Ww47Pv2UKaDojYRqPK4Ez++vGPWlCC3Z62VFGOWXmEuA6kVkYrlOHIZQZSwRO67gaSRp9M/Iq17kgYqR2o4cmVg4FR6PdhTgbD/SdZThaax/pO8UnELl8eoI8z1Win0Co5mXYNLel/PXjyAi4fZMtdnM/BIww5cTBWC0p3ex46TaUgElW8ct+hta8GhWPyOCqVt5vJF8Vf2r+2P+NkYqK5y37fEzgy88QBaoFKLLQmlbwSdZSc61e51NknK0s22NYKj8YMSlCH8s76w9Q4agCaCmqy50vPKwx6J5y1dUVSaGSRzK4RTFF2RgYw1+lXMmuKFeLihs8oO6n+eg1267X2ZBx1KwrzHT/ylSm1eN1GRjTSMLzz7ubj2ZuE1EN9zg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: agHo5cvlUbc6FLUnOViYoAEbcEsBXjKHyq8mIDqFYpCSSYQEaGz6/vLLWphoNq+jjzLcDUOT0hiW0yAvZ79VwVoXKrz3xRIMpdNIVxwHTKKnj1xsGXG5n+fg0rf8ZwP7zGdLrPHKpPP2aPresgAwlWuIMr9SgRwYptatYP/JJtxfuJ1OeXnaN+2ajp36Wa3Q9eqYISFF/6xwP2nJyCbQBncxw6scz1Ovb4aK6wYy5Sno+RAx+2l6Kxdc3/8HfSmlHHSyhU1aoI/Mlhz2XZD6HBD2VmD2eDZydaIlRLQwvL0YTancmy2mE5TUEa3tZcXV0FdMT2R8KJlm2ruzN5YZzuJ1ji50PbXWWTUw83PPWXVSVR2v7d6EDax2t9NQoiafr9iti7OGV/DI8XscjezGgsyszGJyF/6AJqXOatRtkHRJjNdfwCwiqlO+q9EG3809
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:32:29.5837 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 86d11e24-5d49-4211-60be-08df59f77706
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR10MB5406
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

From: Valentin Caron <valentin.caron@foss.st.com>

Replace hard coded value by STM32_USART_FIFO_TMO_US define

To compute STM32_USART_FIFO_TMO_US, use the worst case
(STM32MP2 UART FIFO size is 64 bytes long versus 16 bytes
for STM32MP1).

Signed-off-by: Valentin Caron <valentin.caron@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/serial/serial_stm32.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/serial/serial_stm32.c b/drivers/serial/serial_stm32.c
index 1675a9cb9d1..a87414a43a1 100644
--- a/drivers/serial/serial_stm32.c
+++ b/drivers/serial/serial_stm32.c
@@ -29,6 +29,9 @@
  */
 #define ONE_BYTE_B115200_US		87
 
+/* This is used to compute a timeout, take the worst possible case: STM32MP2 */
+#define STM32_USART_FIFO_TMO_US		(64 * ONE_BYTE_B115200_US)
+
 static void _stm32_serial_setbrg(void __iomem *base,
 				 struct stm32_uart_info *uart_info,
 				 u32 clock_rate,
@@ -216,8 +219,8 @@ static int stm32_serial_probe(struct udevice *dev)
 	 * before uart initialization, wait for TC bit (Transmission Complete)
 	 * in case there is still chars from previous bootstage to transmit
 	 */
-	ret = read_poll_timeout(readl, isr, isr & USART_ISR_TC, 50,
-				16 * ONE_BYTE_B115200_US, plat->base + ISR_OFFSET(stm32f4));
+	ret = read_poll_timeout(readl, isr, isr & USART_ISR_TC, 50, STM32_USART_FIFO_TMO_US,
+				plat->base + ISR_OFFSET(stm32f4));
 	if (ret)
 		dev_dbg(dev, "FIFO not empty, some character can be lost (%d)\n", ret);
 

---
base-commit: 564eafd8c7fb404c9f1efffcff3e84e2b97dfc03
change-id: 20261214-upstream_serial-stm32_fixes-47208d9973d3

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

