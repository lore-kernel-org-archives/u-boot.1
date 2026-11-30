Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD26606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T9mqy5Po;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LL7h/g5B
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5838940550;
	Mon, 30 Nov 2026 06:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SvWmwUMWT8VL; Mon, 30 Nov 2026 06:23:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ADB4B40554
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019782;
	b=i5HqyJGR0JiJXMgIi1eQWzxq/CCrgkvwX5ih1iXa2tZ94EHHr4DOC0UssG2W59jYsXTU
	 U/Uplc2+UKt3l7AIbLpFiX87k4Zl7u0ozuIJzlQzWofQGNAKcW1MBT8v2UlQ6xcAuqnbD
	 qg/+DFMO6ZB5KAlnFqidJvTpzk/wAJVQvny3X/qkRLd6ANnxxUTQWhcYZRtsRVZ9k15Lz
	 9SBVcXGwEyFIXbZ9X+M3ZHvm3R7eaY1dKTGTII7WVxlHRsMJtX0n8yDtTTaJpQX/H6YGj
	 9KeRca4nCYl2RKxg+MIhxhIYq0qqRi8/b5TdW5YAQ4Q/7uXttEngai64M9/AVbKzspw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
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
	bh=2xYmqRu5P+WcXvtZdOK3yy69IhNP0Xrg5Um6ouNuf5k=;
	b=Pryd6nLksDCnUiZ87O438Ffo21bmCdDN1tAPTYZbWFktUR7wekpOtQ38zi8gWJNvhb5G
	 f06pDo8itCmxOKVTXi3gjtfq7lwTIRdBqIaJC9xoY9NsL8V+FfE88YppquOaq5PBPv3NA
	 gWkD/7W0ZlWtt9MHA7TTzSrPZu3i0amb4qB7MHlpWgyGQHsv7Yvl7hqLrhpVugoR9tGBg
	 eUimgEcFp7abCpnb8VRA/L4fVk15OjkfeXH/HgDAIFcLMW64SN4UAzBkreO/r1gvwiTgb
	 vaPkZIlh1h24JPiQVcbW29rVT762wTXtlWh3w6MOLdpukftyoQblTK9BBAjugxIv0Bw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019782;
	bh=2xYmqRu5P+WcXvtZdOK3yy69IhNP0Xrg5Um6ouNuf5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T9mqy5PoQK3OrEDErd7Fzb4v233lvy6zqcxmuai2xzgptTRByXLR181D4SWmumfaZ
	 zYcXDfmnWMC3dFBkln+OzDqbRK7VQ3O71+QSAN0srHTlGy+kNLa2gA6iRYULIpQYm5
	 fzU0deh6ItaahpTYNmDHv8j4lsZEmIEin8Djfd1z9lnUCgtlSeEFg+ZnwFAFp3COaR
	 RfFVyjf4K499mzF/DUSggl0rUxXC9Cd8T09z04msEa1dUFsPS7c4ogedQ9I4MXXB3i
	 WtUuCfoIDgI/1bJWBcqWcz0chPnFUzWrhIq2i/RorFztSbX1zPne7OOTSRrbCV8vjM
	 Z5kyE5n1s7p5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ADB4B40554;
	Mon, 30 Nov 2026 06:23:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B8D5D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F116F605F7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:23:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dryzu4RFXYCE for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1CC5960600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LL7h/g5B
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1CC5960600
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2xYmqRu5P+WcXvtZdOK3yy69IhNP0Xrg5Um6ouNuf5k=;
 b=LL7h/g5BG8drBpBNcKk93vGw5OYmx5br11u4JcozuKla6YyVnkKV27oNDZzLNvP0PLfPhvG7dhlTxJOuA5MbEZuuT1dAXFNd++NSXTk/bY1b7ax/+e2thpqn2GYUBY3lV6wUSPh6RrbkVd/C8hG9dIFbiXwdXa6aW42IG9+5sOLRktpfdWxRLCsaCQSYf5qw+G9crTSGC1p05wCIgVUxCRnQP8rjEm3Bl+xwid442ZzkuFZqAiH2uWJEwvdy/jL3B8e5SKpz+tXeFKU6nDfD1pIkeriNvxDcycGLjtDXqAAcUYM1NGRiOPBoKocvuIMjaXA3FqVHVRtkZvPsMxqkdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB10728.eurprd04.prod.outlook.com (2603:10a6:150:200::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:22:54 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:22:54 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Manoj Sai <abbaraju.manojsai@amarulasolutions.com>,
 Matteo Lisi <matteo.lisi@engicam.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH next 4/4] board: engicam: imx8mp: support i.Core MX8M Plus
 FE C.TOUCH 2.0 board
Date: Mon, 30 Nov 2026 14:19:44 +0800
Message-ID: <20261130061945.110437-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261129122015.2496161-5-dario.binacchi@amarulasolutions.com>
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
X-MS-Office365-Filtering-Correlation-Id: 0d0d9313-21c8-492e-9f62-08df4eaa5e07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|22082099003|18002099003|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: F1I2UfZ4MbJQAvwYasqcHYmb65nKEE3EQ77qEAVRI7VbhbjnnUMCa/35Qv6JzWypFOTgTj32X3NnSOXt6XGQjPpIvVn0ox1IsPHJJDSMxwhpn6HLw61u9lPHCM22XvyRyoMP/X4LKUwdXxDRSvRFVjtU0qlS+Xdp1CYnQZXgjIGCEged2NeZ4GpWCc4YM0bzKKWbHkp7naY2m4UnU7UiAMpD2Mxqzyl9n81qUhEZUNNKj0Ii80++Z8FdtjWcI7sYW4IogNIQ0TM/pDyNMTY2AeP+P5u1zNjiZdzQGxJWOqlEfn1M7uVE6yatNLZ5+VoVYrL/0CVluP7bZwYA84MuHKz7QHNpqHuXympK4RmLA3zH8NsT9h6q6b8QtGUfFJKIVrbeLmxABMlK/SGMdHnWRbGO8TrdHNKItnlqh+EfCHZL+PF7evjS1mxDr8KCfUX7FqGCUvZ1hJyv0yyosNKJLetRddQzLxVIXYMYceV0SpVeEoi9bCAivwNLKOuwJGt7SD2dL47tBMtZm+CtYP5J3AKHXUw/ZfqJ7Y1BN2d6dLQ2ujFv5PPoqvU7d3Uoclj3ogK97gvOigDVu5KHI1jIMH0uOg5D2RqzpWluaeEiV+s0GA36M4bIyWOpyuJGzeRjiV2pWiPVA6DkxobtoZ1Ou3AxopjupwUMMmvud8FV24o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MgT/SyWz7/RMoeRHmEUtkhQ43VM4lsS2wRUFfuohebacduiQ/AIQFNvyHzna?=
 =?us-ascii?Q?1GKH1VJeOawCqpYC3HKtgvMBY9xtGkywc5jMnLyTf1697eoi4ARS+dsPCvnd?=
 =?us-ascii?Q?X6YDj/VDuSQozcm6h2pdI+olCSP/iaINEQhFOf/zY+PpdGYjLRytR489+ElQ?=
 =?us-ascii?Q?YSK1LseKTBK3x6I4ZqM2FBLM1ZTnLlMISEA0GnGF80ugCBDIpUdX+q/nXl44?=
 =?us-ascii?Q?pHyyt64PRndd+Tf11TggIR3mRyZUV2PtNGMZ9+AeEZJb9A9A447aYv4b+ZbU?=
 =?us-ascii?Q?TMGB2fyVvDB6fJ90WOdQhe1h1Jw/6bDGFcaN4xSkeYdE4gaEo1AWxoC+syWA?=
 =?us-ascii?Q?gmyi6GLGYFzNrEBgur6U0p+hi7NYYTUbo25hGqy5pS3GLuG/sXZxPxMU11CM?=
 =?us-ascii?Q?kJUu68JAEAmJ5WrhzwriJfWoO0YJ/mf65b+fNvxUDhm7aFy1hKoyUZ6izW0B?=
 =?us-ascii?Q?4GfL9Ugfmz85BZJqaqkIyyXnmaVP8/AhTr1ilGjJZhpw+hiCbKEySa5KRyRG?=
 =?us-ascii?Q?9EHim6VWVEwM2VaoKrtuDHb/PBxgPLD8MCZ6kloVLCa/pk5TNTzDiS5Q1G+g?=
 =?us-ascii?Q?XKw8on4GRQ1oCOar0N2vuHYf6X7n4Fe5RL4y0n6O4SrgHGdpt20Svd/Gnokg?=
 =?us-ascii?Q?/hRdLLjj+i0H5bm71aj0qzZ/mrjlgLc2o0QZKa90mL1gmhDBbaJIJ9PKWY8O?=
 =?us-ascii?Q?Yhaoq6aksXAxLW5Jg0BMjbxlm9LU/O7uvLs4d1hq+pLCBh4CCkb7dd3J7Qt2?=
 =?us-ascii?Q?HbuAkhu5bsmgAFM3DKTIxHv0KSX/pj+1RhcSrc574iIFWzkdDMDlF4/Kyd+b?=
 =?us-ascii?Q?TovfJX3P3+T0QxZNzg6wqDGvu89/gYO/mEm5j0NL57ckAfNYneCSVym/C8mF?=
 =?us-ascii?Q?ElpttsGn9xC0MPujvMbnn/zlJKJjm19Neo1OI6txPD5LFFx/Of8aZ6wkiV0u?=
 =?us-ascii?Q?SuPV8uVYWb6Htt0Wn0HazTM3jXh3qrNSQdViQwB5yvvTebP448uO6RtJbh3r?=
 =?us-ascii?Q?XfNYuBRy9yhoIa9L98Fb7TYN59cT9t4zp5AiZZGs4IUjdt/cjg7iN4H3FM9X?=
 =?us-ascii?Q?t/99gdLZ8jvo6V1Zjao3n4B7kzDokzQgMNLS8EzEWf5UtxHlCyEE7gp99iCJ?=
 =?us-ascii?Q?IZpRQVjiS6v/UQ/MAY8sxwf9MIkIDgG2zx8f8yToLmmyrE6Pahan1D9bDsrk?=
 =?us-ascii?Q?epuE2qm3rrV1bTLt67FxxFC8GqKjUSN4gnK08pBbjwVF/D3IgEGVxCNax/KX?=
 =?us-ascii?Q?6rOnPXwO3oDVXGF8c+gFD6qlBvVc8BYpqC70jyP7jviO67KNxgLKuiXcppUE?=
 =?us-ascii?Q?E1TBG0rqiiO0bRK1ZFLvX3gNSRAi12NNEbvyf9HDTtu66wWZ9J0tLAK9uWTL?=
 =?us-ascii?Q?wxu/8YtFvuhMaDmTVIlr1rlcJEcaEJVB97s/84GvgDX/2qBOcLAJxIKyS9cF?=
 =?us-ascii?Q?ic/4hXLRr59IHSK+ms3ChF2wiRDZIs51YuTvAYLUT6r2tFap7OvgqOdLeNW2?=
 =?us-ascii?Q?y5HCwXWnJ4B8UBZEnUfvUROSXiULaSJjRKl8G8uAm3S3X464KC6LIGr7OLge?=
 =?us-ascii?Q?26KKOPqNj6wKinyKdXBbG85frL9qKR7MI4/oBgL4FimRz7mYBc5wpaulyvs6?=
 =?us-ascii?Q?w5ohIieCfSJ2ylQvdnZtc6TjBFvP7s0AJ75S+yNDK+CK+0uLIHXpieLNPUbV?=
 =?us-ascii?Q?aG3Q3G0XgL3B1nhq6JcYMG7C8Bk4CjjhyuWHNdeb7QAHZU/GqWe546ZYHBpf?=
 =?us-ascii?Q?LhBXDP9pbJd6oyIERymjIwhMnD2lTtGH2Zi06b/CRtaPoZvBkDhu?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d0d9313-21c8-492e-9f62-08df4eaa5e07
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:22:54.0318 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YUJClkH/sFUay/aON2MRkLPaNJbGkzMKkYHjk7EeVN4h2eXk9LiONpl5Tpy7kcF4UnZ0y4BY2TOwsV4+oQWf82jopDUSZYpxz4KFA8M2PBm1Jup8awsgxl808d91fDZp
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 13:19:41 +0100 Dario Binacchi <dario.binacchi@amarulasolutions.com> wrote:

> Add support for the Engicam i.Core MX8M Plus Fast Ethernet C.TOUCH 2.0
> board, based on the i.Core MX8M Plus Fast Ethernet SoM with 1GB of
> LPDDR4.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
>  .../imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi | 125 ++++++++++++++++++
>  board/engicam/imx8mp/MAINTAINERS              |   8 ++
>  .../imx8mp-icore-mx8mp-fe-ctouch2_defconfig   | 106 +++++++++++++++
>  3 files changed, 239 insertions(+)
>  create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
>  create mode 100644 configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig
> 
> diff --git a/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi b/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
> new file mode 100644
> index 000000000000..4c5b4ceb16c0
> --- /dev/null
> +++ b/arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
> @@ -0,0 +1,125 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright 2019 NXP
> + * Copyright (C) 2026 Amarula Solutions, Dario Binacchi <dario.binacchi@amarulasolutions.com>
> + */
> +
> +#include "imx8mp-u-boot.dtsi"
> +
> +/ {
> +	wdt-reboot {
> +		compatible = "wdt-reboot";
> +		wdt = <&wdog1>;
> +		bootph-pre-ram;
> +	};
> +};
> +
> +&reg_usdhc2_vmmc {
> +	bootph-pre-ram;
> +	u-boot,off-on-delay-us = <20000>;

Use generic "off-on-delay-us" and move the property to board dts[i].

Regards
Peng

