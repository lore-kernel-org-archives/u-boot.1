Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3C3606A33F
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X19CJgqG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B65D580DCB;
	Tue, 22 Dec 2026 07:50:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UJ9-so68wM7l; Tue, 22 Dec 2026 07:50:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 794FF80DB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797925803;
	b=B4QoeuS3vU2AEEPIDkD8ufgHz7YCCJZlF2FwmWaGhYy1H+ZqfmBZWWDiF3Rnw2JPeu+h
	 4Y0h0FAN1hkorEj2CMO/eD75Kz3iG5n9LhjxlnjO3UiBD4holnzVK1zhs66QiU0R8arJT
	 LfwHf8zk42q3XMJULJRwJ28YiNzN84i7kyHwf68N4fA4jJUZsF6/8/a5V6kLtKSUVYDxl
	 48cwN7B+Dcwf4tR/g219bKFX3+dtuPz7USTAq9mwN8SP8Qx5NDOxByAehG1NP+oDuyP97
	 WqYwJuX3dFaUtUk7a4/yhhMWTsOybiCItNT5L2rzAk49RZYtVM8l4T2Bb5Ar6kKk2KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797925803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bdVGlnaZybsIbEmMPeLDD3pO5K6Xy7AAILpcdCXiX2E=;
	b=BjpyHMAGPQNpQ2ojtLo0TwtlTC8JjVUHiA3Nq9TygB8VoY52/Ux3z3vpouhYwg3sTjeE
	 QgKdHQ8Zh9FBKepHD8MoTxsYiJYOdKy3GI2soGkoGIgAacUw0ccYk1eKSH4RF+OYQh2kM
	 qLQ/waIfl6UAIKHCCmjzELevMLH3F9/yCxID/6I1hyJQC9PsB0WP6ONQzNNoE1ebh8mMZ
	 ioYv/RC2oyOocGDCjV/e0ABXskmTZRlf+EIOEzu1l4k2b+b4a4TG6l5tcMRoWG3d+XTIu
	 2BQRBBAslIo7yGyRdFW4qJw3IHreJFIw01KHuKYxWvIdCIoIzP7Jg8PAIxAs+k08Udw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797925803;
	bh=bdVGlnaZybsIbEmMPeLDD3pO5K6Xy7AAILpcdCXiX2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X19CJgqGX+cX2pNGpdwxvsVs9RbzfxeZXvbKcZK6D7cZUffA4tkrAZ3FBcLzOPKMr
	 /rRQE8whZWmpfgvYEegWh4jPijt7MBUL76QVw5RmESpqjbkOR0KWOUNc8R3FxFTKR7
	 k7ej46z6tNScWDYehGyRlHT5uF/g1v/biF+IpdwUNB+ET/4HhwH+3HgkVWnENf5DZE
	 DeFJQggV6KKOWV8kNugmS0COkfLbtUEkT1QEMyPR6w9oyEF662kJdomvED6aHFBFbc
	 c+VvnEwSPVuKrXHqpXGm7p3vGgIDMFhior5zP8bSfxMJv2vBBxqZ/LjpV13zJ6Oaiv
	 f63HmQmVY4XDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 794FF80DB5;
	Tue, 22 Dec 2026 07:50:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C4D7E1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A96E5404EB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O7D-H7j9j9sm for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3AA1B40385
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::729;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20729.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::729])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3AA1B40385
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:49:56 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15) by SH0PR01MB0825.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:23::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 22 Dec
 2026 07:49:46 +0000
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 ([fe80::eac9:df05:28dc:7578]) by
 SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn ([fe80::eac9:df05:28dc:7578%7])
 with mapi id 15.21.0731.010; Tue, 22 Dec 2026 07:49:46 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, charles.perry@microchip.com, leo.liang@sifive.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/2] firmware: rpmi: Make the response timeout configurable
Date: Tue, 22 Dec 2026 15:49:28 +0800
Message-ID: <20261222074929.485294-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::19) To SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SH0PR01MB0540:EE_|SH0PR01MB0825:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cf4a0fc-dd2d-4e3f-4118-08df6000261f
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|52116014|18002099003|22082099003|38350700014|10067099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|261022105027099003|261009223027099003|261102123227099003|56012099006|261028144727099003;
X-Microsoft-Antispam-Message-Info: WpFi+QMX7jzw5cuyjh8y9KIDh1Vcyervrybs/DQ0ohS9mrb6nrcHl0d9N7BpwNYWKm/jf1vavyfik38X9ekEEV7MQZgFk6c1+bBziYX+4Nta8kR8LaAdAD/udlylgh2qA+vo4wipUqWlds0QzXIMCasBrOl0c8D5+THva9qX6vIFVZyNupNTRrJa32iHq8xqXBtt9Ti+Og1d6jwb3jvTh5oWFD9ftbYyYS9Pv7gDYoCqrPIdfZvz229esq0oTt5SggQzeVUjy0ow4QfoZlF5scicYNPeDMnhcKXcoeR9oR2X97CyHZBjXXaz/ilu2ERqfXr242i/LU7IzzHgS8Bi1jqbExTdXNnY89sXhEgCSXa2A0YbI5lesZBnujFOYN7j11EjApBe7FoZ499wX1h5wXBkdRgiAlU52r0XaMNNUcs3ZRCm3Y2icGEI43wDfIr1IOQ00kuaAHx9He2hhVOL/1FShTnfq2krOEpeLUqVhC/crtJ+nntbGW7oOLRPjZ7GV/b0sQxNZu8i4wJ4ZkTTzUw+baMo7t5T6qTudT+9nNVOJUi2RbJdbofmKGBjQaEb
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022105027099003)(261009223027099003)(261102123227099003)(56012099006)(261028144727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eTOutoT87afO0mzS7IjyRWc7g114gwAlZWh3DugA0Bl6KqGhUG2Yh2L32DoG?=
 =?us-ascii?Q?3PlbVE4E7IEWqlXVSJS5BwtWJxdj7dqLvSEy/Xv+NCXsQ6PRzXetMIGw/HO9?=
 =?us-ascii?Q?FBzjuQm/Bug4JABwD49RRY4LTBJ8Nk6p8LFRHrxheBxJV8c5bj9NWkuakhbD?=
 =?us-ascii?Q?GknmFRxUNev9XKxvSnI5YajCFoAGJqtdsBClh9vhtvfeny19IfnJLLkKJk8+?=
 =?us-ascii?Q?JNLorvrfjKQ1hOfYKAvyy1FHpeDTcYlnu9KuZkWKfSOg2CdN9g0rfkhItFpr?=
 =?us-ascii?Q?KWhUmVngpFkSbTG7cojsblACdqU+mWW16ZUNxzKe7po0cT0pUBP15RwdwLU4?=
 =?us-ascii?Q?DBC3KJy6yXDEnX6GCpj9KlHEQb3WSD5YiBeqR2YyPeJteZT91fUFptHR44Da?=
 =?us-ascii?Q?ghG6MZvROLl7tB+vAGecdG0UPbvyBybiELRrjvQOrPqwoV9OtNKJ2jwkMJDA?=
 =?us-ascii?Q?icP0tCIMNB1zmuo1yufSIam2kIg9xQOJ795/oSpFHq1b/kcynqhyqhM8r7Oi?=
 =?us-ascii?Q?8+dFRqqwQCctYgBMSwpaDYGZRk6ygHEI2qwVxINVdYAOxaMQeuPS1OQF/69x?=
 =?us-ascii?Q?0u8bOSEwRxyHc2gUHhPxlRDM5UOmU4s7Cj7dwXF8hzgcv5+ST3V8Eqwff4Ix?=
 =?us-ascii?Q?VAP5CVzyVhvTqsFu9xrrmyPQGI2jOvouaYnxck3R40N24eK8Ojzo3Vz//d7G?=
 =?us-ascii?Q?JsLn1UFjE6KfdfNCaommhtnDL6Z8YrxbKnpEJ+RM29qHa0uJAtYar7xeldtc?=
 =?us-ascii?Q?GRfNVsm4Md8EXVrqOtmUbYRou62tGwDISq3Mem+KBW56MzWQzDf5lmAmb2fL?=
 =?us-ascii?Q?bsqPJWc+Q9NfD/i3V1H/SKE1K8l8jtDP5YZeFpt+qG+/0Iu8JVWXd8byLa7S?=
 =?us-ascii?Q?uhwL1XKy9yhw7rh5e3NXWQgnBQxbcY0gkwZZNHLyvj8yvaYBRScLNS/pc8fG?=
 =?us-ascii?Q?Obz7vBNmQ9qFsi3yE6wafj0tqKavAeJ5ihFmS5vyO4KHeqRJMBzzBoCUctNX?=
 =?us-ascii?Q?2WMzGdDN25nG4CHK8Oe6imGF8uZchhwiXoSpBvli+wozuEnrOUhnPGiC+DCS?=
 =?us-ascii?Q?/ylzoOyVmOCDVsNekEbtRFMAkCOdUmIrS4Ll4gefbl8a+fLZ6EIZLsg5p0Vo?=
 =?us-ascii?Q?uOofaQ+e84ZlhyanJCC3UUoX4XX9ZQ9XVAGhOh6U5k7z2IJVw6aPkzhLS+jG?=
 =?us-ascii?Q?+GGQHzPwRGqos8kruqCHHVxsuNK9iV68v0LUQPXdGoaGwcOLrVAvTybRQj2A?=
 =?us-ascii?Q?MSUlApRJq76SB82UmPdkI+aY/Rca78eRMv3McjLRpn+eb/UF9Wzl+SLTLnCm?=
 =?us-ascii?Q?pCXqaDzRIdwkRcsP7O5iyKoN5JZaUKxzPtkSFjdGh6QHN3vNSYuadMQrEptQ?=
 =?us-ascii?Q?FsTjfP8KweazU4w0hN755Qa7zfq/+BcB02Ec5JPMOSDyvXo6O8uL/ZD56aM8?=
 =?us-ascii?Q?fY5q3XRXBsrWg+iPl+wJABlqlmyi3pvCzoEhJbi65WHCzYZq/zPoqqIkI8LS?=
 =?us-ascii?Q?m52ZhRO3at4teQFldLXY0KL0qpbQb+jHn8XQU67/NCQoZpSXd3qDEF8wTxAb?=
 =?us-ascii?Q?83MaGhceICcNQtZmjw2vpFoJ28mxPKAaveMx9xjOXyFYhknRUd67Zl6TrKn7?=
 =?us-ascii?Q?HVC/U5PIbWiqPg1+PtFBEtEqaWtmVnJgCs2Dj/3Las9Y/0Vx7UvumXKGdYYj?=
 =?us-ascii?Q?G/D8ede5tndp2haRw6GylWPNl16uPGAZoIL4I93/8EwPVKl9qup4NXsXq14W?=
 =?us-ascii?Q?Y0FUsF/m8/Ff7NXnJk2p+9eamhwvrb4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cf4a0fc-dd2d-4e3f-4118-08df6000261f
X-MS-Exchange-CrossTenant-AuthSource: SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:49:46.7655 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WuGL8EhOyc+TUpI+zMYCYMTgnUl6RYZ91lzFaibCKFNkKmzWcFP9oJglVjpy9ueoyWAkv6bhrMIbcnM9e8Kn6DOX7M9TXFKGK7/zMCftxZQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SH0PR01MB0825
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The shared memory transport gives up on a response after 20 ms, which is
too short when the communication with the PuC is slow.

Add a Kconfig option for the timeout. The default stays at 20 ms.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/firmware/rpmi/Kconfig      | 8 ++++++++
 drivers/firmware/rpmi/rpmi-shmem.c | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/rpmi/Kconfig b/drivers/firmware/rpmi/Kconfig
index 140098f487f..28a6690a5b0 100644
--- a/drivers/firmware/rpmi/Kconfig
+++ b/drivers/firmware/rpmi/Kconfig
@@ -50,3 +50,11 @@ config SPL_RPMI_SHMEM
 	  Enable the shared memory transport in SPL. An SPL that runs in
 	  M-mode comes before the SBI implementation, so it has to reach the
 	  PuC directly. U-Boot proper can use the SBI MPXY transport.
+
+config RPMI_SHMEM_TIMEOUT_MS
+	int "Response timeout of the shared memory transport in ms"
+	depends on RPMI_SHMEM || SPL_RPMI_SHMEM
+	default 20
+	help
+	  Time to wait for the response to a request. Raise it if the
+	  communication with the PuC is slow.
diff --git a/drivers/firmware/rpmi/rpmi-shmem.c b/drivers/firmware/rpmi/rpmi-shmem.c
index f07912a5684..a930d284d95 100644
--- a/drivers/firmware/rpmi/rpmi-shmem.c
+++ b/drivers/firmware/rpmi/rpmi-shmem.c
@@ -391,7 +391,7 @@ static int rpmi_shmem_probe(struct udevice *dev)
 	void *start;
 
 	priv->dev = dev;
-	priv->rx_timeout_ms = 20;
+	priv->rx_timeout_ms = CONFIG_RPMI_SHMEM_TIMEOUT_MS;
 
 	priv->slot_size = dev_read_u32_default(dev, "riscv,slot-size", 0);
 	if (priv->slot_size < RPMI_SLOT_SIZE_MIN ||
-- 
2.43.0

