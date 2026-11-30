Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF27606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y5wND6cE;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xU/WSdjs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F102A60651;
	Mon, 30 Nov 2026 06:28:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ul6lVWnsMu2B; Mon, 30 Nov 2026 06:28:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1369E60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796020120;
	b=ZruoTNjDxkjw5gBqHIcTXNS/YMNeZsoHfiSlfFkd6IL0t9cXnSNKnkvJbXuIiP4ajm8R
	 JFPzMa7ZoXTY2WCHMbCcLWcUeY2WxOqA4CECtN39qcVtl3NUi/XE2Hxufk5iXnnh+63Bk
	 RCR+SDGxELeW0OgVQRZi45yBGWqhHjh/KfKhVIoWhPNW4f+oOLyu7kygVEbrQ+SIgoPd6
	 FWDsRKifUd1Ad/adEhXSvqUr33dznk0DGKf0Z/szBwLc6w1kAAiCjRPPjEVSY2nfSCQ5s
	 JPpiCENrPycucTGC4zOKlG8Tx/Tj8nYQwtyVRiKckp+F2h0bI3IDHX6JUxNhdvlhA0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020120;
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
	bh=Uts9qyTXrQ/oAIfOf+5aYYUvKMC2jxWLpnw2H3tyljU=;
	b=E8a5hqdCzdpkdoXtk5PSR9smCYPCV0Bk9Y1U/hnbMkZ0fBStozqj2bBF+HUV0G4inRYB
	 LriN+X1VE2zneXCfUhT5298KhUTXWgwalt9/ngbDWDDlde+abRjcyICWEheaS9cCTbKqm
	 EFfERkDfQXEzPmBj2yoLzre3IkT9AvnquKs+b5GPJjridscMAx9Wtp7812z5Ip1jVhe+K
	 jZ3akQSD1dxYJG2U/T4rZT2zNawx/G/wrX5pr2GC3+eXcZtUcmdw2P08nX2A7MTkxMJyS
	 eazO2Ai6oLePqVYth2P1dTLvlBW+cvZH8GPcbQK07+fqQoZuV31OvwqgjhXlkLDAC4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796020120;
	bh=Uts9qyTXrQ/oAIfOf+5aYYUvKMC2jxWLpnw2H3tyljU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y5wND6cEFe0j9qk12fvqNYxXjUJU8oKcosV79fabqL05Oe1/tJz5Jl+sz+endYeSS
	 wV53zKvDOxN4GespEeWifjaSNxpoqYh2eXHBdxX+TE+iO1Wni8SwLsctp0THbO7S1d
	 NvYEeFX2u3qBYLNVmntzI7df+0RTvSxvFHfTyZmPnvim2rZOCJA78gned4E1D/A96k
	 C8QjG1DVgyyJts3mXx/PcUhiVii+WF5TVAOIjszIorJCQN3RYJgH9OC/0cl8K6N/TF
	 heGKEAR2+CJyoKSnr+9dmzRqwuLzQKfORfNuoMy/FWR+j+65B2DOBzFvY0MIlLVuzH
	 RUVJayB9cf/nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1369E60600;
	Mon, 30 Nov 2026 06:28:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B56BFD1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:28:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2A5380748
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hS0IYGeqqy0d for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:28:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 63313806DD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=xU/WSdjs
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 63313806DD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uts9qyTXrQ/oAIfOf+5aYYUvKMC2jxWLpnw2H3tyljU=;
 b=xU/WSdjsb8pwTLp8N2+gkzglZcnZ16s7UQCCglpQGne4AY/c4cFsKjj0SCyOCIHb1x5tI2zlXrShvXaguL2/rPvq8pNWI2NsVcFo/SkeGOWpEEsyBCzls5k/Ht+hyDg38iDcCFkLcCG6zsmpcp+adYeFyidXXoWwVsVRMMxDD6TnSCYzEPir9P3t0Lzud2gKZYtun+joNYcnjC3spqTmWRYK2JU4XSGwLd3SZNP1uw0i2ZMkxTvCpTHyGvi3+1pXzl0MYhdaKpSm4v3fRyswaCaec6Fbn64QL1Osw+PFik8Os1B4Qr1OygxXlSbi1BEFVvPsTmmY0wWe3SN8RVn2Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB10728.eurprd04.prod.outlook.com (2603:10a6:150:200::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:28:30 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:28:30 +0000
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
Subject: Re: [PATCH 2/8] clk: imx: add a clock driver for the VF610
Date: Mon, 30 Nov 2026 14:25:20 +0800
Message-ID: <20261130062520.110459-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261127182905.2836449-3-mehmet.fide@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0002.apcprd06.prod.outlook.com
 (2603:1096:4:186::10) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV1PR04MB10728:EE_
X-MS-Office365-Filtering-Correlation-Id: 646e9a6b-8247-4769-d3a4-08df4eab2669
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|22082099003|18002099003|5023799004|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Lz+tmv2bCJ11grchVs2W+DpRYAev6rWts5utnJBcw8PcNYuz7IYoOM8hTfw9C+G3JACJtw0r+uY4JteQM5ufUh/Q8x0PSbtx+H6YNMieUzpMSnL5EM4rUAAZ1gKd3tIqq2/Jd0NYCSQ6mUiieOa5TBESzBq+6BEtm6KqrPVIeK1GjNvxQFfPvL5XOk4mS0VM7Qw88zjRfh5lTDUOwSTfcWywakq6MiyV3orBbP9hW6QGkGGaPbJSnVruD2KUZj5MgKll1e0kMLkVhszcOTzWTza8WPa0oCagu9iN+mIezZq0BvsxZmKyYAAdu0h60YOrOJENgVarLzxFC2gk6+l0e9/8FTmpznsW8h50WzRCJeEBwyQxC+csTelbpaxlWBO/mRsf1LADPxZbiIyjVynjiJyR24AFpSVi54MxrCy7rlB+Jq9zyy2G2nN6cS97U0HBULm01KAPurmtPd1T8vghwLjeUTFEyWvbNWebLOpfBQA9Qt0CB95qlcP0ZGwJo/Pd1DeEZeMRRDT1Ny5iFzprW2zKuup4JmlpIUN01hOtInPM1It+gyTvFGgBAUy23YKqjpvc2x2/nnVqaZ3YP1fVygfa6FlJ0pezfQMDVaLmsLcmHy3xb0zgDOYm4InsMakd3088EIJXWS1G74UghlA8vMQA93Bjol7LNgvdJfTbcHs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(18002099003)(5023799004)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261022115727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?84xR28S1+WH/qPMGYQ68CCP0GuqmuGhCa7nIPAXHbaGOBY2jvk22q75MyGVU?=
 =?us-ascii?Q?VHUTzsiGeStEmI6Jo7CzM+OxsEFm6XndMELNn+WOWY/lCuQFi0r6jIuEo59a?=
 =?us-ascii?Q?938MdgAvayWAkUe6tygjVjtwLCkis4vZKi2majWE/WzNElCS9N6AJU3DkM0o?=
 =?us-ascii?Q?rr/pFvXxcTVeTd99V1eC84JnvnSVR99gMl+w/Pkfm5t0d+2yjZxE+dQTuEzK?=
 =?us-ascii?Q?NIHESfOcY8BB3ww+HjHCXPSFmwJOkQLA/H56PkTkOH9zjiZ9GVIPk5sStldh?=
 =?us-ascii?Q?/4768rDoC7pHvPAgbLNkHJfxN/3dQxugZhrC8sdxkMYiX+h9G57CkU8FunMO?=
 =?us-ascii?Q?1PDCdMWnB9JnYNZTrbsdfS61p/Uyzee/bZclZbuVkK8wS7UDeo8zIRyo13SC?=
 =?us-ascii?Q?WlG1rV7sw1iCZPCW9k31RdWmVREoDgjCWnAlM838LLxyaosVw1B3KTX1oC4V?=
 =?us-ascii?Q?yt0w2syCls/GKRty3ONR+W6yrO1ZUmUAgs6+BGphtfitd7aZGAlDDljcUJWl?=
 =?us-ascii?Q?lumhp6LVd1uZUOruJq9AcwZ3nMTGX36PxBwhhUO1edYmVyEgnFS8iZB9pH5u?=
 =?us-ascii?Q?IodjzG68qjkF8e9vFkWkB+4BcN/p1T/dzyHZYg9XlAhw0uCv4aD+Vnu4VPUZ?=
 =?us-ascii?Q?aTAsOPhRDqNhUgdMkflrr2FcD0k7VoxRWw1TallMICIHrsW24f70y803QeY6?=
 =?us-ascii?Q?gGn6XU2KfaWyaUxFffu/y7Ciq4lnoLO0WZgKMbbeDmX4jBoyBjHReUpmAyjH?=
 =?us-ascii?Q?56peWqd6Gg/TePQuxyxtvt1P+beY2kOSlzMovBdNvhTbLDYwxjPjS01C9Nvx?=
 =?us-ascii?Q?yknJMI+I3nGj7KqNusUHAn25KTyU8hilfxt6lDodVfvbbOFnhJgI8tfZWATu?=
 =?us-ascii?Q?0IlU4TzSbemhlpF5GK8cHpfHfgucXzvwxU7KTU7rAUgVky28g+cgRXjNa7C1?=
 =?us-ascii?Q?ybC10CXYKYbB4pvM9aKfRZpz3jmIgXnAg6/MIKI6sZnVcKyvvZgZMBl30/eb?=
 =?us-ascii?Q?N21TN/cz3hgfnyZDN5wJUSeYFUP+V5BuIb7zYsx28GQutcAHMuEA3BCG66NN?=
 =?us-ascii?Q?Zh4izorhiC73sdc0YbcDxLOh9S9SgZo8BK1dVhmm2spcTddEaLX8qJNGpd44?=
 =?us-ascii?Q?DOMpcNnpJvUGnweOnvMu3Wwq2bDf+R7HGfOizclDqaQpp4xFacUUnfpey6rD?=
 =?us-ascii?Q?WyBrTIUNnMCxVqRDawOap5qT0P0PpOw8bHDqqfNXEW35fQNJpVAgPKCfyxtK?=
 =?us-ascii?Q?xmgkJ7eor863i+dCPYFTJpDUwk+KgcEcjA/G5hnKrBYdcMxuzmtb+Z3EOTpy?=
 =?us-ascii?Q?mbUxSd+TkYIMgK06qUGmx3lrzUfye3EPIvKP6LdmLIyuWEmJAgagVtJ/5OR7?=
 =?us-ascii?Q?AIRrk5qjpv40jWkWS7zYcQ8573v6Ih+K86GwZ/l7CzFVIJr+od8x6O9gso7Q?=
 =?us-ascii?Q?mz1Gs7+2pEBU0IsDV7qJb8JLseRiM0w5294CG+vSkx3hhqRcZ3xOtMn5RD5F?=
 =?us-ascii?Q?XwUlXfbkIpq4849m+z3u5C53gEtEHc9nu99zZBv+fSxPGc/pUGOc1a/XHHOx?=
 =?us-ascii?Q?NPfcwESJ7Txyy8i2Tijm+LTfvYzeinRWMOziT9NZU7jbzy6vpIxBMvr8LNGE?=
 =?us-ascii?Q?mEaeT6jX7DaAYIJTBvbLaAa9PDE2xHEbUG3CRGPNQu+Q2L0igJjR+nxWwQ/P?=
 =?us-ascii?Q?Sl2YneQMk4u1TxMP+JecM2ooaylMLZbCuxiq4rv48OeDQDZo1604pEWRXhCg?=
 =?us-ascii?Q?1kwtsYqmbgghPuLD5DaNFnuyp4YzdKd2s9xhoi09ltO+LHAzYDE/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 646e9a6b-8247-4769-d3a4-08df4eab2669
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:28:30.3599 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VttRzcmD/IAGv7D6B9YI1LnEUNb191w1inOs/KkL67LjwZzxIhxX7fVm6xFKrje841k99sH9OOVAyWU7pjWdDcYADeeAUjuA1sQRLsx/0ttqcZuAwnQ9zrc9654LdvMi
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

On Fri, 27 Nov 2026 19:28:59 +0100 Mehmet Fide <mehmet.fide@gmail.com> wrote:

> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> The Vybrid has no clock driver, so its drivers cannot take their clocks
> from the device tree, and ehci-vf sets the clock bits of its port by
> hand.
> 
> Add one after the Linux driver, with the clock tree up to the clocks of
> the devices U-Boot drives: the oscillators, the PLLs and their PFDs, the
> system and bus clocks, the USB, ENET, UART, I2C, DSPI, eSDHC and NFC
> blocks, the watchdog, the PIT, OCOTP, SNVS and CAAM. Like Linux it
> takes the PLLs out of bypass.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>  drivers/clk/imx/Kconfig     |   9 +
>  drivers/clk/imx/Makefile    |   1 +
>  drivers/clk/imx/clk-vf610.c | 465 ++++++++++++++++++++++++++++++++++++
>  3 files changed, 475 insertions(+)
>  create mode 100644 drivers/clk/imx/clk-vf610.c
> 
> diff --git a/drivers/clk/imx/Kconfig b/drivers/clk/imx/Kconfig
> index 644ab162af4..9800c0b56f0 100644
> --- a/drivers/clk/imx/Kconfig
> +++ b/drivers/clk/imx/Kconfig
> @@ -29,6 +29,15 @@ config CLK_IMX8
>  	help
>  	  This enables support clock driver for i.MX8 platforms.
>  
> +config CLK_VF610
> +	bool "Clock support for Vybrid VF610"
> +	depends on ARCH_VF610
> +	select CLK
> +	select CLK_CCF
> +	help
> +	  This enables the clock driver of the Vybrid VF5xx/VF6xx, with the
> +	  PLLs, the bus clocks and the clocks of the devices U-Boot drives.
> +
>  config SPL_CLK_IMX8MM
>  	bool "SPL clock support for i.MX8MM"
>  	depends on ARCH_IMX8M && SPL
> diff --git a/drivers/clk/imx/Makefile b/drivers/clk/imx/Makefile
> index a825ed9988f..b86ade03289 100644
> --- a/drivers/clk/imx/Makefile
> +++ b/drivers/clk/imx/Makefile
> @@ -26,3 +26,4 @@ obj-$(CONFIG_$(PHASE_)CLK_IMXRT1020) += clk-imxrt1020.o
>  obj-$(CONFIG_$(PHASE_)CLK_IMXRT1050) += clk-imxrt1050.o
>  obj-$(CONFIG_$(PHASE_)CLK_IMXRT1170) += clk-imxrt1170.o
>  obj-$(CONFIG_CLK_IMX95_BLKCTRL) += clk-imx95-blkctrl.o
> +obj-$(CONFIG_$(PHASE_)CLK_VF610) += clk-vf610.o
> diff --git a/drivers/clk/imx/clk-vf610.c b/drivers/clk/imx/clk-vf610.c
> new file mode 100644
> index 00000000000..6c8ffc84f5d
> --- /dev/null
> +++ b/drivers/clk/imx/clk-vf610.c
> @@ -0,0 +1,465 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Clocks of the Vybrid VF5xx/VF6xx, after the Linux driver: the PLLs, the
> + * bus clocks and the clocks of the devices U-Boot drives.
> + */
> +
> +#include <clk-uclass.h>
> +#include <dm.h>
> +#include <log.h>
> +#include <asm/io.h>
> +#include <dm/ofnode.h>
> +#include <dt-bindings/clock/vf610-clock.h>
> +#include <linux/clk-provider.h>

Sort the header

> +
> +#include "clk.h"
> +
> +#define VF610_CLK_END		196
> +
> +#define CCM_CCSR		0x08
> +#define CCM_CACRR		0x0c
> +#define CCM_CSCMR1		0x10
> +#define CCM_CSCDR1		0x14
> +#define CCM_CSCDR2		0x18
> +#define CCM_CSCDR3		0x1c
> +#define CCM_CSCMR2		0x20
> +#define CCM_CCGR0		0x40
> +#define CCM_CCGRx(x)		(CCM_CCGR0 + (x) * 4)
> +#define CCM_CCGRx_CGn(n)	((n) * 2)
> +
> +#define PFD_PLL1_BASE		0x2b0
> +#define PFD_PLL2_BASE		0x100
> +#define PFD_PLL3_BASE		0xf0
> +#define PLL1_CTRL		0x270
> +#define PLL2_CTRL		0x30
> +#define PLL3_CTRL		0x10
> +#define PLL4_CTRL		0x70
> +#define PLL5_CTRL		0xe0
> +#define PLL6_CTRL		0xa0
> +#define PLL7_CTRL		0x20
> +
> +static const char * const fast_sels[] = { "firc", "fxosc", };
> +static const char * const slow_sels[] = { "sirc_32k", "sxosc", };
> +static const char * const pll1_sels[] = { "pll1_sys", "pll1_pfd1",
> +	"pll1_pfd2", "pll1_pfd3", "pll1_pfd4", };
> +static const char * const pll2_sels[] = { "pll2_bus", "pll2_pfd1",
> +	"pll2_pfd2", "pll2_pfd3", "pll2_pfd4", };
> +static const char * const pll_bypass_src_sels[] = { "fast_clk_sel",
> +	"lvds1_in", };
> +static const char * const pll1_bypass_sels[] = { "pll1", "pll1_bypass_src", };
> +static const char * const pll2_bypass_sels[] = { "pll2", "pll2_bypass_src", };
> +static const char * const pll3_bypass_sels[] = { "pll3", "pll3_bypass_src", };
> +static const char * const pll4_bypass_sels[] = { "pll4", "pll4_bypass_src", };
> +static const char * const pll5_bypass_sels[] = { "pll5", "pll5_bypass_src", };
> +static const char * const pll6_bypass_sels[] = { "pll6", "pll6_bypass_src", };
> +static const char * const pll7_bypass_sels[] = { "pll7", "pll7_bypass_src", };
> +static const char * const sys_sels[] = { "fast_clk_sel", "slow_clk_sel",
> +	"pll2_pfd_sel", "pll2_bus", "pll1_pfd_sel", "pll3_usb_otg", };
> +static const char * const ddr_sels[] = { "pll2_pfd2", "sys_sel", };
> +static const char * const rmii_sels[] = { "enet_ext", "audio_ext",
> +	"enet_50m", "enet_25m", };
> +static const char * const enet_ts_sels[] = { "enet_ext", "fxosc",
> +	"audio_ext", "usb", "enet_ts", "enet_25m", "enet_50m", };
> +static const char * const nfc_sels[] = { "platform_bus", "pll1_pfd1",
> +	"pll3_pfd1", "pll3_pfd3", };
> +static const char * const esdhc_sels[] = { "pll3_usb_otg", "pll3_pfd3",
> +	"pll1_pfd3", "platform_bus", };
> +
> +static int vf610_clk_request(struct clk *clk)
> +{
> +	if (clk->id >= VF610_CLK_END) {
> +		printf("%s: Invalid clk ID #%lu\n", __func__, clk->id);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +static struct clk_ops vf610_clk_ops = {
> +	.request = vf610_clk_request,
> +	.set_rate = ccf_clk_set_rate,
> +	.get_rate = ccf_clk_get_rate,
> +	.enable = ccf_clk_enable,
> +	.disable = ccf_clk_disable,
> +};
> +
> +static int vf610_clk_fixed(struct udevice *dev, ulong id, const char *name)
> +{
> +	struct clk osc;
> +	int ret;
> +
> +	ret = clk_get_by_name(dev, name, &osc);
> +	if (ret)
> +		return ret;
> +
> +	clk_dm(id, dev_get_clk_ptr(osc.dev));
> +
> +	return 0;
> +}
> +
> +static int vf610_clk_probe(struct udevice *dev)
> +{
> +	void __iomem *ccm, *anatop;
> +	struct clk *mux, *pll;
> +	fdt_addr_t addr;
> +	int i, ret;
> +
> +	ccm = dev_read_addr_ptr(dev);
> +	if (!ccm)
> +		return -EINVAL;
> +
> +	addr = ofnode_get_addr(ofnode_by_compatible(ofnode_null(),
> +						    "fsl,vf610-anatop"));
> +	if (addr == FDT_ADDR_T_NONE)
> +		return -EINVAL;
> +	anatop = (void __iomem *)addr;
> +
> +	clk_dm(VF610_CLK_DUMMY, clk_register_fixed_rate(NULL, "dummy", 0));
> +	clk_dm(VF610_CLK_SIRC_128K,
> +	       clk_register_fixed_rate(NULL, "sirc_128k", 128000));
> +	clk_dm(VF610_CLK_SIRC_32K,
> +	       clk_register_fixed_rate(NULL, "sirc_32k", 32000));
> +	clk_dm(VF610_CLK_FIRC,
> +	       clk_register_fixed_rate(NULL, "firc", 24000000));
> +	ret = vf610_clk_fixed(dev, VF610_CLK_SXOSC, "sxosc");
> +	if (ret)
> +		return ret;
> +	ret = vf610_clk_fixed(dev, VF610_CLK_FXOSC, "fxosc");
> +	if (ret)
> +		return ret;
> +	/* not in the device tree of the Colibri: the inputs nothing selects */
> +	clk_dm(VF610_CLK_AUDIO_EXT,
> +	       clk_register_fixed_rate(NULL, "audio_ext", 0));
> +	clk_dm(VF610_CLK_ENET_EXT,
> +	       clk_register_fixed_rate(NULL, "enet_ext", 0));
> +	clk_dm(VF610_CLK_LVDS1_IN,
> +	       clk_register_fixed_rate(NULL, "lvds1_in", 0));
> +	clk_dm(VF610_CLK_FXOSC_HALF,
> +	       imx_clk_fixed_factor(dev, "fxosc_half", "fxosc", 1, 2));
> +
> +	clk_dm(VF610_CLK_SLOW_CLK_SEL,
> +	       imx_clk_mux(dev, "slow_clk_sel", ccm + CCM_CCSR, 4, 1,
> +			   slow_sels, ARRAY_SIZE(slow_sels)));
> +	clk_dm(VF610_CLK_FASK_CLK_SEL,
> +	       imx_clk_mux(dev, "fast_clk_sel", ccm + CCM_CCSR, 5, 1,
> +			   fast_sels, ARRAY_SIZE(fast_sels)));
> +
> +	clk_dm(VF610_CLK_PLL1_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll1_bypass_src", anatop + PLL1_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL2_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll2_bypass_src", anatop + PLL2_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL3_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll3_bypass_src", anatop + PLL3_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL4_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll4_bypass_src", anatop + PLL4_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL5_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll5_bypass_src", anatop + PLL5_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL6_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll6_bypass_src", anatop + PLL6_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +	clk_dm(VF610_CLK_PLL7_BYPASS_SRC,
> +	       imx_clk_mux(dev, "pll7_bypass_src", anatop + PLL7_CTRL, 14, 1,
> +			   pll_bypass_src_sels,
> +			   ARRAY_SIZE(pll_bypass_src_sels)));
> +
> +	clk_dm(VF610_CLK_PLL1,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_SYS_VF610, "pll1",
> +			     "pll1_bypass_src", anatop + PLL1_CTRL, 0x1));
> +	clk_dm(VF610_CLK_PLL2,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_SYS_VF610, "pll2",
> +			     "pll2_bypass_src", anatop + PLL2_CTRL, 0x1));
> +	clk_dm(VF610_CLK_PLL3,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_USB_VF610, "pll3",
> +			     "pll3_bypass_src", anatop + PLL3_CTRL, 0x2));
> +	clk_dm(VF610_CLK_PLL4,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_AV, "pll4",
> +			     "pll4_bypass_src", anatop + PLL4_CTRL, 0x7f));
> +	clk_dm(VF610_CLK_PLL5,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_ENET, "pll5",
> +			     "pll5_bypass_src", anatop + PLL5_CTRL, 0x3));
> +	clk_dm(VF610_CLK_PLL6,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_AV, "pll6",
> +			     "pll6_bypass_src", anatop + PLL6_CTRL, 0x7f));
> +	clk_dm(VF610_CLK_PLL7,
> +	       imx_clk_pllv3(dev, IMX_PLLV3_USB_VF610, "pll7",
> +			     "pll7_bypass_src", anatop + PLL7_CTRL, 0x2));
> +
> +	clk_dm(VF610_PLL1_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll1_bypass", anatop + PLL1_CTRL, 16, 1,
> +				 pll1_bypass_sels, ARRAY_SIZE(pll1_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL2_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll2_bypass", anatop + PLL2_CTRL, 16, 1,
> +				 pll2_bypass_sels, ARRAY_SIZE(pll2_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL3_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll3_bypass", anatop + PLL3_CTRL, 16, 1,
> +				 pll3_bypass_sels, ARRAY_SIZE(pll3_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL4_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll4_bypass", anatop + PLL4_CTRL, 16, 1,
> +				 pll4_bypass_sels, ARRAY_SIZE(pll4_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL5_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll5_bypass", anatop + PLL5_CTRL, 16, 1,
> +				 pll5_bypass_sels, ARRAY_SIZE(pll5_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL6_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll6_bypass", anatop + PLL6_CTRL, 16, 1,
> +				 pll6_bypass_sels, ARRAY_SIZE(pll6_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +	clk_dm(VF610_PLL7_BYPASS,
> +	       imx_clk_mux_flags(dev, "pll7_bypass", anatop + PLL7_CTRL, 16, 1,
> +				 pll7_bypass_sels, ARRAY_SIZE(pll7_bypass_sels),
> +				 CLK_SET_RATE_PARENT));
> +
> +	/* Do not bypass the PLLs */
> +	for (i = 0; i < 7; i++) {

Define a macro for 7, not use magic number.

> +		ret = clk_get_by_id(VF610_PLL1_BYPASS + i, &mux);
> +		if (ret)
> +			return ret;
> +		ret = clk_get_by_id(VF610_CLK_PLL1 + i, &pll);
> +		if (ret)
> +			return ret;
> +		ret = clk_set_parent(mux, pll);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	clk_dm(VF610_CLK_PLL1_SYS,
> +	       imx_clk_gate(dev, "pll1_sys", "pll1_bypass", anatop + PLL1_CTRL,
> +			    13));
> +	clk_dm(VF610_CLK_PLL2_BUS,
> +	       imx_clk_gate(dev, "pll2_bus", "pll2_bypass", anatop + PLL2_CTRL,
> +			    13));
> +	clk_dm(VF610_CLK_PLL3_USB_OTG,
> +	       imx_clk_gate(dev, "pll3_usb_otg", "pll3_bypass",
> +			    anatop + PLL3_CTRL, 13));
> +	clk_dm(VF610_CLK_PLL4_AUDIO,
> +	       imx_clk_gate(dev, "pll4_audio", "pll4_bypass",
> +			    anatop + PLL4_CTRL, 13));
> +	clk_dm(VF610_CLK_PLL5_ENET,
> +	       imx_clk_gate(dev, "pll5_enet", "pll5_bypass", anatop + PLL5_CTRL,
> +			    13));
> +	clk_dm(VF610_CLK_PLL6_VIDEO,
> +	       imx_clk_gate(dev, "pll6_video", "pll6_bypass",
> +			    anatop + PLL6_CTRL, 13));
> +	clk_dm(VF610_CLK_PLL7_USB_HOST,
> +	       imx_clk_gate(dev, "pll7_usb_host", "pll7_bypass",
> +			    anatop + PLL7_CTRL, 13));
> +
> +	clk_dm(VF610_CLK_PLL1_PFD1,
> +	       imx_clk_pfd("pll1_pfd1", "pll1_sys", anatop + PFD_PLL1_BASE, 0));
> +	clk_dm(VF610_CLK_PLL1_PFD2,
> +	       imx_clk_pfd("pll1_pfd2", "pll1_sys", anatop + PFD_PLL1_BASE, 1));
> +	clk_dm(VF610_CLK_PLL1_PFD3,
> +	       imx_clk_pfd("pll1_pfd3", "pll1_sys", anatop + PFD_PLL1_BASE, 2));
> +	clk_dm(VF610_CLK_PLL1_PFD4,
> +	       imx_clk_pfd("pll1_pfd4", "pll1_sys", anatop + PFD_PLL1_BASE, 3));
> +	clk_dm(VF610_CLK_PLL2_PFD1,
> +	       imx_clk_pfd("pll2_pfd1", "pll2_bus", anatop + PFD_PLL2_BASE, 0));
> +	clk_dm(VF610_CLK_PLL2_PFD2,
> +	       imx_clk_pfd("pll2_pfd2", "pll2_bus", anatop + PFD_PLL2_BASE, 1));
> +	clk_dm(VF610_CLK_PLL2_PFD3,
> +	       imx_clk_pfd("pll2_pfd3", "pll2_bus", anatop + PFD_PLL2_BASE, 2));
> +	clk_dm(VF610_CLK_PLL2_PFD4,
> +	       imx_clk_pfd("pll2_pfd4", "pll2_bus", anatop + PFD_PLL2_BASE, 3));
> +	clk_dm(VF610_CLK_PLL3_PFD1,
> +	       imx_clk_pfd("pll3_pfd1", "pll3_usb_otg", anatop + PFD_PLL3_BASE,
> +			   0));

It should be fine for using below, same for all:
	clk_dm(VF610_CLK_PLL3_PFD1,
	       imx_clk_pfd("pll3_pfd1", "pll3_usb_otg", anatop + PFD_PLL3_BASE, 0));

Regards
Peng
