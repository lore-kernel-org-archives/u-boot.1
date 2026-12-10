Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6126606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qsqucQyC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9EBE740C64;
	Thu, 10 Dec 2026 11:32:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o63W26Sh1UKe; Thu, 10 Dec 2026 11:32:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7C7640C85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902375;
	b=TLHy6Hu45Dl32YOcecc3Z95ORyJlIpQtxQqsblT0nu+crN9GuCBG/azJP6SUZP5kRuOu
	 aQbTbniRzQnihG/kcITuGP9g/QYQgMgNWQ/H5PQLGBPrCB9LOXqPjqSR+qyBHbBxiLqxT
	 +6dTdk1zTP7tcPcz7ltXQeMF+TA2NhmF65Jn5yDIO04P9rntYeQa+wusPHF4WWRb+zegC
	 Pg5bZgEWi5AYz3RnUJmsivzCSH6UALC+kVZ17O10ArIrBs4WWfdx3LJaDMJy5hWXiqpst
	 TGjYmxzc5X3BCQBuZnm8qjea6JHOofejxqwtlOQd25WSJXRi7zTzoofS759Jq6hHEcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902375;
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
	bh=zamTG2i/rTRh0dEV7IgOT8XKKDv71WixpuXwaTUABQw=;
	b=YkTflfDqwvgJj/FmclBSCboWidCgWLxBhlOekAH3OstLQFxIMEyFec3v0MMWxPJ1+cF8
	 dRmVQ8t5ztFi7hZO2z/v/kDAWaqFPj9iSoWENWDWjI2vfGRT4dhJVKo0d/vpBRVIEo8DJ
	 Qq/r2sCCAt+5s2sl2mpCVU42qHta5XYaNRzh3R36NiVfSkD51HcIEshNREZ91WRk9qRGV
	 qSyMM2mYHiu/HXMi72xHQyVXJpuAGQ+T3FE+4iOCv0pdrjQcqEjMZaodAG9u3q8NW4lmk
	 YNAaL02sKoDjbm8vBv0nI720wcLg7g8R78B7+HMic0sVlpExsjCNdBh8rIh8rSOmjbQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902375;
	bh=zamTG2i/rTRh0dEV7IgOT8XKKDv71WixpuXwaTUABQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qsqucQyCdBDqevhyuDTt6/iE5FVSsKZ8yQjj8ok2NaAKXAKZ4Wfcenn36QNd9Uw1h
	 bybRI1+nqvTgSN2HdV2J1s57LHSDXc/A17tSW2zr1/Lzep2T3LtqA4SsB4/krpccY4
	 rgff09BUZpT4pwmiJXkumBIqppTLFX2ogmQFO6V2VeL3oMmlK9r+ej6OAOEOsa0woA
	 wkpnJOR0lWSGsYFcng0NkXNn19Wqq7SoAFyzImwQaDVRGFS215nA88cPgc0EDbaFk2
	 rRmzLcVL8Yz9weEn3xXh0gr1Z3KZKBqoKfnQ3unVZv0phdf4BIYVNiBIdvi6QD42sf
	 2B4kwMCuE34mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7C7640C85;
	Thu, 10 Dec 2026 11:32:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E850372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4C31740C50
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wwYbexBnKFqC for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:32:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5B25B40BFE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::728"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::728;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20728.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::728])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5B25B40BFE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:32:43 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::18) by BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:32:26 +0000
Received: from BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
 ([fe80::a601:a500:51c7:4491]) by
 BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn ([fe80::a601:a500:51c7:4491%5])
 with mapi id 15.21.0639.012; Thu, 10 Dec 2026 11:32:26 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, vigneshr@ti.com, takahiro.kuwano@infineon.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/5] mtd: spi-nor: Set the 4-byte address mode on GigaDevice
 flash
Date: Thu, 10 Dec 2026 19:31:59 +0800
Message-ID: <20261210113203.2109221-2-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 04ac2cf9-6d54-43d7-8af5-08df56b14419
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|52116014|22082099003|18002099003|38350700014|261021121427099003|261102123227099003|10067099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info: wIOwzgPWOOsB/4g/5ABNaTKtryKE8cmxl2FytIo7juneEJwwAYnokCJ7Cmi+h+sdqcLPklbMYOb5NH7029R4fgupaAx4ZPWTst5A+VbbRQacPGSsXsJE1UoOLklgfFZ2N1AhreTrDjxNOWs6VlUK/HmV91WVZj2Tlrh0rr5106gvzkpykuHUgVOEIAp8p6rLu5nUNIMoF4QTFLU43COt3wuoaVlzyWIp60N9N1hfSH3nOoUvo83bLUu8oqM57NBebTi6gYbeiLRd9ApqEts9SP88eGj375fXTFvBOsIzdLe7TTA58gj4uQotCbfsziotrsaDmSDjuz4t3xxp2FwZuFm8idowd8we8vfXFV/NecPB8W+D4woEwR44D7V0aS3Es6STZxTmu+3K03RiinVvEpTh8eAYxG1yNWEmlsTqv7oZfPf4od5as+l9LVX8KmlmCWBgzrmihvfDzJKm65qRSOWZibXUUMiBvAQtJ6jScaW08oNWjzYr3OLW6JIRQ0U/8iRpIAxWFcbWtzG4YDMwQXprkyc87lk+31IURKTTzg4YuZr2ML3rriFEfL7fbwco
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(52116014)(22082099003)(18002099003)(38350700014)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mx8ynghSMAqh0bF2Gx8Blc/LnU5ZyhWGIWgt6Jzo7w0IIMK+kduSFDl/t8tk?=
 =?us-ascii?Q?0kRkkilAYm2DvXJBo9Pz58but0qJfnTviKGP+9OGLC/9/MYcgQvOsmULYvou?=
 =?us-ascii?Q?bQGL9qVgZWn+L7uxpkJecKFbFSK404ybeX7r0xwD2fdleCqC8vHSd5Bun5Zk?=
 =?us-ascii?Q?EghSHFFga4kJ6AFtcVCJ7+rm42rFX5x4+l3suKbdQTR0vKiV3Dp3JH441WJp?=
 =?us-ascii?Q?vFXv1lQrouMs75cqDo2ZyvYl06r0pGyEtz2fcQzfog4dxpS+PFSH8NWjpVcl?=
 =?us-ascii?Q?qHuom8htX79+F2F/a19q1PEDfOPC3n96IuJsHQfcrJfn+1Q+Duc//OYtCBu1?=
 =?us-ascii?Q?NELpt+M3c8Hzn6f6EAVIytlEx/WsDQewC/Ju+dW7JH8EN6vpDb4B48WqOTYk?=
 =?us-ascii?Q?kL7uj+D8P/lZPD6/qccpUJ+9vgvRxwVDh/ES/9ippiCAGtiE9hqc67MNqkHg?=
 =?us-ascii?Q?4IFiQDGAIWYbDOz16TGu+0CK58X+fxoyDF8kQIafbg3asar1+DmpzmGnsFBM?=
 =?us-ascii?Q?zsHR6q2gPXxkjakRA2zU72UnVv9KWx2vJ4aZOLYe0mNKGTT4B7PGrO2A1GW6?=
 =?us-ascii?Q?QHhqUgHRSp/Is5+o9LOFW2g88aDiYykbEp9SdRfdcBeILgTDzvv/zTMztC+H?=
 =?us-ascii?Q?jtqfErVjUMARyVZxkY9K44q6kWBDwVe3yrph7cNNev1UfIsNKD7/3f4WHqnD?=
 =?us-ascii?Q?wsDq/NGnGPvD+A09g7pw6kRwin5kGoCAjGlYhxaHNb5HqOy+/q6NwsPLknYU?=
 =?us-ascii?Q?QwIwSxcbZKBlia23T3EJhx93D+wdG3MEHx5RkeRNaaMJB6pG6H2uoT3YlV3V?=
 =?us-ascii?Q?AONVU2LDhY0M4MSRToUVEd8qHQNR0KUxNkrYu7trpQ9GkZ0lB6gH1MrfaYI/?=
 =?us-ascii?Q?i0a65aiyStmQxGii0kLkJUI9497fK+QlPCqsTnA+1+JF70e/ghWhq5F6ArnM?=
 =?us-ascii?Q?Yy9lPlyHxO8at1RfhBOOkkhXm1hO2KgkGhWGa34kHfeGzdF4AJv9EK+nPwri?=
 =?us-ascii?Q?Zk9gadTl8oQrYnkG7BhbnyuCU6PliP9PhuNXIEYDrdPhKTRwzOI6LNxkvqxv?=
 =?us-ascii?Q?3vePkWNZe2DS83ZaCUR0mp8z9uovPBHjtNpM8vpUkbcFurhQewqJf9kcBJ3+?=
 =?us-ascii?Q?91vYWAz7WvhJEbZ3hO/s3FPzBeI5wyiP/YfE0N0cjLwVzkW2dLojHitpFPo3?=
 =?us-ascii?Q?ULVETeFmrN2zNdtgJMUzlFUSKlgaM1s56PxFJe50UEd46m1Y1ANi5bZT8U8X?=
 =?us-ascii?Q?qYdgS5U+qo9qwhB3IMDOuNMWqr8LMO4e1wI16Tsirp4AWSW3o+KwckXKIXgx?=
 =?us-ascii?Q?cOTbOieBaIzCloKzkilHKq+vH/j0+IogzJhTqFmWlND4bebpS2zIDLxNAzwc?=
 =?us-ascii?Q?1WgEyzedYFUTX0Xhj5eMcSllC1FMI/ZS4qi0bfep5/33TIC9/xPOQjin9+F6?=
 =?us-ascii?Q?iCvjF71C9XsteaeJYvsME5UL6y9be1bom8maBNT+LOyjAVudel/2Cdp/JHQr?=
 =?us-ascii?Q?AWpdCbt4RYjmwMre9W0z4XmaBFFeF6UEajAOeKqA+/MezOYQU0q7XW2/bZ8g?=
 =?us-ascii?Q?Yw3xvjFBDKle5p2QVjcEIe2Owcn1OtR+Qwlj7L0F+pGf4flhb9PWIGwNyrS/?=
 =?us-ascii?Q?JdBG/DqCcfDnFjA5mHGxgAsPvJTM2zNw01HufaUAY/vM13KHHWLFuAVjbv8Z?=
 =?us-ascii?Q?80w6WwC/M26dNpE+S0EZcgKRMaWyhfM4nfSQ8QM2hAYIyL0PjhGTta1yerYF?=
 =?us-ascii?Q?xzacvhwUKvftivQbZ5UBz2R8f/j/t5M=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04ac2cf9-6d54-43d7-8af5-08df56b14419
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0531.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:32:26.3535 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yP2m4F2MRW0A/lp25F0PvdBL7stw89viVPpavTsfZke+UlbXONk3bOdQDXwBPK8V5IBF90UkqUFVkJ2KTHHov8nyl79/zCzSrxmwqaJH+Qg=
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GigaDevice flash enters 4-byte address mode with the standard B7h
command, but set_4byte() has no case for it and sends the Spansion
bank register write (17h) instead. A GigaDevice part larger than 16MB
without 4-byte opcodes is then left in 3-byte address mode while
U-Boot sends it 4-byte addresses.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/mtd/spi/spi-nor-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index c6e5ba4bceb..dc9832acdf6 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -540,6 +540,7 @@ int set_4byte(struct spi_nor *nor, const struct flash_info *info, int enable)
 		/* Some Micron need WREN command; all will accept it */
 		need_wren = true;
 		fallthrough;
+	case SNOR_MFR_GIGADEVICE:
 	case SNOR_MFR_ISSI:
 	case SNOR_MFR_MACRONIX:
 	case SNOR_MFR_WINBOND:
-- 
2.43.0

