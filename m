Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F06E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wjxbqc9B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D9B060B1F;
	Thu, 17 Dec 2026 05:33:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rvQCCUNeZfjn; Thu, 17 Dec 2026 05:33:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5222C60B8E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797485603;
	b=MQXN5InK24TBo0I3m6OZz7isLeooFMwvyV6Rlol1SdbSsjWNptza36sRIB6E2LeStnzx
	 Ri212gUXECXguAi2HmL04AUaNNh3EPhbHOWxTFNhx4aXBUDexDjpphuT7X45uqTNhLvVN
	 ySiCzCs8U0hZfUK/4FHD3AP+WhvPY5AOuBd+i3BKxc7hY1qT6CKPJ7MX/s/UEYoeg0yqZ
	 5DSTodxvXfPXgbTD7lSxLDZ1/03WeFkyxtP8iVEwUcueoQIc3HBX/Ipl1bees6bIiboE7
	 OhRWR0H4AGFoP5N/zGGzJA9H6xprvbiJHhgrdWifXzQgI6jzVo/aYdOrFrtrpH3iu/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485603;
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
	bh=6TZESEPYJ+n8bQ+u0EVHkhEZy5o91ZjReX3DYtL8BtM=;
	b=ciqEqm3csv8re3O3jPTgmBD5w7o+5/MQjCy8tcj8fDT3UDzzbnF/oXBKDUfomEfcTr45
	 FmKVfX096tour697oiG5JMCXilSykzCCRXx4E01KbUXXi66EyLWf3ZIlev2EDvOXBRODm
	 uRUzRqOKUqjrdvPKvKOGywRR7KMba+Al6O7ej+pkZAxfhi4ed95R5TfJn3ScqO4xy0dAU
	 qU/quCdzX9hdxPb53uqlvxJfBCDzQ0M5KlaeIDUDYbxrX/4v5sAZtcUZ2s32RzghrrhZD
	 klfMIPcyzlkk8F+OPWHxAnm8u60AFFcX8vwz+1NCTp85dy9iUpuQ00TTqXdwzhnxjZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797485603;
	bh=6TZESEPYJ+n8bQ+u0EVHkhEZy5o91ZjReX3DYtL8BtM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wjxbqc9BE+2Whbe6ulRitvST49j8A4fpP88yCL9DK7li6EqAlL6S2wEHtTRlwaSXy
	 GnKloW9VK4clHS1MxYj+xvylUtfo63k1htobdhd+JNrvNWMEBYC3npQlOiivFfYPog
	 kqevw81TI7TuvRHCHu9M1v4z9+I8AH/HoKv0+xCUT4FUgGPpvrIkZbjVrc6yFt+KOX
	 aBJpCPBEhmwU0/sFL7uA2Y/tqbC5FNNdNAPncKp9hGmhpfZ3Py6aRRgGyLXe+LcLNi
	 +mS8/s8/nAKqhLczAtWak0YVcD9LjITqkc45NzUJjQLc4pCPjWKJme/UQO7XSfmzOV
	 5iRGYZjvYAbBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5222C60B8E;
	Thu, 17 Dec 2026 05:33:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B4FD105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40919401CE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iWSMsErFpdb3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2EDFD401E7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::72e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::72e;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on2072e.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::72e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2EDFD401E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:14 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0629.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:14::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 05:33:05 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 05:33:05 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/3] net: phy: motorcomm: Fail the status parse on an unknown
 YT8531 speed
Date: Thu, 17 Dec 2026 13:32:38 +0800
Message-ID: <20261217053238.3855619-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
References: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0629:EE_
X-MS-Office365-Filtering-Correlation-Id: 897a0b08-a62b-4f49-8701-08df5bff39a1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: KQRpwCiCHsufMnHmrWYwuFyBMV/g8fyC4pDhoX6xf1uajPTeOSDr6YJCqDK4J5Yhx8Z2oLe/e5aUmzQWv+kIDgKTA4ODRXXZILR6+OHOdbP1Q2UKunIEmTx+SMKUewv0d75QouzIWntbcusreK8qtqLQzAeLUYoCUMgiGF6XhvLDf93/sdlH21//JoLDycpTUULvpNiDsqC5mKrlsfiQxZSSRD1XBpmZ7xLXz2cM3ftq7uWU+34dnCvmUNiwuCDfZVjmOWlyaCscDN+JDNuoqTXs7e03tTffmXhTrJAokoDdbfD3aBDWwrafucFhwstjd3tplYhsVOJDhKlC2jfYNh1njBJhMJFSfV8Im76lYfKj1E+YjdSq+0hvpD1OMCl3UYGAUP8n4Se4dETkzmqorqMRcoH/GMr7dRMH/qmTmKAlypx7FiVBfZeXKquoHKHoEVWPIjIDU8prd38quwrakVXueutznQzMsS63U5BYSWC6rQFlVGfQYgs7xKmfHShuu/+I298pvSlORVmCfKuEKh3c9XotlZxbwt1DYWTq14M8kFJ+9SK9U96fwMCKzx0+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6k1FJprpGs4KyYJ0LhRHArxsRk/N2jrWgbeg5NwuafklA+OvqSd57GbAvifo?=
 =?us-ascii?Q?IByUB16e9o8gQqhCW2OT7mxTXWk6z7bbkbrB4dxCbCNnvgGNNSJic9qsFdcW?=
 =?us-ascii?Q?KJpxyYGDDzIU3Do9GSsAw5vdRurcciW7bMONNF/OKZW0ql+4ivomGG5noxt3?=
 =?us-ascii?Q?SY4W8T6Rje3su5buuLcGOIKoG4JcB8dt4tx7AcmbtH8G6zcV+zO6ECkvMv/c?=
 =?us-ascii?Q?fjC/WW/gHk4rp+RRrW2eF/0dlZ+cjnAGoFuhGILeCyMiD3icbnsl2LV5dUdw?=
 =?us-ascii?Q?VXNx6rb94aMdHhzWZS/DRcocEOxn12BruUIuPp6pqBErN/UfKiNBBam/1GxO?=
 =?us-ascii?Q?4HYOScfgdxdjH2c+KpUXE5NA5BeBRl2KLUlvdrE3soXfX8Y4XzsnZONxuLE0?=
 =?us-ascii?Q?iSxjG1pL6JYzTD7AMTBn03tTuxevozO63gI68pqnbk1jOBQgJ4e++crP7cXS?=
 =?us-ascii?Q?s/f73joZFGGPXBikbolJPei7tZ0d6ZwUbj7suebODF9PdwFbwgMCJbq5yE3K?=
 =?us-ascii?Q?WOnKrwf1bLoad/qUyySOFQeqZHJr6YGxqD4bC7pVB5xDU3Y61kdURbBSHBOi?=
 =?us-ascii?Q?K3tPu+YKe7edT/CSJr7E4JJqq1cRjuXxXw7K9ypafwgz1c7rdKIPjBTgZbgx?=
 =?us-ascii?Q?b/sQ6p2J0pBoD1sUVoG5nM327T0n9f6gZbe5qUHwEE76l2BkQV8zy3ENTrhP?=
 =?us-ascii?Q?eU7upOGqm00l5O8CrnoXcenjDSF1+XM2g/kW8h5gcy91++hTKSemAZH4M2cq?=
 =?us-ascii?Q?XZHpMwwLAzOQ0VPB5tF9Ya29au4GDXe7sGwzQ61H0+WchBHkm82lHirI3HpO?=
 =?us-ascii?Q?OpM9ZKRnExnXbNwmT8saUNza6ihxLiIFX8BX74KGuDt11jz/i6yXWZA3R4dM?=
 =?us-ascii?Q?hKa1PXcRmxhzy9UgSNEi6niNWtXL7mCiU954lhsYs1WkKQ0Jk2+xOCq5iTNt?=
 =?us-ascii?Q?y+a0aGbu3s+nin5ETpI44ZfPIuGy37Z9DKnknBDIB1bZzHSVFGLWyxK48Eow?=
 =?us-ascii?Q?37WBU7a+5s9AUzSjGcXRuQrpa3zHv+13MXyz367CmTRCyoNKkWghGRnNw9Fi?=
 =?us-ascii?Q?HekCJEoH1nRVOj3HzyosXQmM2iOFOZE2R7b21gMu6X1VEQI+ACBc613UAK4a?=
 =?us-ascii?Q?85Qj4JhBr+NRzKMIGLnqv+Sf4mEtbl9BC9cGZP5giB5ZE6lF3EHbmsxln1yk?=
 =?us-ascii?Q?DZ2feq9wlTxsuiTatALUeej7a18eL1jGe/wS19vLe6VsBPsq5sxXqpK+MpwG?=
 =?us-ascii?Q?RNiOZNcm1ECJ5EfC+TnUu1HKw+GqlkI+aqB+v4T6xw8sZZ7bM7iYiRFOZI1/?=
 =?us-ascii?Q?Buq6Qc05fuFJ8Dw9TDZkNBno5SX8nntvDhZ/QG5lv/g8PPDNqNieNHICa5IT?=
 =?us-ascii?Q?Nll6laFxIXB4tJfe9sxTtUHmQaVbclIXrmHlEXMeq/yGFmjlEOh17eb3y2OP?=
 =?us-ascii?Q?aF6zZwfyAHEYTOOPbR/eHf83dktCG4dWyw90iwxPKItLaWpAUIbTGF59yh6v?=
 =?us-ascii?Q?Z6QBokpesvDl/v+fgCs8fFpkQyC6RqTkFRJVr4zZMXIpW244E7oMFxDCsttq?=
 =?us-ascii?Q?Ya96YRXLkcLyUcVC+O9wqfjZElF+LGmzmAOAv69PM2S5UJmOnYuxNk9ec+EB?=
 =?us-ascii?Q?IA6lUiMP5E50+bHMz0Q7vlBPuMKFDwl0ycSZufVE0hJHgvzXcpmqfieTzSUQ?=
 =?us-ascii?Q?4M5h8mWXD5zXD6SoZLwXY3mXrGFQg99KoxqqJ+vRLBa6wswni63+ufnRsFrw?=
 =?us-ascii?Q?FkUqpJHV6lG42kX+Lf9S6yTTy4sZmCk=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 897a0b08-a62b-4f49-8701-08df5bff39a1
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:33:05.6269 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1vNUtAWH/iWAHZ3DIU7cgHu9fSLvDslkW3miEdYGt1f2sFS5GxOhAPzOG5unbcuYSlzvA9S84R8jwEI8ITOguk47qopa/fIksUr5RJRxiHg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0629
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

Commit a1211a5f6bf6 ("net: phy: motorcomm: Optimize phy speed mask to
be compatible to YT8821") widened the speed mask to bit 9 and turned
the default case of yt8531_parse_status() into an explicit 10M case.
A status that matches none of the cases, such as the all-ones word read
from a PHY that does not answer, now leaves the speed uninitialised.

Return -EINVAL for it instead; the callers already treat a failed
parse as a failed startup.

Fixes: a1211a5f6bf6 ("net: phy: motorcomm: Optimize phy speed mask to be compatible to YT8821")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/net/phy/motorcomm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
index 5ce4c1535bc..fb0b1d6d986 100644
--- a/drivers/net/phy/motorcomm.c
+++ b/drivers/net/phy/motorcomm.c
@@ -410,6 +410,8 @@ static int yt8531_parse_status(struct phy_device *phydev)
 	case YTPHY_SPEED_10M:
 		speed = SPEED_10;
 		break;
+	default:
+		return -EINVAL;
 	}
 
 	phydev->speed = speed;
-- 
2.43.0

