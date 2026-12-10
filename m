Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B363606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FuIzLiuH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C812F40C62;
	Thu, 10 Dec 2026 11:32:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LP-Am1nTcy65; Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7AB8C40BF1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902370;
	b=L3w5dsvZq0xV5p5rg5mQyefnqEIEQel5QTSYndqjN/g8ZvgBt7+G2wJt7J9uUw4IRTw+
	 rX3sum9nWYiXXrd1uvoQ/oIuMWNmG8aymBH1wtDBy1XLY3yrgtQWx9Z26IBLx/CuLE8Y3
	 cVVnSlZGsj1srBK0FhRCmXYThWslKUvltZTXc+8GXrM6uH2LzHfjOZerbBBFqURCkbEDA
	 mv9L/NXCjR54q5dGXHRDAkN4yZQxnY7QQafGJfG3JeHC7+fp0llUJjKyBhuufT7rC2mVM
	 FNiu7F6Es3cEGe8G2OTNygAhAssRpD0HKL2saOepxEFIX6TSunqThyMo7Kuc+apS/+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902370;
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
	bh=4F9ONzRxdVEtedA42a7/IltY4iLStIFwH0GwMzB+s0Y=;
	b=jSjWEMJcvMC4QiFhP31nfAKfjEffTmITI5dgfZ3icqbq9rZ/HBDxz9r1bq3HN3c4kneE
	 Nd80uCMaqNDhRveRw55bacpuE0UD5IqupxJWmVG5bbvYppKarV0uuJrRBnPZSObBG1y17
	 gRydrYDvW1nvTJhbU/ElGstEviJCsQirDDN+4OittBm5JIyecvm4IgpXP8tGfCyiVpqPJ
	 k7V7md7TSpHTSwHwUGmmaCG267FxtAvBC9wuyNzOoyjMToWMuGSPjvO4Yy/y/oOWoaVL7
	 m5D2oX2Og2l8u+/NDQ3sry8rRfAiMPO4m5AMdXp0d0Gpju2nIjy/RiE0zGzlsqfOTug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902370;
	bh=4F9ONzRxdVEtedA42a7/IltY4iLStIFwH0GwMzB+s0Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FuIzLiuHO3FYz86sZQPGpn/iPaSVvl0APMh2E/lxUqfvQjk6RJiqQPCfaSN0xn7Lg
	 9/xIvp/KHM/vNCwxYZRGuApIxeuQ53LiPYDKv/2gnDLLckUkXXeoQDPw9DrhcIUqeQ
	 Fv1sqM8SdjoFPjN8rd7yv3IRWJO/bMmYFHdSpzgTKnzTCyk5mapURKQDB2VOTKVXOJ
	 glH/QV8pnBb87MiVfG0P5IbWnSJWK+8ImVlHnNcYyT0KcWXqyQrnMr5AgNATvHtp+u
	 1APkIjED5ZElCYUlWd6N8hhTOhSdR7YSkE+hLh7kMHV/1XxWVW3+AipyxEgRy5355a
	 Z+ENpspPQpK0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AB8C40BF1;
	Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 702C076E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 570A1608AE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iI-NoX_jXC9f for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7742A608BF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::70c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::70c;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2070c.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::70c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7742A608BF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:32 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:32 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 5/5] mtd: spi-nor: Build sfdp.o only where SFDP is enabled
Date: Thu, 10 Dec 2026 19:32:03 +0800
Message-ID: <20261210113203.2109221-6-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SH0PR01CA0008.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:5::20) To BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0531:EE_|BJSPR01MB0577:EE_
X-MS-Office365-Filtering-Correlation-Id: ca8812e3-2494-41df-4cd1-08df56b14780
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|22082099003|18002099003|38350700014|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: LtnE90v+kHan81SkMeEMDfwwlmMhT8X6mAMTzUOO+gMzVdWn7zomccvffi/tq6ybodIByVOg+nTrLCVraGZgVE5miqGZLD+y04kRCBX2WqptjIS4tEoD2CqY+JN/t1s7660y0s/7jA8kGUYaYd+idjmt7pDBmNEkppY3bgqQSCuZZSg2F19ricy4e9Lo8Zova5PoxItkZrJZXkXKUAJGi99jiGuKfri1cGrKAaFbrKpEY3zyvUpozK6xnpnUvAA8mQ8xAHCCvHGgjBjsqWyzyk8gZW2W3QRUIc7HG+zpp4RfTS7QJ6qdsT+HG+r7RPKsvMZBqRGMVv95G6rzCZljZnn0PuMT9hNCePQhHv/7OAdA5pP/X473v60OsnrnC3CvhmcnCkJlvdS7bjfDtymNX+zpz2ds7fGUt7SnqjRO5fi4+DdWJRW5TxvYoSAc/UCnFrqSLJy3K9WYSsE2XGZmJbjoSO52wweCGhq3WZriEeDufUy1GvDMe7fp7GsHsJV114TRgTh4SGQ+rur08DXkmoJ7P1Wsu3tF4TZum1te4xOiA1kJmhV6xwDwi1JgK6lM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(22082099003)(18002099003)(38350700014)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gXRTrb3ScCmbLTwq7lX4xipvcn2Eifl8RdFvYKraHonLdSxAefukrVQ4c1oh?=
 =?us-ascii?Q?Nm/lSfztOcOVMYDUZ87Dvl8+9Q4VHypJ4Pelc1YUI44ux8pAhIRE+0OqlBq1?=
 =?us-ascii?Q?XnRkQMkNC458Y4aatemirX3OdJISJENjWfHKWxuEBw1aRlB94BLqtGMrx4uG?=
 =?us-ascii?Q?08ufyHHs97w4WonDbVxRUPuqpX7oNkTTOQlwmZthz/edvgavlR1Wqg5Ior0D?=
 =?us-ascii?Q?jeUCTBXJSIpxxXsvJDBkBFGKIxDKzoUPT+/Py3epnOBp8klzh6LWO3mbrwv7?=
 =?us-ascii?Q?ArDpAgAyKZNAUebWa+w5XxQRsyU2nQ8APWH5MRcRWBjPECASTJftkw5zr2tm?=
 =?us-ascii?Q?en6MVkFTGkEh6y3b+k/oEIA4LpEz/vK7NnledTcWs1YorWAhcHFY+i7BRE1s?=
 =?us-ascii?Q?nM8/PktBRAwUs0+ANjke+jZzwcPsdpih8hJyipe5cc+YHEvQTFcOkaK+C4bb?=
 =?us-ascii?Q?2iNcNoWXKTigSAb1GnsBBUxUq9oo8k2ZdRDfk9JRGjOVJIxoJmGaYqpzT35S?=
 =?us-ascii?Q?zmYgtZPuj47tt/jK4vLNeMd/eW9qn+DeBo/37zJIZlYmK2euz6z4Nk5D5r8P?=
 =?us-ascii?Q?kFcs/EbOlwDtbMyE0dsMayMU0uBtUfGJmfzhB+wnCnwWytW1C/AY58t/vLy3?=
 =?us-ascii?Q?AXUcG16+m8rQcrPnKVj7suFXlpIEwTxs4yDa137HhUQw9Vglcj7w2uTwgXIk?=
 =?us-ascii?Q?lEPC08IQZw3DvArOG3fx1lFIVOvwjbhr5fYsZDWPMmP9wrGMF4iPMUBpuoMV?=
 =?us-ascii?Q?xdMDYcWc4SNoqyMkshUMK1eSTXTnTGp1YIsgcifYDD26jf0Q3r62G0PMD1LE?=
 =?us-ascii?Q?kHdCINyLyhOVxT322RZQDLwnUl04AWyio69/XGIGUYdjDE3IlQPfzb5OCmsj?=
 =?us-ascii?Q?JhN1gO66MwBT6jClGoTPZZTbWK2wdRU6en4zjQ8oDO518wTjo0cIx71UWSNa?=
 =?us-ascii?Q?eTT2ft6XlKA818Hqz4cHTJYBCxre0dpZRrwWYAmZ/3pSge1zYXX4lLLJGQ2k?=
 =?us-ascii?Q?CdFwrqLmMw5yG8MsTSEqYKqYFm5+lQ4Tyl1Uhi+/g0s6Au5JaD4mmCNLa8Qi?=
 =?us-ascii?Q?q6ODHqiJUlstLBEwWacJ9GUqNPus4KqLx5DRNOWelhzHvPmaR9tPALIvEQYy?=
 =?us-ascii?Q?xwDjIIffjDnZj82HQZJXSwqgytieKCEp0UlDikKf1aNBokoXBrWsf/GK1qMS?=
 =?us-ascii?Q?X91K//ZoB0am+kHt1g7mtZrZCECWGlX/uzjDcftojWpleMIGh7E6aFQbUGDw?=
 =?us-ascii?Q?2BpVEFnG69HnndRkT6vDYldHMRF/EMkjRwH/yPXnbmOkOh7rNm6g176POx5L?=
 =?us-ascii?Q?PyDb3Iz8BKr+3cu8cRZObVwvutqNfXamFyLrby4V0kxaOkSbed7qIJD4YAsm?=
 =?us-ascii?Q?dlNKGCHbGCVksyyMaYuRhS/EShAEc40o1TqQzLmpMnvop4PJ+S+pK7K/Tx+O?=
 =?us-ascii?Q?Hbxl8+CUpprD2PNlh9EXBJwso5x6J+C64ooAJbqXQXVkEyGsgOEky2U457MW?=
 =?us-ascii?Q?o/2gbeN3M08Cko2gXwry/MICDrE0LkRoQqV07HdEQPm31Fbew9cp5nx8PAnW?=
 =?us-ascii?Q?vy4nH4B+cZ5uSGQG3nSO///4h9akaWhUhYyorEzHQHFFDi6Oqk82uAv7gcD6?=
 =?us-ascii?Q?Xg8a65mvothRbTHozk3yh8JIG2i9w/FYVs59S8P6COKeJbmAamf594223gTh?=
 =?us-ascii?Q?a2013cK30fuft6M8hSoi2seXRbkqTcqzmFN3jyfaQXYOD2WZ2KLGATI118cW?=
 =?us-ascii?Q?dYfGeUoMC4LWuMzzAZZm5qY8geEAzzc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca8812e3-2494-41df-4cd1-08df56b14780
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:32.0185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0IMKiOxYnvzM5k2VCfGsrUCVfJQ74KivFsGluzPjt/GQTnQWAcApGh6dQQUSWuFWLBLjuZf/WxMXMk3Scr41G4VBjiOc0y3RNO9dZ4DpA6s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0577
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Makefile adds sfdp.o whenever CONFIG_SPI_FLASH_SFDP_SUPPORT is set,
but sf_internal.h chooses between the real spi_nor_parse_sfdp() and an
inline stub with CONFIG_IS_ENABLED(), per phase. SPL fails to build
whenever the two options differ.

With SFDP enabled in U-Boot proper only, SPL compiles sfdp.c against
the stub:

  drivers/mtd/spi/sfdp.c:603:5: error: redefinition of 'spi_nor_parse_sfdp'

With SFDP enabled in SPL only, sfdp.o is left out and the SPL link
fails with an undefined reference to spi_nor_parse_sfdp().

Use CONFIG_$(PHASE_)SPI_FLASH_SFDP_SUPPORT, so that sfdp.o is built
in exactly the phases that enable SFDP.

Fixes: 0359eebb0875 ("mtd: spi-nor: move SFDP logic out of the core")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mtd/spi/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi/Makefile b/drivers/mtd/spi/Makefile
index 74fe9b49a69..50aa49be919 100644
--- a/drivers/mtd/spi/Makefile
+++ b/drivers/mtd/spi/Makefile
@@ -14,7 +14,7 @@ ifeq ($(CONFIG_$(PHASE_)SPI_FLASH_TINY),y)
 spi-nor-y += spi-nor-tiny.o
 else
 spi-nor-y += spi-nor-core.o
-spi-nor-$(CONFIG_SPI_FLASH_SFDP_SUPPORT) += sfdp.o
+spi-nor-$(CONFIG_$(PHASE_)SPI_FLASH_SFDP_SUPPORT) += sfdp.o
 endif
 
 spi-nor-$(CONFIG_SPI_FLASH_ATMEL) += atmel.o
-- 
2.43.0

