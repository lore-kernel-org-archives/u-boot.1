Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D751A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KCOPM2TT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D2F0820DC;
	Thu, 17 Dec 2026 05:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lvDeWlBDThU0; Thu, 17 Dec 2026 05:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C960D82090
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797485600;
	b=sGIhYTXr+z60SysXdAIrQCXbPjsijIKAGcoC5Uit6i8YMxD8pv3ViYIR7U6+XvQ+tGDF
	 2nMQrRd1kUdzhPFD6e023Kx+vh/+z9kF5XQr1BAWa/jtMhm95zTrPrvklqaJMpjX2ItLS
	 6nYbpTmJ85joU+FeycEr6YChrBFEDQ34FWxXE9hQNaICJyfcUDTy4qVYFvOciDYnXUqcF
	 arTGvWOhUi/w9Z44FAiw514bnDowepxisZLTSLb1MHsFc3bfUro3Ta3UfjERz+u2E78Hb
	 PpQQsxiQP6nRb6pQO0umWW+WoAkxdP4GROeGEIAvGuEh1r06FzsFN5dvpxhx1j4Dy2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485600;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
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
	bh=yRxDv3cO+NAHUlPAx8NFxBVvCqZQ6twwLTCbqXC70QQ=;
	b=nD7vzrtT9zZdY8DEtFNjAho1fRdRI+zLomJwtSqoLBTVHglGZeJxscZ6VvcIT7wVn0FY
	 aOuI+UJSmZv+4Fh2AihyNnOQk+gOxiJCpv9g1r4i0adkPmK261cFhD/bbfhtS9QQf9OSi
	 n+86ggPqAbJjG2QXuEYjmiOAsxTEwE4II6gaJb/TMwtLYbU1zyZw98GasCsMKA/mWZx2s
	 1bbbotfIztpbjoZYY7ze9TOfQZOxhbdM5KZsX0hqkFZam1kIERJNSEKGkRH9yGJOJMOLl
	 NPT5p0776lAAtZR8I0iQFczChBTqpeQltOreDMZBP/bNo1EioR9x61UsAlQparauHnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797485600;
	bh=yRxDv3cO+NAHUlPAx8NFxBVvCqZQ6twwLTCbqXC70QQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KCOPM2TTf8KcKKmFJQLFxAuNotn6WKdjURiMiAehsqcp2nJNJqA2xP2WxMxBIbf0V
	 uDZEb47lptz6L4Vy8zXnB5rbDD63vUj+UUZv5Qd/WMjBHL7BlmCTFF/Ca6IpYxk8Cl
	 eYNdlKXGhgAZYPHcpSvHx2NyJtJHjCGGKUmBqCxYcOif/Ui0ZvBLD/ofIXLf9qjvsW
	 ROGigPOPZWlpHhnjSBMb9X6jt70F2xwCXQB0rc3oZLQgU/iaURdb5kkYFqGbzcrPvS
	 jhacgDz6V4izDoZYSv1O+yj1qT87kP0hLwU39jIbwAVJCCadYr8BJ7yNlAXUkWPaGM
	 9x8R4b90vgQBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C960D82090;
	Thu, 17 Dec 2026 05:33:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 778D875E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5DBC440200
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s1ApLPSDWD3t for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:33:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CACDF401CE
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
 by smtp2.osuosl.org (Postfix) with ESMTPS id CACDF401CE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:33:06 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0629.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:14::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 05:32:54 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 05:32:54 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/3] net: dwc_eth_qos and Motorcomm PHY fixes
Date: Thu, 17 Dec 2026 13:32:35 +0800
Message-ID: <20261217053238.3855619-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0629:EE_
X-MS-Office365-Filtering-Correlation-Id: d6e75ddf-a14b-439a-26c8-08df5bff32eb
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: 7hkB4gSBSVjk5CJ6OWgnFb8OJp4cmQ8ovVLzJwDDjYS9C0W5sbeMfCOEjzTzizfIVq2Q3cYW3qtM3SegbFQF1tTQ5rQRXZ56dx99KSjzaKDYvyzcTZq6xSPDiFeoSFVBGoeRchraxFAWvJ1B9G9T3M/98QqaJqvUDGuQzIr8xV1v5OIB1KuoCGPPOjL1M/cMrbtwEErCuQuhMAKW2WUyOWigWopdbLsDtY9obHetIjM1zzl4us/Sara5+Kj8++V9G/Ax+az70ouIjp9LSkkruG6P5ad7o/umnaUtPJ80NNOcFmekq9cVH8yScEWj2Acemk0QoqVqeAser+RX1zY/qbSxxZapywJXPjjuvGmHFMQJ1pnTjFSzAGhNjnrYAh97E4FjLqe5MoJDX8Im82Pi026FpamYDBQsWQemDiCWxB8gOT93cxBDXcQuOA6hkHi1lPndbvUJ6HCNL8PR6Gw91n33bzLAcwozFgXO/wqhCxMPkx2NXHTCvevOPZfuAKaUt8LnXu2xMAtXDjw3/PUJah23cgeDB7QFpUw/saOj17FEBn2p4o2HtqLKA+hb8hwr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mk3B5z2TWsJ/PjisNagTHA/PXiuBKnfYUeD+iNUe0XUDX9AlAAx6+xCgwi5c?=
 =?us-ascii?Q?MvYWwhQyhFtEicJgB0ROUpqMnBn1O8mbYmmjLa+5oa4WGHQT8f2f2a0F/IMY?=
 =?us-ascii?Q?WwoDYjSC6b6WP3JL7Dp94wxyJc0Btw8mOMpPOFI7oa8XiBOEBSS1xoYz+NkU?=
 =?us-ascii?Q?2aoOKug9DZuPgldXYHx1nsAnuJnyTI/gwl4Bw1Li51SciBhT2UfqTvkg2Imb?=
 =?us-ascii?Q?sNNZL6wHrrwaTuev8fGVGDQxq1v0zcmGsDZEmHRYmnr2canKLGYflqhDK9fR?=
 =?us-ascii?Q?gbXsSS2LllKNsRKmjL6fIlq8dkI3sVooetP10JkNtXJE9agEvDM0h2POx8lN?=
 =?us-ascii?Q?cLJdNR95dvhPOORzvxZruYm5V1ko3xMaDmO+O/fgodyyP+4LX+SQ4OK45sWp?=
 =?us-ascii?Q?xcHUkG/N8/bdf9MHQ99bO0HJKwxS3PaICk0o2Du3QU658AgqMpvNn5KIgPrd?=
 =?us-ascii?Q?FxM83FlGgftP3ICYKGcgBLBgGhT3L3ISs1jQ6MGeUZMtCtpo0BdZQxbjet3F?=
 =?us-ascii?Q?4J87m/OVvwxbcXzkwPVEadzp2vqgLE6VxPP5UH2OxmtUWhfxWKphVDHdlKRu?=
 =?us-ascii?Q?MvwR1fSdlS0M8ZMWkleMbJ+fU54uoCAdo8zAkGgxTE5JivCblc20ENvUUlJm?=
 =?us-ascii?Q?VamWFNPhxrvUzPOKY0cVmQrm3QIIpfBfF0fUY4bHKlmp3VGc+unvOeC5QYR6?=
 =?us-ascii?Q?YO/eJT32DAou+k8Z9dvjNWKbgh1GH68Mt+5CkdUj5FymbrTaMmfk7cW+PN+J?=
 =?us-ascii?Q?4urUeMw73tWL4BQKUuyKGsitl4Lu+kewF5j6f8gBoz7Qkd/dozqA2dMcmqzJ?=
 =?us-ascii?Q?qwK7XPX4SC3a4eR2FIfJnbVpfN98hx266x+j76FxSSX2JtKBDealp/uycClu?=
 =?us-ascii?Q?3+QJLmun6mX84QDTfj2m/dYZJ74QSn6H2FSqrI5h7zWzSK7LPwibgUEPV05N?=
 =?us-ascii?Q?StnojceSZCEAobeFKfJqRnvonYfXc4/3QH4Fa8+XHhjGnen6tdw79VyAvgQP?=
 =?us-ascii?Q?vqg2+55T7MzPOBG9vqOy6dr60Q32JXg0jL39uti/5fLBTvL4WE5qr+Md8xzf?=
 =?us-ascii?Q?S6WlU+Bf6PvPP6GrGa1VxLK9EwZWRF9HkUJP46P7A5gx5YZdh8FFNpEYSgbW?=
 =?us-ascii?Q?5Ze+NAq59N+MHnkW3tt+c9a/J18Mud9s72zcim0J7wOK7z24jBDkgOKdu76T?=
 =?us-ascii?Q?dzAm3DOkQro4CQU+ERs5GA1FSwMNWqgkecfUvbgtuvPI5zvJWoBHu+v7vpQI?=
 =?us-ascii?Q?BJavc687jQ2YmeYE5nCvRyr0ZuEc7q9WrB0pFGuLFg4XSGXc9bECeLeUxYBS?=
 =?us-ascii?Q?OKNF/Xr7HyPdNfQQRKpCyLhECQzyiCg8YL5QYyg9zdj7EJMxwWDU5ERckuYi?=
 =?us-ascii?Q?w6Pwt+CdtpfFuVj14pwSqwFHya0kHwpkt1RXjJ4RdDak/zR3AzJt0p2MNI33?=
 =?us-ascii?Q?ruSIO/bv7etUrWOnufhhRzNdzY61KsxmQDcYdlwsHcpSdyL3ZH6Qq90qilq/?=
 =?us-ascii?Q?iJe2p0FlhHCtEh9+EXCe/N999W5PrJwlvQWdSKWBwS8T6lPx900rjsttTD1a?=
 =?us-ascii?Q?WPFmYdqMEISAQpqV/pKFPR0ohheA/B0K/jcmaSf8JPV0aV6eDbM3afblNq83?=
 =?us-ascii?Q?F8Nd+IXXQtLoNxYxeIYQIiRWRMbW0+2r4pAwAhpVMLwwC2uEDHSosvRnDYyW?=
 =?us-ascii?Q?W6PwJJlXE4WlW6BPrS4tFCKWmOV34gjkMhQdtKAMN2VZvt32ByojaLbjQzlt?=
 =?us-ascii?Q?PuGsE+1wwxXo3iR3pbbPiFGo8ZW2m6I=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6e75ddf-a14b-439a-26c8-08df5bff32eb
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 05:32:54.0896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WfePiuKQO4n78rnYieL5wPne91Pj65NBWKYn6At746mODJCBf7Er21x3erZwG724k99yftqqUfrqWGNTUmDp1iSXSZHygEuNGZRgliKDp4c=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three small fixes found while bringing up the four EQoS ports of the
StarFive JHB100, which use RGMII, RMII and SGMII links:

- Patch 1 makes the dwc_eth_qos invalid address message test
  CONFIG_FDT_64BIT, which sets the width of fdt_addr_t. It tested an
  SPL symbol that does not exist, so an SPL build with FDT_64BIT got a
  printf format warning.
- Patch 2 makes the Motorcomm YT8521S and YT8531S work in SGMII mode.
  Their config set up the RGMII clock delays whatever the interface,
  which fails with -EOPNOTSUPP on SGMII.
- Patch 3 makes the Motorcomm YT8531 status parse fail on a speed code
  it does not know, instead of leaving the speed unset.

Joshua Yeong (3):
  net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid address
    message
  net: phy: motorcomm: Only program the RGMII delays in RGMII mode
  net: phy: motorcomm: Fail the status parse on an unknown YT8531 speed

 drivers/net/dwc_eth_qos.c   |  2 +-
 drivers/net/phy/motorcomm.c | 18 ++++++++++++------
 2 files changed, 13 insertions(+), 7 deletions(-)

-- 
2.43.0

