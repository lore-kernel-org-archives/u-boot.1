Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D720F606A691
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 08:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vamy0Nfw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 323C180C5D;
	Wed,  9 Dec 2026 08:40:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bsgZRHfgVlNs; Wed,  9 Dec 2026 08:40:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B073380F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796805637;
	b=eHh+DJPOVnDavk/PW7Q+2py2kd0M4Zd6yf/2qAlA1H6vzvotwzAj3/n1Nbj2tQWsJBmy
	 /D98gNmrj4CjF/x/7AcGdbgfzGeIarQP96oB32TuVyFDj9Ohm9Od46qfmKo1IquvM3XD2
	 YZX7GSp2abC9W4WR8C4H4b/ioCcXsRfX8sxgVoqQjUXqiZ3IcxNvws0gWgPh885JE2ZfU
	 fBfLqHsa0m1Q8xInaZRJ93ePf9k4io4bJka4FFNYJc2dYK69uKQBt9EYrm6GbRvPdDNi1
	 T35RRLRQqpVQvjxCFRiDCkgTF9isRfpCMj+mLc0Bs8BHYss7IzaisfEv+u2B1s80x3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796805637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=W+Xbh3bGJoddbRCgRKfdO+reybbgYvmRRi9rkXHHIEo=;
	b=J4w0D7hhuCqibQxVjx5pbcUHDHROo9ZTlscmnM/zU1LDAA2CzTptY3niTOdQJ3UsLHtf
	 pt82fR7UCxk9zyc+cKgZ9qXj6r3oj9clJzsTeX+tv/6Q7YfBE6kseejmEw/grjV727DrJ
	 YXIlA9tPFiI+6qADS90A5hGN8vTkAOcE400+JpWSJXvuKySqF2clb7qcoLWhB2W3Z70FL
	 IlKTeg6C2wgAYEClLWUl+9xgBUhenSsPAPmVlL9HINaonJL8M2QGOLVMSo7VsnlysToBo
	 8YMdHT9BhYBOmwfBHUYfzyMVD7+ePfEulkG3lDNI6MQuKjlIEdu4MFjJwd8uJhjplGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796805637;
	bh=W+Xbh3bGJoddbRCgRKfdO+reybbgYvmRRi9rkXHHIEo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Vamy0NfwsRGaWZZsbb9rL8ms+fv2/ix7QRz7Jlwe8G2umNknhimu+ZdPT19r5ebKv
	 PPcGCwYc7oH1Z0LeJ1xsTjL0o/xGCYFaPLZLsOWzOvk6mERv19jAcNQZZSpS2djKSF
	 auQigPckaCWLfWT7iqdmnQTJ05Ab2/1DtKC7VWWEr74/+i9seEMMo+aF1Fmo7th7zz
	 7Ei6NmZpDw/4x692ghIXKuupZyfzHMgW8oTAwIGM5sBT68ElM2J4IDa/hMbHuYnCAx
	 nV16nnU3lQd6suG8sQdIBQ0pHQpK/A/Mz5WIXPHmzbvs2HMvUJQNIV3TN/aotY27im
	 3REr4m6gOO4mA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B073380F19;
	Wed,  9 Dec 2026 08:40:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C3621C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:40:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1D4B560879
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XbvkF3l6yn12 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 08:40:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADF0F60877
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::72d"
X-Greylist: delayed 1777 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 09 Dec 2026 08:40:31 UTC
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::72d;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2072d.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::72d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ADF0F60877
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:40:30 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0534.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 08:40:24 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0639.017; Wed, 9 Dec 2026 08:40:24 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, quentin.schulz@cherry.de,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] dm: read: Return u32 from dev_read_u32_default()
Date: Wed,  9 Dec 2026 16:40:07 +0800
Message-ID: <20261209084007.3181029-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0014.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::26) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0534:EE_
X-MS-Office365-Filtering-Correlation-Id: 38440382-ee04-48bb-28cb-08df55d01123
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|1800799024|376014|6133799003|18002099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: S47aCRniY/usCtcimr6dG4WEuuOnzmlVvmiIQZn8NF2s/neld6CyFU9Ljtxe9y+eBdWgRmEvDoitfB3vYeo5ADpYEPP36PqEN2s1ii4VBWQgNl9TqOLvc8I1KpHsAkN4bQhtVydJeZts4nYSZxn14UdTGSEW4m5p6xiOP+fLaH8BtfmC2HlYQm0sO0W5QWxrtGgYIVuSVLIE5Zzr5Zhl2QccKVLik5MDjNmFr6xk4NHXjWJLOcxIPqKkjf+Qxd2VUNmAe4+yGdadJZSt4U4ZTx3PO6xnNp+HZ831r6oYBFSfnWjsl3EOqv+EMIHqUX5XPKXoBzIDKwzc+Rjk8l7idCeBgg/vc+jvOK/gdSxid7rdITvgJGOvBFQS+XSnaEFgKQNCwq8kK/Hx3vRa+aAjohT22TuJy/3SGYNKnKorhgJ1CcgIOZAZqFXR4LnaqcJ4dfVypJP+FeGD74Nkx45UG3qed2fSRO7CxWEUCBEe0WodHlAu1032xH03KRj03ZodlJJz7hjw1edRv5MFdEkuymeHniQvyGACewXFiFF0n8VTMN+eZ5zyJUy2VDHPVvfH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(1800799024)(376014)(6133799003)(18002099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lRzAvWnv9DD4sj4SR2yQjBeGnc5IOJAJCk6/C6cb/tv1m+w/oq6jMjnVYeyA?=
 =?us-ascii?Q?vKPJ6OWYRqN+wCJVE7I0E3Hwh/2AzNUSCrl9ITWkOj6DSzdDcfYiOBURuzmV?=
 =?us-ascii?Q?pGcu37WqOjBLOt1GpEibgTMOTgKsGxEbl77mCUMSDMQnaZTOJRUiAWHwarzv?=
 =?us-ascii?Q?cwoOepAUMfIF1yZitr1/UQmdYQoP72onoYo5ibgZumraX1GF48dtD5TGCSKS?=
 =?us-ascii?Q?k4OiB80uF4A/PXlP1dqscI5pqdNooZvFB7Zxo7pEdFW5YFIe/8PaEpuAJmrv?=
 =?us-ascii?Q?N/1xZ/1kK1MsF3CQGEoAqU61FylYm77MjQJthhx0Xn8n+d+i1YhOl7Y5Q1P3?=
 =?us-ascii?Q?vQ31tglmYZP7Aag33yFqpPvvkn+EUdzNkOMZKRVQ/RzVKe3IRJh9KZdfzF0y?=
 =?us-ascii?Q?lJ8/snerFmAOqDz02w3hup1w9n2yUJlsSZ/+n4HPakkD2lNIF14btsFx0xSw?=
 =?us-ascii?Q?/dU9npZPmDQflpjHfUEI1E7shEZY9o4RzFH19MAcB07Sz1F5IR+xJM8adxTn?=
 =?us-ascii?Q?gpMSdts/4xQOOlUqb8dtayZS7i71zD2bpRv/SJU/8s0D76Lc1EybDFzX1oeC?=
 =?us-ascii?Q?H9rACFk9q0JsZ+NGG4dTeNccD4/spaGlzs9TJRBfjSc3pUlROIqVoZFs1LIg?=
 =?us-ascii?Q?kSB+VVyzh1H+6asfNs6A3J7GFOLn3JKIhzusUCPxyD1BYytCo/k8TDI409c/?=
 =?us-ascii?Q?ds2ohgj5TfR+fkzunEOLyLmqKmDpohjFG74+xxAygPaM7yXJEtrqCiOxP4uD?=
 =?us-ascii?Q?+iYzwiV4HZeUT9TG2CTyvqUmRDMXEXHQ7RLbQkagcGXSQtx6SV3tW1U+XFzM?=
 =?us-ascii?Q?NJetmIx4iYUi9d/hwLllF/El/CaU/g6Jas5rC/MdI6PP3MV0rYGM+wuLd6sh?=
 =?us-ascii?Q?3qUhP2PnwEfHa5UsXwEFbOp9/QjqVXG7piyiRtPyFvKjmLsb4QaE0VCbwP40?=
 =?us-ascii?Q?3dc6/JFTss857iZ4gQ90kMXu/BgZ3Vm8TwuCof/CruE7pn6zGHKbu4rU1Q0z?=
 =?us-ascii?Q?LKCzs9rJB+W6fcC64IkxazZyIKA5VKf7z2L/T5A3qMsMDJ33XPDXR4fwxyF7?=
 =?us-ascii?Q?U3nyV/CdO+MlPyDQpXTL/M7C50upnwmY1PldzIB9Y8TYHmgKxBKATd5LLXKB?=
 =?us-ascii?Q?bTuflaotyRNLy3K46tVr30NivDmP+keg8t1gNodUjaVLhTzQMQFzsueZnu1s?=
 =?us-ascii?Q?LQcc3rwtgzDNepMlUSH31SlXD5sTdnOFK/jmqRLwOeB1o5zNCyEGX2mJ6W6E?=
 =?us-ascii?Q?FSeRrAuF1xixYz5Wuf1PF3huGqZqE5CkWc21c0gUIVAd6QL5zgBUcVrRfDOl?=
 =?us-ascii?Q?82EOAgiGUWvEfst2QyBMd2FqNMx9ZL13rFmhNGwoGis8iMLddU3uk6iq9aRB?=
 =?us-ascii?Q?sPUaNWjH1qrWS9OdvcWPja78o2eftz/uwkqvokH/rmZzAB6ZfDTwiebRxszC?=
 =?us-ascii?Q?eTtrbqagtJJVXalV0Cz4v/SsrBRXL++XoLWYOEihmN7KhOlGaRzkZB+WgEe6?=
 =?us-ascii?Q?iBHAIt83OVwXxCOfb1Wv+3sUkZKDlU1yi1+RL4w8WKWJx5DyeewAQzh7IzaY?=
 =?us-ascii?Q?hsQiax1fybcxtt7LAyTja2mzvv3pDzPBVDcpHsy01p+daDI+cdJQPvVs3NBm?=
 =?us-ascii?Q?htq+X9KW4n79XdOfJbIt9Se+d6rTz2AFajdXzuayvfjKEPeJv8f4RBLFQnjF?=
 =?us-ascii?Q?NLGneU4OCd4r7TuuGTaEyabr9sOeAEaaoYwltlqRuQ5zRQOHZRB3OHn0kpON?=
 =?us-ascii?Q?JO9C49UUpZ6sj+YjiUTErHe+0WIXYEc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38440382-ee04-48bb-28cb-08df55d01123
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:40:24.0902 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bFKrnUg3DCqUM9n6oCAsLj68v/J55xmA/fofSPRMW795oQqvIoz95c9EDKPbiefuOa13uawBUtNupwIsU+qEy7l257ZhAGmj3vn4cQ3lqWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0534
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

Commit b4b66e2f298e ("dm: core: use u32 instead of int for
dev_read_u32_default") made the out-of-line dev_read_u32_default()
return u32, but the inline version used when DM_DEV_READ_INLINE is
enabled, which is the default without OF_LIVE, still returns int.

A property holding a value with the top bit set then comes back as a
negative int, so a caller that checks the result for an error sees
one where there is none, and a caller that stores it in a 64-bit
type gets it sign-extended.

Return u32 here too, as dev_read_s32_default() already does for s32.

Fixes: f11c7ab94d2d ("dm: core: Add device-based 'read' functions to access DT")
Fixes: b4b66e2f298e ("dm: core: use u32 instead of int for dev_read_u32_default")
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/dm/read.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/dm/read.h b/include/dm/read.h
index 12dcde6645c..67bc74e7308 100644
--- a/include/dm/read.h
+++ b/include/dm/read.h
@@ -895,7 +895,7 @@ static inline int dev_read_u32(const struct udevice *dev,
 	return ofnode_read_u32(dev_ofnode(dev), propname, outp);
 }
 
-static inline int dev_read_u32_default(const struct udevice *dev,
+static inline u32 dev_read_u32_default(const struct udevice *dev,
 				       const char *propname, u32 def)
 {
 	return ofnode_read_u32_default(dev_ofnode(dev), propname, def);
-- 
2.43.0

