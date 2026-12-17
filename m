Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECCB606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 11:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=volb9ueR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 290D740FB3;
	Thu, 17 Dec 2026 11:52:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t4tgS69vn1do; Thu, 17 Dec 2026 11:52:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F01E40F47
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797508350;
	b=AvAAglGPtucmYl+TRe1wrElSmuk4lrNZEZThkjf6zTZtxQVAeUS309lZNp59Twa9Jlgw
	 X1EvW3xruEjpVm2E3KmZyfAAdz/78Su5lC+YJ1Lb5cPu7TWTITGWdBs7/mlCkgdU4FZrm
	 7wUhRpoSIBS5rcITwnvLsW4qxygU0oRD06eeFIIs44cLNN6gEU9a0ll7DF9pOfJcF28wT
	 r+8nL8BfMaWdis1yBk26vtP0coaI/hr3B0HlrVvALNS0+WP2R1Op+P4n9Q1+6hnz43XcF
	 kk5YOF0ddLjkzGMDJBMkdcMimdv8af0KWASj7qKBXBcV07DW2LPfGB37j5EbsQmN/eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797508350;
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
	bh=2gdtLOPQSva61y09v00bDjVYC9P/LxsSaUWeWpRdcxM=;
	b=bb95cmuMpr66U3rThboa9TCocBAAdG/3wKuo/GI+QNniYBnuKoxH8t4B2VZufp/4n6+Y
	 ScwwMq0L0ZxzjTK6TkVX2wQ6PWXMLnmMcDLN1FTzcSWrqo1tJmC24FepkIX1R2zAxWv+N
	 JrQtFR+1XvQXOTgmu++zDSTi4Ad0W33RCQlDfALZZDawhzFPKmv0ICa+VbMRboIOV9aBr
	 Qf2WNPT7LN3aPIo4DwZkeetxzmEMEivO6r79w0QqOgEBCN9wuZzdAv+zRZ+B+eS2uRs2j
	 CuYr7C/0akjVEO2q8kOZHI0b17Yb8nNa+REt539lJLfzx5qjpaQmKbf0Z9FUSTSfkog==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797508350;
	bh=2gdtLOPQSva61y09v00bDjVYC9P/LxsSaUWeWpRdcxM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=volb9ueRtHJcYQh70auMqb5KdNKWcGmhCfRdHWkHxr47xFXbplHDmjHdadoJGuIIq
	 1MluKxi0McBnJB51igTL7NcukBcIkWVojBQOhhWtBQO8da9SmsZ+e7Vdmnxj7cae59
	 7vfa1ACAUqZEmpq0vLjARDg/9BPSuyvm6jb2dFfrYBtMwRM611vJvSBPQGhG3DfftR
	 9TlXlic/hhuHhQ03P2/1GTLhia77Bgg/oJ3+P2eobcppwhFmTCyoD/10agnv/PGCr2
	 qftUoIkzZc/1uwp3vR1jzQkGgfb07qGgMuma8mvUfuvyQ1Pg5TwJJykZjn6pqjoMo5
	 eeoUuNVVulWiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F01E40F47;
	Thu, 17 Dec 2026 11:52:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 20260D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 10D1E408B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TTQQcUt-xJsw for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:52:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B58A140712
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::702"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::702;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on20702.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::702])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B58A140712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:52:22 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0581.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 11:52:12 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 11:52:12 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, jerome.forissier@arm.com, Frank.Sae@motor-comm.com,
 pro@denx.de, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 0/3] net: dwc_eth_qos and Motorcomm PHY fixes
Date: Thu, 17 Dec 2026 19:51:40 +0800
Message-ID: <20261217115145.398841-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0015.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::24) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0581:EE_
X-MS-Office365-Filtering-Correlation-Id: c2647bcd-f52f-4d6c-c20e-08df5c342ff4
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|52116014|376014|1800799024|23010399003|56012099006|18002099003|261028144727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|38350700014|261022105027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: wG6ak5WT5zkoh/i8OOU29D8yuab79y9L7cKQ38atAszvhmazYTwVvOatU3amBIOTJlrjmQRXEYeIcfSHnSnDv3Q3Rv88SAkzGTQB4LC68aU9x8Np/SLvBrldM1PMk+YOKiNsDL1KxnTTNzJxetdltvlopeUQWs7Fjeee6NluTi5L7Re0QH6vEzwPF1JBodBTp/WzQ1CQtCSviHyEbUioFHHuMC6lXMFA86JlrJ00fbioJaNN0t76i7njq4tpLTFgCOiRK9y5mzEdd9hv+f+aA1NO0M76hUM3TCwfqhOTOLd+zqaTPBxToXti+Yx6jzdTJw44PZNcIBiAG0fgPwpF1blYtj1HnDvO78Za66VdZB4hXHayy+dN6VNHeh7PRiX1eEbHW3UHL9e6o3FCXgQ1Toyd48pgKKgKT/l8cNA+KOUbqI/WT+Qwrv4AhaaKu6jAsza8p7UI6dpmY3GqEF4/v8ksnA+df2UqVnHHeFWz8SOcSEsQJQhOvB7JckQ0lyeN6cmLLek1eT3/FyfbaSis10WJVTR3nM0kj6vJG0xULMOzUwsnehCS5HVwmNeQh0Ml
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(366016)(52116014)(376014)(1800799024)(23010399003)(56012099006)(18002099003)(261028144727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(38350700014)(261022105027099003)(10067099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?M8Dpph0HJeSl38HO/DFUatXtjoT6PfGlNzm3nKLvklsV4pld+KoJ6FqaG1Ab?=
 =?us-ascii?Q?oXahvyHkpZlWF2pm2S58WxNSWt6Zj9SZPukqo4p4zWUkX51uZcJZrEcNqscN?=
 =?us-ascii?Q?F2LcKJHqys1/fMJZG/bt8NXfI/+zrMpSnsrE66USEol2TmMropsc3HdHRKxX?=
 =?us-ascii?Q?uxcCqfrz2350X/8H2Z3bOzO56x5drHk1F7INvF95OE1OMzEYLSg+XInIBzRf?=
 =?us-ascii?Q?XUsm45/uNNlAv9rRnjaGVnfkdWAa0ImgKYj5S/3KgwfSgFGQYUN1r2ws81gf?=
 =?us-ascii?Q?y2o/+hGbSnyG4mAUZu4Rhq4pgrsaXgShDvaeaGWIy1NmAhVk8kLX6Xwv5jM/?=
 =?us-ascii?Q?ARrOvMquS5PZIrV38r/J0dFEA1FQwkETfFNOCFA7R2/3KtF9GhKzhUa5ILcZ?=
 =?us-ascii?Q?FM0Q60Y81TQIIVsuEPTCyV/5rhzkX1VgFtRFS54SPol3JsQ6XzbYVOOZ9dD+?=
 =?us-ascii?Q?Pni7hbUXSH4LPCteP+rxatCPFvCxZ4SFFfthrrR/RnVoqlAJY0o1bJHCj9HY?=
 =?us-ascii?Q?f8+xlZAOdGQ1NqIlHiGwr5SzuWRILG95eVbkl+QmfWKxxY+Aupwk2JdOQCNL?=
 =?us-ascii?Q?OLeN6duXoDc2Q5NIeR26eldYxQwW+Ep0PcAFfl9OAEN2HkoAEDoNhN5Scppo?=
 =?us-ascii?Q?cpc2zka4OfTrbca0Zk6gPlKOS0h6HxvBE00b10RvAUBt8Io4TljP5UNwjPdY?=
 =?us-ascii?Q?/dhk+87UOxNpkLVZx4fHFmJwHiSuhx90D7oKpe0fw9p+tiDsuRsVr1m8XH6r?=
 =?us-ascii?Q?wt6VDHxEjvqxQ1pe6Nkwbzb20fiZgByzPqeUkcMx9mhAzA4Kj9Qvdl1Ie0Dp?=
 =?us-ascii?Q?niD7SiRNrTfShUXjdfo66WIwO1fJsBWkQ4Vc9Tqi2SdB0KpiF1mUbRWGq7Ah?=
 =?us-ascii?Q?OEIzlAoes5/RbnnH7/87DYz6LOofNCnpzPW0D8KussW9/wKBjshQ2PmZIzs6?=
 =?us-ascii?Q?Qc2toEpR00rB3ijVDvblDHiAMdCmiyRcL7EuNSHk00M8AY3ogg2ap8eRlHID?=
 =?us-ascii?Q?K5mHT5HA60BKZ7HDqedHJrfRnM7FQcUY1peua9tvcJPh8otpY/0GjY5NqgcZ?=
 =?us-ascii?Q?O16QudhoOfAsjtRou9QSD/C69cX9w/MMFQIBHYd8VFkjWSHxvHQy0bwaxLLL?=
 =?us-ascii?Q?Go9wU9A9Ew3atrfR33GfqRdQ0PPvqmn92gXnDKwb+yhAKizalvKCZxG7MpFt?=
 =?us-ascii?Q?XB68n63KXX2Bhp4tWuHUPFlkLbyGQIOMsAo97ZzvsFUUfUGDVtfqvpGOO+F6?=
 =?us-ascii?Q?HG5m0OemYecqQNInbGr53ozclqRSwUObBEDuSQyly9IEsA1bENi7pGpOdvxb?=
 =?us-ascii?Q?0sBslhJ5fkNVkJpIYBnWK7vdOvUByQklzWR3e37bTe5IVOfIaRe6yoA48VOY?=
 =?us-ascii?Q?y+1jJoNFVAgEqx61ichOQOnRhg+NWp2Q06OyClAx2wkdJqO6z6gUhRWYYPqu?=
 =?us-ascii?Q?59Oaa1yRAMn3kBMFjVoeT1naGECq/ulW8rjN/7vtclPeC9JmNhvnyl12Ar+A?=
 =?us-ascii?Q?3nPffb3HRVMpETZpSPPfudDoJNI6eQFsXgrV698mAjnXG/8tQ9xgzbXjUlXF?=
 =?us-ascii?Q?FxpgpQ0FROhw9+xT9iuXGdUnrawMkxFC338untKCb6xhVSxBdGsDGEEpsDKA?=
 =?us-ascii?Q?aKtpnIlARMasZW94B31JsIahpol1NSOD34SBTq2olriu18FBY0Q1VtHSWSYG?=
 =?us-ascii?Q?9eORMqRPu/IbLdCRYEAQ45II3ydil5hD9lRhlY0qB2mcVRLFri7wnHmWPS+g?=
 =?us-ascii?Q?sSdOvkOggEB4rVtoIg5sFfBab4c14Tk=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2647bcd-f52f-4d6c-c20e-08df5c342ff4
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:52:12.4327 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r+Yp4CSu8DBP8YHnBreazQtGfFv8eaCWLem5DnmxoxlreP4I/PMCMgDVCyJ8T9jfrFzQ0SdhPZeapI3ubKgqLh7Hf/Nx/YIlIW1DjeBx4ig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0581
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

Changes in v2:
- Patch 2: keep returning -EOPNOTSUPP for interface modes other than
  RGMII and SGMII, as Jerome suggested.
- Patches 1 and 3 are unchanged.

Joshua Yeong (3):
  net: dwc_eth_qos: Fix the FDT_64BIT guard in the invalid address
    message
  net: phy: motorcomm: Only program the RGMII delays in RGMII mode
  net: phy: motorcomm: Fail the status parse on an unknown YT8531 speed

 drivers/net/dwc_eth_qos.c   |  2 +-
 drivers/net/phy/motorcomm.c | 22 ++++++++++++++++------
 2 files changed, 17 insertions(+), 7 deletions(-)

-- 
2.43.0

