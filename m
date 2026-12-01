Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7F0606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 16:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kWIPLLKq;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=WNlF2yiO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D29C660A80;
	Tue,  1 Dec 2026 16:44:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o3-t7KzcBv34; Tue,  1 Dec 2026 16:44:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CAAB66081A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796143486;
	b=TTC4Hcfeum3p79PJPWvBu5lqButi2WE+V4SU5dl1wy3/csw1OdBg4otmVNZ7PuV5PCKN
	 udEj5M141AdaZsneFv+CvM/Bww7A3RU/ib3bMDrcmO5N1Fh5itDgDfxqFcHrRv0+a/xdP
	 a1bUd4ykv2s4Ve6ptSnu4qkxjbfuFVcT3S1Al0GYwV77tENWvDT6nf2lRpSEkaepYFjZH
	 r9phcrzrWSQ+IwoKmCBEn95LAX3taG0YQV9SeB7/dDPpgiUBvGFru6SkawRhfxpjhU7cz
	 vp23ulz4cIWbzSUOXb3ztNC26DyvQLnGl2rF4MTFjgdCc+yiQNhgXT5oCgqT0me6MxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796143486;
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
	bh=Ay/7y2Ebj72uMnt8RbvT43OXkM23JTSb53SSiOP5Hc0=;
	b=Pz1ahgxcoo7b8fZsrjWSqq9/gz7fbq8uYL6M/vcliOgPGjeCtYcfHTf120DWjs4GffZ6
	 73ibwexpHnkhldUmAEh4POHAF3ga+WPm3wcVPK4g+yOvQJiYYk+4tWOrWfreA/Pv+Pord
	 zFyZL0r+2ZPn/fSBwRsiCK1IaiK/TtsIyMCpFQKAEm8QKpr1MBMPiafEb5PSW3AZGOhFE
	 3x39DC+A0qnc+ZoXcF0cdg7xeWBg5H6pfwcNsWQAJKNJZ+Ks+kJDqTMpV5gKMtO6uCMo3
	 kPvQKXBeDGtYs9jxNRJZNXgdZqydUfWb3y7ghb9X+DyDmFCrJwxYJmTvIaIds7ckgBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796143485;
	bh=Ay/7y2Ebj72uMnt8RbvT43OXkM23JTSb53SSiOP5Hc0=;
	h=From:Date:Subject:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kWIPLLKqg/RelmJ9Wye9whzSfbeM/w9u21tX+H5sK7wOIYsFuAIjqYDgoGCAuUPrS
	 Bi/1l31QUH/lTl4DRjX8gUjG49ZnplL2BU7skuLQx7qRRT2M2oaNwMOJhXZLVl1boA
	 vSU8yMBNmLjT3v9WLdCZQEcnum9kFDDpW76Lzp7C636XWskI07hxK6hjd7b9xvj9sA
	 T96kYtwg1r6zOWj8Edowj6ERqpzYyt5BqL1FYy21GXbtvR9GTA3FGqDla+noqr6n8m
	 JfdJWJDFHHgTfunydZZBJrkcMGq1t4pEp2Hd/pn/3xOpq5jEixd4UkUFuZWyY8NYTl
	 B3vws0o6TziFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CAAB66081A;
	Tue,  1 Dec 2026 16:44:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C03D49E
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:44:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2DBC64047B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WfkfXcmRn6O for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 16:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EFAFE40435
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
 header.s=selector2 header.b=WNlF2yiO
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EFAFE40435
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 16:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ay/7y2Ebj72uMnt8RbvT43OXkM23JTSb53SSiOP5Hc0=;
 b=WNlF2yiOpj5Y1QzFSWL7jsLvMoh6mM02YdJvJ++1JfWvJ1iqwUC0ZYl0YkO3zvJflF7yhbzx8lcA52GsPiki1/WEgbFo8kE3mfoZ6X+sUfqWgrjR4r9VyOLFlQApApvXnrEJ78wlJlmZIIpuVxkfD9SRm5pjr3Fxyj+iHWoq9IeKWqr1SlIYImziAxPknyiiKUF6Jh2rIIfxOeaH1zD8GiZecNckmDP7JDfeFKMaAQRWQp7G2ISzaLJx4WI40eYXVz5PxKNjBc9tSA0hpvDz4lFh/GqSKF2zBsPLnBCL3lkGEm3kHyHuPk7gL9qmhXxdR2CelIIXu7eq4Xj/iMUaLg==
Received: from AM0PR02CA0121.eurprd02.prod.outlook.com (2603:10a6:20b:28c::18)
 by GV2PR10MB7464.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:e2::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:44:36 +0000
Received: from AM2PEPF00070CF6.eurprd02.prod.outlook.com
 (2603:10a6:20b:28c::4) by AM0PR02CA0121.outlook.office365.com
 (2603:10a6:20b:28c::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 16:44:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM2PEPF00070CF6.mail.protection.outlook.com (10.167.242.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:44:35 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:45:54 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:44:35 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 1 Dec 2026 17:44:31 +0100
Subject: [PATCH] fastboot: improve the oem format command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-upstream_fastboot_update-v1-1-8d5d17f7100d@foss.st.com>
X-B4-Tracking: v=1; b=H4sIAG75DmsC/yXMQQrCMBBA0auUWRvIxFbUq4iUNJ3qCDYhMxGh9
 O5NdfkW/y8glJkErs0CmT4sHOcKPDQQnn5+kOGxGpx1J3QWTUmimfy7n7zoEKP2JY1eyYT2jK6
 zeGmPHdQ8ZZr4+1vf7n9LGV4UdP/Bum5EFJl0fAAAAA==
X-Change-ID: 20261201-upstream_fastboot_update-c48125019435
To: Guillaume La Roque <glaroque@baylibre.com>,
 <u-boot@lists.u-boot-project.org>
CC: Mattijs Korpershoek <mkorpershoek@kernel.org>, Tom Rini
 <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>, Igor Opaniuk
 <igor.opaniuk@oss.qualcomm.com>, Patrick Delaunay
 <patrick.delaunay@foss.st.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF6:EE_|GV2PR10MB7464:EE_
X-MS-Office365-Filtering-Correlation-Id: fa4ea39e-998e-4c1b-269e-08df4fca6211
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: JZpGFgOuSwa7NrW5KBgCHXRtyauSBzyqq7j2Sbb6FpJH0vWd2PoPIB93LjCEGfOzkGWsi8NGHZolNTC6HnybXZRiWO4jfXoEN1roKaCzvSdAX7QQJVxSpoQFydY9uVLhuFYmDDMeKi9hFDiIZZK64xUIfL/OLk9H/W2TgGvlFkFn+W9j3xkvpqv5xWJAVGtfTgBYtFkjur54ZY7CT0bjKoDPltSP62PdfIBFyM9d6AsCwocD913qZbt2KiUNDgeI15neEEh2A6nXKDUN7zJN3Q/rWwigLewdNjN/P0WoHFTx6FShsRAFP+7oy8NRct61PYhA/S3QwnXMhL33Uech05sN/v2dpY0BbhBgqb4NygwMKeuqhJ2b/G1vU9TTqSm6FNl3IhgYfDe6eT6RtR389TJA8+f8uJykRcVzNwLPTUwqIuHpQfCET0tlbpVS63t48cwlaR+8yLA9iqASFDR/2Uzv/IGvLOIZOr048xtc4vpBUHkLcZsAq5H1VHE7+yVMzV6kybroDRQUk+1X8biJT3uRiwpUW0FYY8Dbjwlm94sgqoH9NmXtTou8DqqSRwio8BRxgRO/hyj33dpQh/r7qt4wIENGqtLJmc2GpzC3/Qdel3DuUVVdiDj0nwfM/acpUS3nCyf4WOB0E4QTLE5i2Pet629cek0FGaRXJb4hRt6ylZQNwIi/ZO4Kq9oDufm6hgaQc2iYTzMWiuAPjT4ttQ==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dm8aohJHIGZ681CsVWa19qCIWmQho7AO2wbpUrzWGcIDCLcNbwsTCOgyul2CPoj8UKhHsGxYwU9jTbIJFklubgNswe0taQtN8pnT6pLB64/7y9nbpFWMLsUBnw7+LU2gC0Zmw5umA4OTrxfyqt56M4mbigqLk/rSDI/hN/t7LJB73QGDwPezMcUhXFSIWb/5y+qvMOFKDp7pjK3hd6+yUFUbKCHkfDTR0wRZ5XmVzDbK33GBYpAVx8ccnEB/Twya7nHT7DKJlsMAzHf6TVuKvh+wPICsN3OG8uMEDbdQmqjC+emUPbUT90u/8LQjbv4PO+3q9i2Y6uPyXZChJzVmHkgieWHVZ3DZy1LLJNgoXdCSXwpSeupSACstyN8BS76tvQ5nU3GEdeThewXgToBluuedl54qFM+U5JWZoa3vmWvTO5HrOEEVJBJMz8C/wqZo
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:44:35.6272 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fa4ea39e-998e-4c1b-269e-08df4fca6211
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF6.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB7464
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

From: Patrick Delaunay <patrick.delaunay@foss.st.com>

Display the executed command 'gpt write' with the parameter (content of
variables 'partitions') on the U-Boot console to provide
information to user as it is done on other fastboot command
(oem_partconf and oem_bootbus) and on command errors, provide an error
message to fastboot tools.

With the patch for example the trace for successful oem format command is

STM32MP> fastboot usb 0
Execute: gpt write mmc 0 $partitions
  with partitions: name=u-boot0,start=1MiB,size=2MiB;name=u-boot-env0,\
size=1MiB;name=u-boot1,size=2MiB;
Writing GPT: success!

And on error, the trace on the HOST are:

$ sudo fastboot oem format
...
FAILED (remote: Cannot write GPT)
finished. total time: 0.006s

and on device:

STM32MP> env set partitions test
STM32MP> fastboot usb 0
Execute: gpt write mmc 0 $partitions
  with partitions: test
Writing GPT: Partition list incomplete
error!

Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
---
Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 drivers/fastboot/fb_command.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 6685420fb56..e1a907ae466 100644
--- a/drivers/fastboot/fb_command.c
+++ b/drivers/fastboot/fb_command.c
@@ -665,16 +665,19 @@ static void __maybe_unused oem_format(char *cmd_parameter, char *response)
 	const int mmc_dev = CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC,
 					      (CONFIG_VAL(FASTBOOT_FLASH_MMC_DEV)),
 					      (-1));
+	const char *part = env_get("partitions");
 
 	if (flashing_refuse_if_locked(response))
 		return;
 
-	if (!env_get("partitions")) {
+	if (!part) {
 		fastboot_fail("partitions not set", response);
 	} else {
 		sprintf(cmdbuf, "gpt write mmc %x $partitions", mmc_dev);
+		printf("Execute: %s\n", cmdbuf);
+		printf("with partitions: %s\n", part);
 		if (run_command(cmdbuf, 0))
-			fastboot_fail("", response);
+			fastboot_fail("Cannot write GPT", response);
 		else
 			fastboot_okay(NULL, response);
 	}

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261201-upstream_fastboot_update-c48125019435

Best regards,
--  
Patrice Chotard <patrice.chotard@foss.st.com>

