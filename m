Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C7606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=M0dZfkts;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tHLyFDVD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE2DF40599;
	Mon,  7 Dec 2026 09:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHVVnHYhHS47; Mon,  7 Dec 2026 09:09:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 44B3440564
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634572;
	b=R/nlozOdMMNyDr0olCN1orxRWIooRuIg2oDjqC4SMkknbQ6A9amrZ+WQexAbqmuqYY6z
	 cQ9TeaUIsIxDY6UGV5Sw3oahSLNVGzI03T4BK4+vVaIz7tX8F2Bsr29kkvjXSR00W5mW8
	 48W/C/aL6ZWLTMATwQENROSZkmmsxR9VuHyIMkx1A/goesrzUm5Tsga9lksRdVxp36jFr
	 FW7xI4DAGRlvX4OdvQtWXu10cPF2M8R6WIkzHCtE2D0znUeQcVgu4FCBOTBdrScF516mT
	 ukqP5AVG5qVhwW1RB7ahA3W9s2Dc0BSqZYMpotodllXdQHlgUzUwXYZYxSUJVDSkY6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
	b=W15b7yumiAzi2TL6FcTOOwHBLwMnjPSE9VACjBrWqdoHxcsNcJGGE1/hnRDlM6B0G7Ay
	 jLdv8sbs31cgFLzehP9B3L0wqNqCKAWyd2QSWHt3iPCMls6XET3ShhoIiBAUt/uSkVPuQ
	 5d0oSG14mdV7buvhf8qQNT0uLA8HMMuUQ7Qq21WdqLeBsQTRmsz7IOpHsIu7l49ufP7/f
	 WKOi7gV84XEG/9g2aGtmL9PPyKo2/5trtif10UpOGd+C6r5ldReGIpHVjHllwckgaBByk
	 jeykJPuASfcC6EyMf24dboXkQAE71OxNybsa4kltyDlk7cmTYsTUEIWSUAO/SRo0YOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	spf=fail smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tHLyFDVD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796634572;
	bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M0dZfktsT3dwxlDJbvNV1EmP+ayhVlzQjSNLiOj0hoao17JMSzcBanNjSYfrhwJnN
	 xnwLx2LyeheBvbojAbIETYbBylNwO1eKWIBhRXLt+CP87x8/wcnhyNWbrI690WmzhF
	 5A6u+Q/U8Ebm2U2BPBHVDwvpTLEzvsscQhI76fS5uKOYvHh7/H+QD0OgL/VrdIi9lr
	 6/LRm49ceuCIR0LlcmtwAaVljxQYvyUvIa0l1WT5nFBiPOUHd+2aVJKKyFO7iseA10
	 Fu/ETfxKGFkWlrh7p6la54Ma16LZJf1b6x7Mj9RQZo8Gu113xsPi6QJZ7fvMvaxzsp
	 +EulNQrycpNkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44B3440564;
	Mon,  7 Dec 2026 09:09:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB500E0
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:09:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A1D8240564
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:09:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73GV-tgYPRRd for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:09:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A24B840536
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tHLyFDVD
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A24B840536
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:09:27 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 560E683EF9; Mon,  7 Dec 2026 10:09:24 +0100 (CET)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 5B9E0844F6
 for <u-boot@lists.denx.de>; Mon,  7 Dec 2026 10:09:17 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=none (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=peng.fan@oss.nxp.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lIbfSMSVJqAO9+GRt8Cf/ityd+xTl89NyP7wvJmtrUM=;
 b=tHLyFDVDZMI1iinQaeDAXoNNutKSRjo5RDrI0WTHUmIKZ0M1t5L+iEySgeyQDVuxoK22y4Ttq5W8AKWyvqJftil7gffII81sUDjxH4xvxiHVJucFmwuS+gsg71zUNN2F5WjGb2vi/cbEAofZb1+dCsrFGW9sgLbnGgsOioDe72BqIOdOoUVCugulTteorYY0xNJ1a+6Nk2T/2DedVP83co6tLBxDPC9ADU7CqeKxDkjbEhk1trOeMV9r1NNwitMDSuK6cFYvUmIZc+UE99Fnnxy8qxsZjN4b55ZSpt8nz7De5kvaJsK3aAU5+qcPMJtULvs5PPnXZGiEQyFVzt2eTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM7PR04MB6838.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 09:09:15 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:09:14 +0000
Date: Mon, 7 Dec 2026 17:05:50 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: u-boot@lists.denx.de, Andre Przywara <andre.przywara@arm.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@gentoo.org>,
 linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 0/3] power: axp: Fix AXP318W bugs and extend SPL support
Message-ID: <axZ27tFBpwy8SJjK@nxa18884-linux-1.ap.freescale.net>
References: <20261123011534.1692975-1-alastair@d-silva.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123011534.1692975-1-alastair@d-silva.org>
X-ClientProxiedBy: SI2PR01CA0051.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM7PR04MB6838:EE_
X-MS-PublicTrafficType: Email
client-request-id: 139271a9-29f1-4a2a-bc18-dbed7a133147
request-id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Office365-Filtering-Correlation-Id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|23010399003|1800799024|11063799006|6133799003|261021121427099003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3lTHhYfgNwemE1XV0PR9xvJOKvXRDzFCSPYYdHFjYR/AeLT15iTwgGZoXP+KcyW/7uXOfLtaOsW5iPbdIAJ/a/Obq/AEgThyDnuEQcngATxPIqV8+J1nMRHdLtRSyQRZDliarwemLrbA9IOzgcd1gdAwAeI6Kp9YHXd/wjQ+Y/UmPy/6aBUhM5vDbdC6I2TEoXJ/UFxpe2ac1W6ns/JuhlKfSCZhnUzJ2Qi+le5cL1H1NQE48BR3GpLFDFAFP9D27TcexJQccn1UhH4+xN3xLaFfTb247jyOICO0fSY3QeR1u6NCSI8MSFx+cBomNy4g3k9k1BvaWPB3ES0vgKrudnbgDksdgSXGTe/FWEycbVartT1ThOOfPQMIujSBQYEu8NKO+12yLlkmy8x3+3UUZEBcXMItokcy7Lk9NJEu55+wQU448q4hB9IwD8Zw4GaePJaEa7MmLIZVDbtQ++KUsN3x/dDma8FUUiqOWW0YTvY0uNdU5aQrvgWUFDXBuhRjrf+QP6Lu8IsRx7VSzrirHOH84eKIIcyFY2j7r6gwldEVet0FW9CBTWY3smkNqDzIl2PbTnDV08JETvwI2wt3oKSWadLhSY2M6N23Z9Khe6ZQHDvoxtJG9D2jsk2DXPHCf7gBWcMiSb8NdM0YanK0wwV55qY6ACxSmJr0wd1ELlc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(11063799006)(6133799003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nY6vDkVpd7HZGjRTdEAVT4SUzXYSTegy7o0OeO47RpYsKowt7CIw1gdyIcnB?=
 =?us-ascii?Q?KXOydqBs9V7kLgHMNZGnq32HIxYHJRYEhPLj4gS1NDQ4kq68kHbOUc0XKjFP?=
 =?us-ascii?Q?XHB70DaEiS5vvimn2EGQYqjbJZB661gg68o6EX/whwrbXnc5gTL49NKN9xYs?=
 =?us-ascii?Q?K3RESQr+3lz1Ic9rkTVNCAmsminJSoHgvWt8cr9cNngreyb2LOHJI3FOo0wk?=
 =?us-ascii?Q?3Jcj9qpw46vHT9FqWweLtwEo523wqADtFFDf5gXIuE8yQSefiNXx1QRZIM8u?=
 =?us-ascii?Q?W6RtC6i2zv0YLYE3uUkzKgHPo+xZin3XojQWDvnns4VXy7fSHaP7Rmtq+J6t?=
 =?us-ascii?Q?vNOUg1PUB0pBwT+AgdJ7946VIMVnCJCHQzwDjWctqh9u++auM4ERCuIqadMD?=
 =?us-ascii?Q?iq6IgzN0rb8MQJhqC38L47IddO7Xnd95xbBlS3TqifhJCqL1qhLLObMkQ4eG?=
 =?us-ascii?Q?sg5BjmjGzgY1PDp++S06UqmNWXtwT0PaOGWxpUGNNb9bVZBw4UWZlI8t5swt?=
 =?us-ascii?Q?lBG/CSgZ1dYgGAxEaS4Lgrl0V+97kO2p4izCBv4Pm6IysRMj4QX4lnJITaXJ?=
 =?us-ascii?Q?6a1M2NIUW/yvyxUR0nimRKsNKo5FcwA098sxMfWHv0dS5jBbbeSbjUK5x4EN?=
 =?us-ascii?Q?nXGhomZTg4QsGJo3a1VZUricJcwr36mWp4784d1iGcZ/2yCL+j3srUEXdKYd?=
 =?us-ascii?Q?p5tK3ePUAZKdXxaB7V7iBbzWA56OxYTit4SfDkxmdS2zzHD7BVKBNrEDTwGI?=
 =?us-ascii?Q?AYFDk4PffvoAImzR5vXjd9cO6NXlMbtvHS5zgH+KDN6/eHMf487qdBEAajHD?=
 =?us-ascii?Q?+6HGW7/aaovG1mZueBbqnUODRMM/BvsNR74DXNusIzTJmyG8PlGVt2oitPb5?=
 =?us-ascii?Q?Zaf9d8+gB1GHQh2yujdJn8tAFUZIy8NnRWla0T5G0ASXVjTN8DaM7PFvfD3W?=
 =?us-ascii?Q?2/Gm0nACA+1oXCpjTnIxMNKgoPDN6dj3peRsP8ol0SoulV9Nr+maLn85DrZL?=
 =?us-ascii?Q?WkjXTOZhKv30Y88BGFGx6CawWutULFoxQMZEi2ghcLrRKMPvtIL523xxq3I6?=
 =?us-ascii?Q?M+crV6WpVQzBY5NcMD9Zd/c54CflsoQp1E/plNlPiJLTXQqWaC41bp0nDvpJ?=
 =?us-ascii?Q?nQJauCjW0ogofCAIC2SoK9UUMc1Do98pbpxmEor7QDJ8azuhvN5ZTpbYTFFR?=
 =?us-ascii?Q?AJfySP9iF6ZMgT+1k5Q48nM9m9ZMI82+ro3xcVHR2lWkCEzT497Y3nGQbaif?=
 =?us-ascii?Q?x24lfBA9Hto+NAeiY+VjT4021kzXIYqvsSdVt8vvAxhy/m98aRdWrs8eautO?=
 =?us-ascii?Q?h/FfcxpvZ3H2pxINeCIhCLB29MNjgBkhosSYWU0hywN39zdoM+wR624WMIm8?=
 =?us-ascii?Q?4F3FB5C+65VM5/z/rBSWJvhXes1JAds+yBk4OchPHYZdl6qQNihfb0lHQpA2?=
 =?us-ascii?Q?FDr5CO5VwdHfxliGoqSl/wJfcIdU1EuMxdU9Q/stdIngGgvEx5jU3nISreoP?=
 =?us-ascii?Q?9+snQ/1iIAI/3oTqtPkq9i64a1e87jSOA+nLTQMMiVx0pK+l+jru8wCMU9WO?=
 =?us-ascii?Q?NaL+ebtIjvFv98+Q3ckAjsDm2ganm71OSCabTD21VRKD5ejDCdnaDh5OLKzu?=
 =?us-ascii?Q?riV9PAcwvQDLBN0Ib+LgvfUwtkkOxp9bMs7o8QLJ1NifEZTcOMxqfcaoLj+X?=
 =?us-ascii?Q?M+EnNCgzHrmwYICDxnOlJgavStq08310V9SrJtq1QCiAyZ3LTYaJihlVz11I?=
 =?us-ascii?Q?7FLj9h+Uh/YkesEtYvk4x1m7XcMZnzLJGMBFZWwD6rSO4vyJfwoG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80c90c48-589e-4075-1ffb-08df5441c398
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:09:14.3616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ax4or28vAwA9Et3QywCIDa5c4IdBWezHhMO2KK+Qk0kadd8dYSSAaDsARkfW5NvPK6o4jVYhAiv2P04/2uaf/DXlbhkgAyVGv/daUi3k82xMJyYVjdH6d0OBzojjbHHQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6838
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 12:15:31PM +1100, Alastair D'Silva wrote:
>This series fixes two bugs in the AXP318W PMIC/regulator drivers and
>extends SPL power support (needed by the Orange Pi 4 Pro):
>
>1. Fix the ELDO1-ELDO6 voltage mask (0x1f -> 0x3f) so voltages above
>   1275 mV read back and clear correctly.
>2. Use register 0x55 instead of 0x32 for AXP318W sysreset poweroff.
>3. Add AXP318W DCDC6/7 and ALDO/BLDO/DLDO/ELDO support in SPL, with
>   read-modify-write updates and -1 OTP-default skip semantics.
>
>Alastair D'Silva (3):
>  power: regulator: axp: Fix AXP318W ELDO voltage mask
>  power: pmic: axp: Fix AXP318W sysreset shutdown register
>  power: axp: Extend AXP318W SPL support with DCDC6/7 and LDOs
>

Applied patch 1, 2 for fixes.

Thanks
Peng
