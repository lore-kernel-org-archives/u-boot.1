Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EF8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 10:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EFnG/OIp;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=If84ARlY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A88760EAA;
	Thu, 17 Dec 2026 10:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UBJ_D_qL1oOQ; Thu, 17 Dec 2026 10:08:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89DE960B72
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797502118;
	b=myQTIyd+Fth38C5K6tEXYL6eeLNJxZe233gRUslHZBJU0Y9Tp5vDF29VgSRrT2KoKvXG
	 wZ0HSCJN9LZxYgGyJpX19eihnqzkJaZLxcND6eok0kqVvYyzs+lb90aF1TLi5bPaculjy
	 zzSNZjTa6621R8IX0Z5GeU3pBQ8P06MxsrzjBZbZuWWZsYbtU5mU2t5mKvYVhymRxlpMR
	 t+3kqcy97UEtHQEej1m6+mc/KR61ODAH3gIhrylNE15w68CEeFAk04p0nyufXP4NCEm/P
	 HLwBloiQYEYYZoCDrAmzQ+tX/RavIfInG3q5X4HtBspT3D7NLsMpEITtL6mzSuuDt5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797502118;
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
	bh=UIjQhynEsb3CalPBntZz0mQ7aYWv+zmzIk1eNbpfUh4=;
	b=NzeM/62mhG50FyKx80emZVIFIdY0AhhGN6WmLQP2IaG7F4hcvEglcoaTQkdnKJM4nyWI
	 wZE60ONiU+JFUiL0gdJykNXKlRfmMsIbjYukdcVwXK6J63YN0NdEwpbnwrze4SBDdQbzT
	 e23sEZ9wmX3rIZZ4nSaH4CPosqbPUKlu2jiQ9AQZyrINI4biqhM3jRBnBuLDGE7xggcrt
	 lO7O+tDcYtfJDq0zL7aK7FodNIPcaGrSZoYqMuTujxzlCXAEuTgapgdxJgF5PPIYmJGY0
	 AZbaU7l320a3d8nnvWAASNHWdiis+4p+gVThqZDb08/dxu8ta33k5bDO3OkwBoH73TQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797502118;
	bh=UIjQhynEsb3CalPBntZz0mQ7aYWv+zmzIk1eNbpfUh4=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EFnG/OIpeV3ZYgqPOUkdVUb25qUjdg6BXmSUZrizpLcnR+32BqnwFbr6P0ieVJjZ5
	 FgStH5783c7PX52A7aHitvudrGxU9SRC2RV+NdvHeMXNo8buwV7BS3CyT+CwLv1oEz
	 BcBYZXAln1fz6z0skJtb2/qo32t/aL9jw9tT8f5mkdNn+/heDOg2LY3U6rOn+qzwyz
	 XjVzUjM4SghPhfi8TKtVV3xIV2L71dObmSWLnnw31jzDKnzYBOuC0AjqJyrLyy50np
	 TkjGGpxnisCWq8RsaW0cmiayZazwFizWey3xWEMfk7EkRZR8Xc3VM+WJv/72jCbFZR
	 wHzgAFuD5XUmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89DE960B72;
	Thu, 17 Dec 2026 10:08:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E3C10D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:08:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C9B2440BA1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:08:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C-fxeCstcjXx for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:08:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4DAA740B9B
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
 header.s=selector2 header.b=If84ARlY
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4DAA740B9B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UIjQhynEsb3CalPBntZz0mQ7aYWv+zmzIk1eNbpfUh4=;
 b=If84ARlYYhErSaJ3Ik7+xSaUROLn3ZMgjxfVTz97D9yqhn1iowCprVpL0FycvFa6kOe4W6kq8WKKzAN3FN/lkNVb+kcsxU9H8FwV2i94WBhgB15PBbay/1mryFUIKtflgxqRYrJZJetBP/8JAK9QvLJLAFtjXIUQ+vYhWQbqKF77loznvrj8BWg8jrKFBf3x5PWE7Ls5NbAq7HiFYgttGONpdaNwSHOwOqYs9QMoFVOX4usQDHow/dC8IaG6hHo1CoF9S4dlNtoT8zj91EeolKghlxqtf6nTdWfhKQrgfeYesdvP9tManDHVo1UcPXRY89iVs2uT/NWvVI1UxryGQQ==
Received: from PR1P264CA0018.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:19e::23)
 by VE1PR10MB3919.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:16f::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:08:29 +0000
Received: from MI3PEPF0000848A.eurprd02.prod.outlook.com
 (2603:10a6:102:19e:cafe::1b) by PR1P264CA0018.outlook.office365.com
 (2603:10a6:102:19e::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 10:08:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000848A.mail.protection.outlook.com (10.167.240.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 10:08:28 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 11:09:45 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 11:08:21 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Thu, 17 Dec 2026 11:08:20 +0100
Subject: [PATCH] dm: pwm: Check if duty_ns is lower than period_ns
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-upstream_pwm_fix-v1-1-4e414107845b@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAJO0I2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3dKC4pKi1MTc+ILy3Pi0zArdxCTLRMtEQ1MjE0MzJaC2gqJUoDD
 YyOhYCL+4NCkrNbkEZI5SbS0AkjLSRXQAAAA=
X-Change-ID: 20261217-upstream_pwm_fix-ab9a9a152416
To: <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Cheick Traore <cheick.traore@foss.st.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848A:EE_|VE1PR10MB3919:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f08e45b-efbf-4417-84c8-08df5c25b280
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|1800799024|82310400026|18002099003|10067099003|261022075727099003|261009223027099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: bzhFh6TC5zx6L57ZPPQfotIdfGR7fcdqwPd5W4ms7DUZTKN/yV5KJf79Z0qyad7VrHej3kGWkBoH90dM5Sypl7SI06rc7U00Z8fDcuIKyaWsIWMcaqjx/np9PnmhW+gdWySV7jp/B8PoA2LedO+I9Pf8wAMgZ2fDunVhzHpIM1Y5CjjTNfeT2QfsagehzpgWsTnw0TNEqlUpG+JAGilOgcz2TfA/cYZgQC1mZteRHl6ot3kiL8xh1pnzpaDPjjo0FFKJzTj6egGzIA5vj9CppaVd670pZH8htPBJvOHYk/tvH9ZJoFOirm/27VlO6DxHIgewYHG1pP0u7w1ITrov6RHWTYMZu6zOYc1DunhVFkrmovAN0kczebxfr190OxvHe8wGw2tQHVi5JEkuDfMZTPDi+mpb8VRGV1vznd5xIuMOQsZ/0XzjLVV610kIWwjTc7M9+p14UtZ7vevAFcoqhsV3LeEHKA0rvaKzG6J4FqqxF3mHSqo64I9RDCE+eFNd2Iq5yHknaRUQvWRpLhfP+IwR7H5QuhSeSUw8YF2XuBRlI/WVf9g1bpE7engWcCf7nXRuLkOcYcBoPXcV6aan9kVzn/f2S8EUD4FRhK89wceB1jxwuVvY52DK4wb6cs5DgUFMERMJuF5T8HTAFH1Xqdu8jVmr0nfbPbc7wu3YKrIdIsVhRTIES1R3oHbl2/V4thWmpFkl43HrdR9QK7jrgg==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(1800799024)(82310400026)(18002099003)(10067099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /RxYZzq6xYQNe8/laziTTizUvn5589+OKBK0FCdybFTEq3jp+4EVZU9C8EMjUsYaSZXSABAkDItwr6jQ3bvJNW//OYo0BfqoD5M9dEfUAMuv81hHAsJoLmFBiSMCPwjr3W5ptRxX6tviYbbCj7IF5T9bL9GLG6EasdxzaompprcN08NG/07CA+/4ZQz+vVQdQwfQzoSppDi1wQ/qoRaULuAdqwtvVRszn5UuHfjZPesUyCNiGqnddSdTRscAmZdAitD5pEc0AVFka5hfTfhFKtJFBO0n/iXyttHjfb7H2db20VdJas51m1vFrSzySmYy5JvLRo+cw27jiYxdgVn60j4DqFGobatpGSLizOq1IcwVegSXmHlvZyUWwjHOEbzds+pjG4g2PdIX2/4m82rJ3vHEtN/W0LDWX8f5RSnd2Y9LC7ALw1QnuulcN4K2Ruhg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:08:28.7797 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f08e45b-efbf-4417-84c8-08df5c25b280
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB3919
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

From: Cheick Traore <cheick.traore@foss.st.com>

It was possible to provide a duty_ns greater than period_ns to
"pwm config" command. The framework must check the values before
providing them to drivers.

Signed-off-by: Cheick Traore <cheick.traore@foss.st.com>
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/pwm/pwm-uclass.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pwm/pwm-uclass.c b/drivers/pwm/pwm-uclass.c
index 6543db1d623..b4491f7dcd4 100644
--- a/drivers/pwm/pwm-uclass.c
+++ b/drivers/pwm/pwm-uclass.c
@@ -27,6 +27,9 @@ int pwm_set_config(struct udevice *dev, uint channel, uint period_ns,
 	if (!ops->set_config)
 		return -ENOSYS;
 
+	if (duty_ns > period_ns)
+		return -EINVAL;
+
 	return ops->set_config(dev, channel, period_ns, duty_ns);
 }
 

---
base-commit: 712d0bbff4b2207016df51e061209bb59ebbf5e1
change-id: 20261217-upstream_pwm_fix-ab9a9a152416

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

