Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E258606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mWG/VBqH;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kTOsf1J2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27B1680AA6;
	Mon, 30 Nov 2026 06:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rydKQUvnqK_Z; Mon, 30 Nov 2026 06:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6422580A80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796020188;
	b=N6qco4AaePM9Vg+G1dqKR9H8yEe6GiahjZZ3AzU0Ch0kS/DI6dnlEjOFBBX2nmIwFfcn
	 OlRN6k6d6qg41pOx+V4IoseTCahgvSBGjtwoPYqOXaDAVVUHG1he1DVtZShwvq+XpZnld
	 S4Hp+5VFtC7AKTknzWXeKkasiNC/zTYIQMfVkuQUntDx3mNouIlpWseaoet0Zu13AGRz2
	 k6CsO/fhxV0O5uGymagJQn4m1LDFxATGnD/FJIaEE5oEu2qJ9q15z3ymyw0aitPcHqM0y
	 qNUt/aemTFzm7BJUraMhjc/F0zwHW4ia87v3cQn01YF9q/dJCveSsN47tySqWaDZoLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020188;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=3FJwfYXP4yKt0G9pXxUeM4iloebmpxEIBGaHI1lzGQY=;
	b=gNAjM9Z9ECo2eFlMHvCA3fmlGSgjHLHVemoXpC9I+Zvcst0yzWFnc5UC25gddilL/Dbu
	 ZdVQ1KPp4Azeuhqjs60CJIPZf2d0SqTQNZMjx/t2LwY2TGRnNl9SFj8O68nKVZrUsxvki
	 i2/qSmK3TbOF8hlSn6FvleKmQ/DS6D0yGtvIdW79VyTa+U0+2DVxyVp0JN/7b2WonMDJj
	 rS8LJ5QeN/RAgsydbdvG76DJy2wdZKSwS8qD6pIxnYZoHrouNhsdF17cqlA2WyxBy3pat
	 vsQFmniJbQC6Dri9GWSzKbgssbod7ggd2AQ3Jsuy9UcslUzj7hxazlvu1Zl1f2KqaWg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796020188;
	bh=3FJwfYXP4yKt0G9pXxUeM4iloebmpxEIBGaHI1lzGQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mWG/VBqH5ix0NKnx8uGt+2I3KuwXV/jVauNqsynESv9A6Yrms1bugO9SsfKdnf3Nb
	 NSqKVpuMGhqCqKKylYlspoo0CfSrkIgcsW2Kj/bNO9wiyoPxgBgMz6SNE8sP5EWELS
	 no2Vey2RTe4JDxXsjdsS9hwBjnT82EEcvhuc5J+FmZT9P6cudgmwBbx2dnVfJHQbIs
	 bfiFq4YT5tY3OJ/2/S1pfjbDNgMlf23/Gpr2oB4vZg9Rm7jVAvcnyPmkxQCmyZbqgQ
	 27MzxPAHafAJIJ+sBquRj8Kcz/EbJPFHPPwbBfTZTiu+hiJilgXNoFFDRDKnJBuXPc
	 gcgnK2iJ4Ndvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6422580A80;
	Mon, 30 Nov 2026 06:29:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EECE2BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 250D740099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g1Y_VxOEzkOG for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:29:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5970B40098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=kTOsf1J2
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5970B40098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3FJwfYXP4yKt0G9pXxUeM4iloebmpxEIBGaHI1lzGQY=;
 b=kTOsf1J2k1NFbzxrBIoDsilPdrLitVc/qconAspKnd+4Yz/VIyA8qd9hCU6qQV68HSdnVHY1ML6h9NT1CoYtXfBgoFNhB9KfuD9Q3oFA1zs2i92ku971jKwYdhgCa7tZdtenD4N3O9z/tvKFJkYVgKvzScDK7QpEZAjDiLHTKNGtqtpZwmbdGkhgaIaOnSPC9F7lSdTjCF+GgMjRTSdk0j4iLwU3cbApR4mrs3EJBAjkQ4+Fr7M0/ekSMFavrJyXDJcbyskucznbDi928dekGFQu0p5C0iC8uLLG6H2epu+nc55lI4w1trhCaqCRi7ojWQLAUPCM/w3LkyqVB6O4TQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB10728.eurprd04.prod.outlook.com (2603:10a6:150:200::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:29:40 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:29:40 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>, Lukasz Majewski <lukma@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 4/8] colibri_vf: use the VF610 clock driver
Date: Mon, 30 Nov 2026 14:26:30 +0800
Message-ID: <20261130062631.110497-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261127182905.2836449-5-mehmet.fide@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:297::11) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV1PR04MB10728:EE_
X-MS-Office365-Filtering-Correlation-Id: 7fb09c33-7dc2-4680-70af-08df4eab5084
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|22082099003|18002099003|3023799007|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: HE7oq8BW9+B+THB+4q9p93OWrMwAHXg0YCwXljbHEHT8YpBn16cDMIE/aXbrXrh5xUzQfNoPUwc1P55E5RCr3ESVq8kYoeLXFGP/rDJYeUFctYWuI+fVIFejAyv+v/d/4Ak9lm6WYrfKqN7wml9lPIhUJP2a+gLBiZfgWCX9UeVUEJgjGs62e2CHVuhz0z7n4p/50WV4TH5uV99OkqabYXj+GZhCGDC6UoNot4Kged15h1mYfeVTruTdfMemWWfHufZaEI9apPtVsyz3Ol5Z32iNvd7eNyYkzYEhBQSmo1yM+ITh10Sv+wV5XubTcRuVCajlYOpjpc/NqSogPOkBzmLGpYlHDfibqDHlHOX0Lp2vskYRnd+wtnMgBmUUVsYB4vnz4d5vktq3tK/8Ecfbc/EjXLB8ExmSDoifx13x5lG7x1n8XiOU4OGuH4UvDHbgjRerutEXUfFGnZKeE6ljLigkRGJN5+pFsbOrhy3a+5Jnrn8b1ANMamlyyshJV0PPuy4ntI0Wk231YpPNiq720pv7MdIojNkXwH2sEpoeOxyheFhbS7vuoNZ/9r9TN7YII1/nwkPoRtFdZGnoXHK2TcM0Vm89GkeqCTmQjbs5G8vijy5/AQZid4YNahZbMNiNE6o29zPgfd349kktW0QK0ZTQW2ddVV8THB1W/A9KV7c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(18002099003)(3023799007)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?roHuO1zyQ6LVjaTG1SQYuljMWAx7edFBq3lJIM6fetleqvj1asdCEQa06Usd?=
 =?us-ascii?Q?QqCD5bJaib9eBdfQmO426cEKb4VDE3avEYrcNt0kjdEu+R060vxflftqKRNq?=
 =?us-ascii?Q?YhynDVv6wnaaPnKHYGwy801p7I847faMsDnUUIQ9YHqkXnhR512FaA7LZiuE?=
 =?us-ascii?Q?f+uOircNjaqMeJCfhTFE1z2p0ViM6was+k9NnBNiUMT6x3nf/CWUzaIAo+4x?=
 =?us-ascii?Q?O4BRT1tMBwucRlT/CxqoJ4P9r4W/tH+uQmhZSCFkhR0sl43y+u2NtAmI1I3s?=
 =?us-ascii?Q?4XVIHGkA9G54CkKHgi/ye4pZuh/t/zeWSH33GSg0GtulfNtmU+LZAj3L6DU8?=
 =?us-ascii?Q?umxt/pyp+zfVhZBZ1t/f7XO5cHdg96/fFccdAyNPgf3GJx4AFvfQ2g8eNBfw?=
 =?us-ascii?Q?NOeV8vrsacrWnPMp5aYZ3WutTR5fwoa2ZOvsA+60tL6XluedXLqmZ/+TxZME?=
 =?us-ascii?Q?2q6N22K6tv6Vkr+qdIMfpxx5dJdV5Y6TJiHbLK04YXFchpxT8oWcpinUpQFn?=
 =?us-ascii?Q?CwTsWtc3PZxpuNU7yBpy6qUySg8NFAnn3gXl5WXhvg14ULhCAoQGbY0OVcuk?=
 =?us-ascii?Q?HDF2vgqMRim3I4YrLL6QetzpMHpL4JGjmZG4yqT048NTMD2oldjqs/UFM4MT?=
 =?us-ascii?Q?7D9Q4MLkUqb5WsjSO9R18PvoWkwaBEpCvZhTiklCxvxB4Hj2PNDkP8M9X09e?=
 =?us-ascii?Q?27OR+yhiNOzmNzW+PbOH6uP7ydVe7K0yRcO7PRgI1s6LajHYX9ffnH7JpcOC?=
 =?us-ascii?Q?hUVxd+9mrD+gUmTnTFONh3SnyQtfyGrivR/VG615vDmXn/WfGSIIIh4E+IEO?=
 =?us-ascii?Q?6Q9c/8dtCaHIR1sWrgDq2z8iSwTrNzI3MP+Pk2N7+Ghx6pSX6SVhCPe42RK3?=
 =?us-ascii?Q?gN7UsjdbZk7PaGj7Lz94RZhod9EhnVw93jjFt/ylnWiXZa4H5FS8I7HSCs0y?=
 =?us-ascii?Q?4/Ji4ZJBRJ/x900N59ajcAkoxle0c6nZ489/6Xbq+HXxjMSYmqr5KooTzbuG?=
 =?us-ascii?Q?PQ7hfolBDdZw5fA96017FKGfKg06soQoC0DszIldOZEF24ti0kKj82PfgMP1?=
 =?us-ascii?Q?0HG/P1CKYnqtvvgQbf27B3jsWInofc9y+wS33tM0+A/q1BXJZKztV0mNcgMR?=
 =?us-ascii?Q?/s7C9qGe61VlxHdhIeO8BwditXjCZLg8Qz63qoymxAq2PZyNthRrdz6cwv8l?=
 =?us-ascii?Q?YOWaPGQEtcJtZ7VsvCOotivVKk2D5buWi0uNHYvoUjIfLDoE5hU5EIJ/heGy?=
 =?us-ascii?Q?n7nmHXwOZJyDMM0jajwmID3yL+LVyh22VtQN2KtHdnW7KbJNzWYzZScRhPvY?=
 =?us-ascii?Q?Xb1F6+cVyUDDHNYkGWUZiS33cHxPSkVKbq2zcbG9e70rpK+6vw4Y1x8ddE6B?=
 =?us-ascii?Q?7Op0drRWPEC0Us1dNajUXomh7xtPboAWeC2W1xjiO6/P+8OPicOZGOEsY61Z?=
 =?us-ascii?Q?0s0cPRxuCsVEdbcppks70t5PJRPsQYVQyyBNkvhZxTQm2GTXlVOUZz5McSMQ?=
 =?us-ascii?Q?tpGvhA62MaM2N4tISnv8bWEkTlEtLDxEi6Rp44ZcuIqoZvxF2twGpE+aUA25?=
 =?us-ascii?Q?9fwoR4e8I4iuHebJ4vfTGYt/GD3/a5DyTz21gsgQ7pDJnHkb0YplK1A+sVeD?=
 =?us-ascii?Q?a/HRQHekYttxbsGqUttNssgp94Sq8pDMxyfNBkQaDCEbig+YOfVxqeAbY26j?=
 =?us-ascii?Q?t5eZ0IjuZdnUSkT5yXlqKm0qbNpXPbY5mxk7lOpXKDu1hNm2nKKUhngDmSqH?=
 =?us-ascii?Q?LoGedCV4GVLs1OZX3LGwcLqfyu4Pbua1X9UL860dwiHcfRfLjUDa?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fb09c33-7dc2-4680-70af-08df4eab5084
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:29:40.8607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 83P/6Glst5j8YekuDgNjzRoX5eu1hqvWe2doFBANwvhwbUPtye7G+ncFO7s4Udca7+R2qOimn1KGTLfW/FPyWxeFyUIs/CUJ2GHUokXaUcvhcYWoyNVaQsWpKH9Q2Ji1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10728
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 19:29:01 +0100 Mehmet Fide <mehmet.fide@gmail.com> wrote:

> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Enable the VF610 clock driver, and make the clock controller available
> before relocation, where the console already asks it for the rate of
> its clock. The clock tree needs more of the early malloc area than the
> 8 KB it had.
> 
> The device tree assigns the NAND controller 50 MHz, the rate of the
> VF61. Drop that in the U-Boot overrides, so that the board code keeps
> setting the rate for the module it finds. The other assigned clocks of
> the device tree now take effect as they do in Linux, which moves the
> timestamp clock of the FEC from the external ENET clock to the 50 MHz
> one.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
