Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A669606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ki79GDpj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 319BD60F82;
	Thu, 17 Dec 2026 18:52:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WIOQGe9150db; Thu, 17 Dec 2026 18:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CC5E60F83
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533550;
	b=tf3yB/p7aaigAhri2sFrAJg7ZnIa5hklqvhexnXlX/A5n8dKgLLVijmMiSucNMU6JPr1
	 ZpNZDTOEPJB3sN6BGkQE8puoyfPe6nV4Izm/i/L4HUKKsnN4qrAcGb3jVzxajLvglI/p1
	 pOb0vySsO7xyFY1qW7yfzD9edZ/kUXH+paYIy/2WBKEmkifz6MPWymiRq4ghy75f0A+rl
	 R/JfREa1PKEEsJarMhSi1rAN04r/ek7Kaibg0mzdooNb15KreEQvl5GGEaSy6n5PeRsLy
	 MzPga6rkLxYm1CL/xVCGk6N0Mevp2UVN68EBE9xYuR6hkjabjsX7pr9B7vEoPsXekuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533550;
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
	bh=JCEogm7LJCRCLJ/hw6hlJ0QAnFS71mTwvBGRlYfUTLA=;
	b=eg5MSCKfvdqbLM7GPLJbaRZk1CL9L3jwPf4pNpZlQt91J0hxOOYTWTHSNlfV5GR2ysue
	 vX5ueOPGj9YcUKVVN4l8LNJQ0EoaaxyXe/VgKGXZ1ajWrdfbhBwaY8Hf/IS7YE8+D6RaJ
	 uJtSlPrUZh/lsG4I6fRFCCj9Q3cVrdZAUss8F1jP0DPr1sv7JTkgjK+CTdeXWVTwR0y7x
	 m/e0x1yU9MaQj54TT4cHqCXjca00pZeojGPUBPrq5uiV9TXChOy9J5QAhKu8xt3FbTwMa
	 vGUdFAIJlzQbX4mH/iqREg43Yfi3RncOwUqMACopccces6z/VHacC2mRCvfodgbN+/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533550;
	bh=JCEogm7LJCRCLJ/hw6hlJ0QAnFS71mTwvBGRlYfUTLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ki79GDpjFi38gl8goKibXwAUNhT/y4/2DKHvEnYMHW7hguk/8kaSWC8I5RvgP3g9z
	 y9qJHqaysrZ50LGktbI1qfFXJSXf2XJnsUjCmBymarKf3y8L64CbqJCHaFk6Msmnp/
	 yJ5TPz7zF2pAd3GbXR7XDcsrJSpUa/qRu0JOFLWgGI5SP/s2E2xzLVO6u1KzhU122Q
	 DRnMapoDfIPLQrmlH7TY2PaVkK73nnYMOdpSliBZXw1Z0w/pvqqHqfGF1zBmF/uLo4
	 uT9osSaVtMwLVwN211u3bpxrxW95gUo5NOF8dJ42Y9VXFDnqv4ZjYJVamrNrjMOHLU
	 tgO9GoqN7afqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CC5E60F83;
	Thu, 17 Dec 2026 18:52:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B3B4446
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E81640D57
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ntjz1Cs0dUZ3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:52:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A34E840D5E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A34E840D5E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:52:23 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0695.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.18; Thu, 17 Dec
 2026 18:52:09 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 18:52:09 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/3] ufs: Bounce buffers the controller cannot DMA to directly
Date: Fri, 18 Dec 2026 02:51:52 +0800
Message-ID: <20261217185153.973929-3-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0009.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::19) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0695:EE_
X-MS-Office365-Filtering-Correlation-Id: 66a29c9e-3d67-49cb-d15d-08df5c6eda99
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 2vDTCuO2iFai063GGq1O9V5aex0SryKOiIRJQ0wpvWE0c7QvlhmG+eEP7wTn7rFVfkJMVOosWFXAg2M8uuWF39zEhr5fIxhzCS1X5P7BhFJxmjNIasMh0nq0dmngEcp2SlEf7E5HTK6qzAfHKGKIve4fXwWOUWsEp8DMe5iwfM57OWGSC0CWAocpZz7yIBQE4+8BCr1zQ9NM28Cvn4czE7e33uJMmv7Ba/YWLMXXrdXqDPztUGjgnyl+HUKQ4jtDUT+wLJAswTypdhZSUJtQhZYhaCGFjSxsi+4D4jCLJ5Mhy7tz2wXP15w3NaDWiWxjtzQYM8jK+RIydCfBjPbz5XRe+0phrbaBksYIXw/lfo3lcOKk4J1a4K+4cyQpf8eHC0BRcon1a3YUstrqULpZCbmxt6OIvh/VdszGtpq9y6s74Evj6aZorohDjGXXWtFmPAdpH9YJb0NLEscLR/JdBWiwnhCNclssKPmVb6wGXKypbwWncDizzYOIKpwXTOkWZu+NCUQRNOd3pB07YzvzHO3l0w3wQYdvLIafpDQzEf+LNJjaKeH32tNSLe9uhsoV
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AgDGf0FDMlbZmNZYCpp5+omFvmtY/kBgPr293ietUHd93H1u3zcxX3/2b5Hb?=
 =?us-ascii?Q?D7m6IcbaBdvafr+P/Pat3LagLC1l4AkG3dZG43ZUF6L+KH4iMGJJ9PSLh85q?=
 =?us-ascii?Q?HpjoeqJ+3bUrRSDZtcq4L0VXkWweMnDsIyjZIvzX6LQJU3orIA0d/aHxHum9?=
 =?us-ascii?Q?4gkpZAPmVLx1VBx74K9c+1b0PJd5ef8KrHZ7aNIQaP2Hbn0c4LPf20yxTYCm?=
 =?us-ascii?Q?SWePahpdXUnk5RUGVGA6h3dKDujQTLnxORYJdL46JSevJuDu17b4+ta8FLys?=
 =?us-ascii?Q?VH88TZEW++OfWkaMhztbuDsb0K+dUgxOoFZijy6P1dXM9wjfoIYlZCCQOFJr?=
 =?us-ascii?Q?FhB2bvNtrQFcSIcJh4GWFcJ1iHt/QS8fYxVTkMJK4kQbLMQODD94OTUmSexN?=
 =?us-ascii?Q?EeNS+qmG+KlgcJ+x+OAn1Ejtt9BPPpW8chnmgHs0FlEk9f6B5aed/YGgdxfX?=
 =?us-ascii?Q?oBafVIoiIiDQnmDyhly33/+/B8zwIbJvS+R/BoZfS3CvI4L1NsSpE7/YSI/E?=
 =?us-ascii?Q?d/Gum3uOa1oWTY3UDU2Zc9QdAaQwaGIAMxiPyC3ZgMvedUxtwPnD9gBuYqof?=
 =?us-ascii?Q?Dc01Ei+PaN2vtQHeD7ijOF+vq+bd3VixaquMjLhUQN4Ugnn22qGw03VfyjD+?=
 =?us-ascii?Q?6v2K/FiauoZljKbk394f06Rx45U8Yos3qYpkE+JWYYy+jo9/HNBKhOXmZqsl?=
 =?us-ascii?Q?wN1QFIRcyYFf3D557okEkHZ8vN/TwSqallNeNh9e/iLCx91d+0L1xc9JYAIT?=
 =?us-ascii?Q?8ntNpb8lC/PqQZo8EAXEFz9AhORI40DpKNXDyZu/EZBkpjPM8M5wF3JNyivc?=
 =?us-ascii?Q?Mv1NNMxYfJVViDl2Z35DBulDiyRu3lMZb4jgPIpXhQCK9mf07FP7/oS8FHkl?=
 =?us-ascii?Q?R47hYZtf+9vsOxJj7z9q8RsyXFS+f5IhxdflQM3WRAT2mDJkQmhIhxtN7OVK?=
 =?us-ascii?Q?YV6PQkBiCK9z9eYPzEcWdkB1q60CzujpVp37eFO9l+WUp4w+EEPJAoEfPjvZ?=
 =?us-ascii?Q?RngEQFc2GdhT23MRLNqyAhpnuiUQzSghgANa3FfNfWdaZvVrpFeOQ3Y0Gc8U?=
 =?us-ascii?Q?tW8Dxf/WirBR5HD9fW0GtybJgfgKM3PnO8Q37vT04p0JukSJVIykXYcsncF+?=
 =?us-ascii?Q?sHditJ7nYrx25LL2fmwYBVAoyi4M/WzYF2fBjzdl3wTHgVw+EMRz6vjJ+M7g?=
 =?us-ascii?Q?taNpaW4RPP/m7mGAlbPDBCgTKFqLNG2d8XdnvBA+xXkMgmIKM64LPgWIB+6h?=
 =?us-ascii?Q?hHC3cLKNlC3RHz4GSg729QkdyakpeV26fgUDnmO+AhcnQwFRxklb9IuQtRy8?=
 =?us-ascii?Q?563ZPE5ZtFk549pdr86NkrHRiWCleSdraBMn8PUeMEjZ/+Wckx/G27bBwKrz?=
 =?us-ascii?Q?8upj2eUNVhSY0Ooi2H4bbAEQvP9OxhE1axmxJ6Zp8nNWSOoPOj5Yf5seNwhp?=
 =?us-ascii?Q?k4GdGtBAn5LoAI0zCfYBeoDAVSCiaRgZz5E00BfjDhEEqtIzhxFV2K9khWrj?=
 =?us-ascii?Q?m1U4vKqUEqXjKv1HzSZo3jwWMKHQtSq5xzYmoVh3Er7C5EIHoLFKdi6e22hd?=
 =?us-ascii?Q?u4JblM1+9QhJcTwzA83dNMgq54qr1vcmSlDVyVgmy7LG9XPKnz0NH6bnE32G?=
 =?us-ascii?Q?wZ9N8EbA+hf5Ma73beplIaR6tLXzz8ODldYz+Enm2I7z8yt6R2o7QJcO1ctB?=
 =?us-ascii?Q?JqNN1ospP0aPZL+tutnmwliPj92zWu3fEmmMbjLM/b3aqlSGOcfF5TW4M65j?=
 =?us-ascii?Q?zUzpvWOcgMJXSu6b4JJKZBOpGYljwDQ=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a29c9e-3d67-49cb-d15d-08df5c6eda99
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:52:09.5148 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: en6+33st8hfe/U6rVYNT7U/jT6DKhiPR1wcf3HYwd3/EqpEf0/lFmm6Kc0V4IdZCmgLAvrS0GQNQDJf+bxExyaB/nwXv1cIvZCYjtehaPJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0695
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

The controller ignores bits 1:0 of a PRDT data address, so a transfer
to or from an unaligned buffer silently uses the address rounded down.
Cache maintenance also works on whole cache lines, so data sharing a
line with the buffer can be lost.

ufs_scsi_buffer_aligned() only checked the 32-bit address quirk. Also
return 0 for a buffer that is not cache-line aligned, so that the block
layer bounces it. An unaligned transfer larger than the malloc pool now
fails with -ENOMEM instead of corrupting data.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/ufs/ufs-uclass.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
index 6ef01f8e4aa..fce7a050f47 100644
--- a/drivers/ufs/ufs-uclass.c
+++ b/drivers/ufs/ufs-uclass.c
@@ -2288,6 +2288,10 @@ static int ufs_scsi_buffer_aligned(struct udevice *scsi_dev, struct bounce_buffe
 		return 0;
 	}
 #endif
+
+	if (!IS_ALIGNED((uintptr_t)state->user_buffer, ARCH_DMA_MINALIGN))
+		return 0;
+
 	return 1;
 }
 #endif	/* CONFIG_BOUNCE_BUFFER */
-- 
2.43.0

