Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBD2606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m4hulOr4;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Nrn7HypW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C680040D74;
	Thu, 10 Dec 2026 22:23:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7Z_CTRJe6RO; Thu, 10 Dec 2026 22:23:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6EA9640B30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941389;
	b=heXKsz02+gGBfq8xmonZFhh6AmWHneDmepOs5bozVh+rK7J3IF6KxGvsRA8ZyMx9l2uz
	 6+90s+3uW2GzAt3rCMspuwKL6lTe7TxIw8i7roYU48n4r2/AnCybGHLKrfh9Fp8PVFELd
	 mwL6R2Qy2t4Y3sp62OUfRfSHF7gO9s7FvR5bCA5qu1ylEtxM7l0mQHJs2DtnYW6tOpv/+
	 bJ3X3nCUw8C0/sg2zKhTt0nvKQKYtKwMqEEjsRFkNQoh54zlr5OF0iWCMdrOhiq8PiGys
	 nun2MhLI9nH1WKcjmo0cNAixUZyAtKOWwkaTex67SHsg5HaZY1o/Q0GnUwYNm1wkwgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	b=CF58RIR/YpOuksKeXuBLRwSxz1TYSH5UdeAO9QS0unx2h3avtEF3yONVmZ+suHvrUs3i
	 PYMeC7FwaVO9zFodpYtjJUC2xt3CzDXwj+M80LwabC7Q7l3iaHjtmo5seRSIVTiNMv9Fx
	 9ACk5CKsTGTG9C+KOJRmZ4D+N0Sp5Bvk8kbNghOw17k2dVP3fpU+kRNAlkE7I30aFtk8s
	 rb+NkH8W/ofnbTcxo5zIuVzmQinpdcWwr4CzgOzuAMLPhaScEz0opV2H/Ipi3B4m7dCwI
	 KxiZwdswpRqf2hhOMUQSnZxW7w0GHR/vRWDNB7pt0WNSKVzyAh6ZWssztH5zokceY9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941389;
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m4hulOr4Emgu5U7JJ4RFus9mLCc8idKtncW2SFdvcVRxlnIOhvfWsQ5I5YQZewGze
	 dDq2D2F1lQihp+IkZyqkHOLt0rOY2aPepvFmR5VOc19gn7AiMGedWxL5wEyOLr2pBx
	 S9+hxYOc9fucaXP5+2fmW4eiz2Q+XR7H4L4I/J3oLtugGHeqInblpx1MKSzoLeni4S
	 wIzjGagga/irKfnu2yAK4t65QSyjDu3w123fB5zYNVLJFcrM8nobPeoWfDvnu8cNVR
	 aK1/QrvABxgmL9zwhnXBJXf1UZVIOWRN7fOOPAxIFsSQOeznBmsUMkdLFaxTL130t1
	 AHUUup+n/oEjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EA9640B30;
	Thu, 10 Dec 2026 22:23:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C6702325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C44A460AFC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pdH4Lfkzf1nh for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D5F460AE4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Nrn7HypW
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D5F460AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
 b=Nrn7HypWHDWPAJRIX8NVIzwZ4ZB5mtK3RKCwQszh61bAqgkEY9UyrdTtD398KkPcTTewzVfKsjapeuCYXLbFY9LjukOmhNwZnsBAGna68H9VILXUApBOA24ZGJHGABKRrhnJhljc4Is2Bg2t8P+269iFZcThVcGVoEknUgWhj14Wbh7/wK2cuEx/uczy3sIH6HoCKnYqbauyjLse4nzSirElQNaNCnzvvfRyvDTNRHfLEnuFJce+CL3X4KAhwpUbkyR9kMQyF5Xg7UVDIDHV6PFMw7SfM+PC2EESz3+DLwnnwDnNEzes/sGJZz0VgZLuBBXz269IubO6DeRnv3ZIhw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS1PR08MB7657.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:06 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:06 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Mark Brown <broonie@kernel.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v5 2/8] spi: spi-mem: Transform the read operation template
Date: Thu, 10 Dec 2026 23:39:45 +0300
Message-ID: <20261210203951.1476332-3-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261210203951.1476332-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0271.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::20) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS1PR08MB7657:EE_
X-MS-PublicTrafficType: Email
client-request-id: 20abeeb8-c87d-4d88-a621-b504aba92baa
request-id: 1cd4866f-958c-4779-11bf-08df56fdc641
X-MS-Office365-Filtering-Correlation-Id: 1cd4866f-958c-4779-11bf-08df56fdc641
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|52116014|7416014|11063799006|22082099003|18002099003|3023799007|921020|261026135527099003|261026121527099003|56012099006|261026130827099003|261022113327099003|261021121427099003|261028144727099003|261022115727099003|261021123027099003|261021133027099003|261021135927099003|261009221227099003|261026140227099003|261102123227099003|10067099003|261022105027099003|261009223027099003|261022075727099003|38350700014|261021130227099003|261102130727099003;
X-Microsoft-Antispam-Message-Info: Bqn+cddZPqDpZTlBeDb2hZ8uKZ9nAxZsQuxLuQONpm5bZGY5xDEgdd7cZL+kTtxBpx5QUJDTzceAijfIrisBpgXuixM4gqJ6z3EKJN4nGEYZEtSHpuHGBxTkuYCzFdi54S2GtrM4kjuD/U/SKGk810TQTBLAIMRvvWHMBK3CCezMB+E3kvYCwxnZ46b5d3bJ0p7v/Uub0nkrYIxrAVVjCfIRLzQw5ThBnJ7PH6bVsJx4zmi8i4cr2FE65zMhBAr2YkfiB9000fzV50tsG4guY/ZNKwC10KOBKJt4e27Uc6gE17nx8jBCM5YtXb+/p/bEt8lTqfb8F5cKOsuV6H5SSdVXH5vlry0Vjv1en/DqK2UVQWX3lobwVjjWS84nGwILXQ1tCxDGtq8TA8gNN+sgs8GEDOLKI9c75GkGStkFtbIT0Gb/5cUNK07QXcLoE07OYt9UWQYAOleZjmwXLxOZWMC+YRn7bp73QZ6yD4S4ZRmAgvKkmwtJCokwLsr1pClF2gZUpBdYjnAi92BGLYhZ2Z51QmAVgpQeTvUAPjzSGMy32q0x2LTfpv/m8xudCtyAonUORpy4Hcomu6dxykxK6GhAwXgq5Os1KBFfUbckw9loqQR7G8HCiVEYlHNgjfmyg5qgzzO6M8jtMgLEReTZzbfmi1x1N2aWmxaisRA4Ay73YmmC/7VdkazjVL/HZFy6g94GNDD+Y3HdsHOPCT9KaDZyedSTsFeUNZKusASk9Xg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(7416014)(11063799006)(22082099003)(18002099003)(3023799007)(921020)(261026135527099003)(261026121527099003)(56012099006)(261026130827099003)(261022113327099003)(261021121427099003)(261028144727099003)(261022115727099003)(261021123027099003)(261021133027099003)(261021135927099003)(261009221227099003)(261026140227099003)(261102123227099003)(10067099003)(261022105027099003)(261009223027099003)(261022075727099003)(38350700014)(261021130227099003)(261102130727099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OoUB300a8mhTtKUf2oTKrzP93I8tgLA9iydID5KhVOeAlcnz4tKrTOYQgxsG?=
 =?us-ascii?Q?sp71T4Ao0sW8GmevPcix6zd94yvwfS0gFiQmjYMpuYFLvCPlc6/Rku29lofB?=
 =?us-ascii?Q?3XKgqk5BQ74M1U1cqTXWLnanrudTXHXgVxv8iYaTmgWDdbRIgBpkHnVbVevy?=
 =?us-ascii?Q?xGeXX3WGi3NbAN5cyVMJ4kMJuxNln1R3C3uy6kk8TQoPvQUQiDk9+7Q8oi14?=
 =?us-ascii?Q?aaFQ/H8gJfI1N5+pRwkvVEsWfncR2/LxKAXYzaft5wDPlOLDMmOY89Trrq0a?=
 =?us-ascii?Q?VN2J0j4P2jjtDwgVut8LTU5H/lAa8QcZ3GdfYN9h4wsm4myOWE1Wgk7m3+Jw?=
 =?us-ascii?Q?XVE7NkRTJsns5LNstKrMVJ1QtMel9p6cDz2IqXeMHiOXVLPogqfAqNm/SSw/?=
 =?us-ascii?Q?yKDRRCImZC7sH6WEXTAP9W3T6HoqgIM653ngkUbCdRVGivpoUTNHSYf+IMAw?=
 =?us-ascii?Q?M55nG3BOmEfNbiV9enxKdjPRicPwFbFlhpLRag+87th6c9DL+MjV0w2xYRIY?=
 =?us-ascii?Q?DNtdn6Nc79tTACY7uHePxaPv048PFXoyIMo4W+Mb2P4COJqI4G8zkRRHqKuT?=
 =?us-ascii?Q?vyE7vj489FZoU0dngP7OkX/ynttVDTN6bfWZhPC0SX43FtaFnTXgyod967Pm?=
 =?us-ascii?Q?ozBpzjH2Jj1zG9+6Ea9EnfUnXC6L4j5aG5IzuJWdv/EmXbqYL9qEOspVbjle?=
 =?us-ascii?Q?6dDZWaXdagAppbqI+zUKgsSVPY3cF1p10F9xN0adgpo0ujfUmMcqdJG7YCdZ?=
 =?us-ascii?Q?RkafdnmHmWb/JWR38LTPu8DJHKt4nJMoNLdKnetFsvSTBaMAeH6qvnEkeyrj?=
 =?us-ascii?Q?I1A4dzj/4XdlVV8ZzonqXS7qOicpsfc9KqJ/snmdNL+L/m3EfM0zLkd9t12T?=
 =?us-ascii?Q?M4pBOCIhn8yiWdpFZu3RTLRbcNTa52Ps6p9rTBhCUS4qNpGANx5wuFch0UaW?=
 =?us-ascii?Q?KaTdBuBUsGpdpeloTAPP6X9l1K+QWskc9/sHyQ3nXul5jjEIZGieD55e9nOY?=
 =?us-ascii?Q?SyJNx6c5p12gO+0CGdzTlfroa3IwtC0EWI48MAlCocluYUSfnw3lEUjCAGIn?=
 =?us-ascii?Q?1aGD/M50xf+jlmS/ehEQqjhrqzqfpy703WMa+taiAsjk//lhL5c1xubvTqV9?=
 =?us-ascii?Q?lh0rFsQsTLaZlzbhD6UoAXxCJ1NIq79SecR4fWdcANnXVQYAkTO4qeDdzQrm?=
 =?us-ascii?Q?rKNgHbBEXNGYXZt+yhaGSEdRM/6jqNH0Rc0N02kmoDumTuyveKn3Z3Lv1D+v?=
 =?us-ascii?Q?YrSRNUoofoXpCB4B3isWfa2CthnuWITEFcwRtCokMmViJGCQ7W0K4LlkvHPV?=
 =?us-ascii?Q?5AskfaXV5lopg4i4Fkjtii5co5RuKXYUg/ESyI7V4aXacIC1wLWrGw3T55X1?=
 =?us-ascii?Q?H2i/7ISHtkQWDeEmdlkaJhMFD84xGGK0cHiNVhaJvFLmPJacCLNMp25NgQtM?=
 =?us-ascii?Q?k47YJ0tPU3qpIJ0BxXouXm57cgMGHUXMC8sKOGq7adEk2KB2VCJEiFU4QBoy?=
 =?us-ascii?Q?WMH6mXzTOP5JSYz8nIxxPWto92NB+VNCT5IMYVNFfQSG5pZjD4GNM60hyvxp?=
 =?us-ascii?Q?sur+YueXBfh0jeAGGbjFCHnE/nQ9Ou98ueNTuZYxqZqa1Fve28UkKNA+/IBm?=
 =?us-ascii?Q?2Pp38s9Ce3ipXJnRlAIwne2OrT724XaDRt5WOnknBHW/2eIdSxyAzusuW+eW?=
 =?us-ascii?Q?uxifmCGaB+tIF3JjNsO0jnXmkX3Yn+stUd2S9WoXCmkGeujvQMCBwTGFg5pV?=
 =?us-ascii?Q?OEsIt1pcAHCilkmOmHLzYlJXm5n3puQ=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cd4866f-958c-4779-11bf-08df56fdc641
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:06.4801 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l2rk0vDvL6+o7+XAfdFKveUfm+B75pJfbysWdLd54wy7JQQKnHtSvGGIRV/7RXLSE1RSv5QiuZSnSL/58IJMeAyO9sSxesDwd+ilRbG1jsU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7657
X-Mailman-Approved-At: Thu, 10 Dec 2026 22:23:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Miquel Raynal <miquel.raynal@bootlin.com>

As of now, we only use a single operation template when creating SPI
memory direct mappings. With the idea to extend this possibility to 2,
rename the template to reflect that we are currently setting the
"primary" operation, and create a pointer in the same structure to point
to it.

From a user point of view, the op_tmpl name remains but becomes a
pointer, leading to minor changes in both the SPI NAND and SPI NOR
cores.

There is no functional change.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 39d0ea33123ffe0214217b529830ad91574c8757]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/mtd/nand/spi/core.c    |  4 ++--
 drivers/mtd/spi/sf_probe.c     | 22 ++++++++++++----------
 drivers/mtd/spi/spi-nor-core.c | 20 ++++++++++++--------
 drivers/spi/airoha_snfi_spi.c  | 10 +++++-----
 drivers/spi/spi-aspeed-smc.c   |  8 ++++----
 drivers/spi/spi-mem.c          | 15 ++++++++-------
 include/spi-mem.h              |  3 ++-
 7 files changed, 45 insertions(+), 37 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index fb8ca0a787d..14a8703d34f 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1174,14 +1174,14 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	info.offset = plane << fls(nand->memorg.pagesize);
 
 	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
-	info.op_tmpl = *spinand->op_templates.update_cache;
+	info.primary_op_tmpl = *spinand->op_templates.update_cache;
 	desc = spi_mem_dirmap_create(spinand->slave, &info);
 	if (IS_ERR(desc))
 		return PTR_ERR(desc);
 
 	spinand->dirmaps[plane].wdesc = desc;
 
-	info.op_tmpl = *spinand->op_templates.read_cache;
+	info.primary_op_tmpl = *spinand->op_templates.read_cache;
 	desc = spinand_create_rdesc(spinand, &info);
 	if (IS_ERR(desc)) {
 		spi_mem_dirmap_destroy(spinand->dirmaps[plane].wdesc);
diff --git a/drivers/mtd/spi/sf_probe.c b/drivers/mtd/spi/sf_probe.c
index dee03662d45..0d01753b884 100644
--- a/drivers/mtd/spi/sf_probe.c
+++ b/drivers/mtd/spi/sf_probe.c
@@ -21,14 +21,15 @@
 static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
-				      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
+					      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->read_proto);
@@ -49,14 +50,15 @@ static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 static int spi_nor_create_write_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_NO_DUMMY,
-				      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_NO_DUMMY,
+					      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->write_proto);
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 7bc889c9629..d568b19058f 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -401,15 +401,15 @@ static ssize_t spi_nor_read_data(struct spi_nor *nor, loff_t from, size_t len,
 		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;
 
 		if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.rdesc) {
-			/*
-			 * Record current operation information which may be used
-			 * when the address or data length exceeds address mapping.
-			 */
-			memcpy(&nor->dirmap.rdesc->info.op_tmpl, &op,
-			       sizeof(struct spi_mem_op));
+			struct spi_mem_op *tmp;
+
+			/* temporary use another dirmap template */
+			tmp = nor->dirmap.rdesc->info.op_tmpl;
+			nor->dirmap.rdesc->info.op_tmpl = &op;
 			ret = spi_mem_dirmap_read(nor->dirmap.rdesc,
 						  op.addr.val, op.data.nbytes,
 						  op.data.buf.in);
+			nor->dirmap.rdesc->info.op_tmpl = tmp;
 			if (ret < 0)
 				return ret;
 			op.data.nbytes = ret;
@@ -447,10 +447,14 @@ static ssize_t spi_nor_write_data(struct spi_nor *nor, loff_t to, size_t len,
 	spi_nor_setup_op(nor, &op, nor->write_proto);
 
 	if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.wdesc) {
-		memcpy(&nor->dirmap.wdesc->info.op_tmpl, &op,
-		       sizeof(struct spi_mem_op));
+		struct spi_mem_op *tmp;
+
+		/* temporary use another dirmap template */
+		tmp = nor->dirmap.wdesc->info.op_tmpl;
+		nor->dirmap.wdesc->info.op_tmpl = &op;
 		op.data.nbytes = spi_mem_dirmap_write(nor->dirmap.wdesc, op.addr.val,
 						      op.data.nbytes, op.data.buf.out);
+		nor->dirmap.wdesc->info.op_tmpl = tmp;
 	} else {
 		ret = spi_mem_adjust_op_size(nor->spi, &op);
 		if (ret)
diff --git a/drivers/spi/airoha_snfi_spi.c b/drivers/spi/airoha_snfi_spi.c
index 769ec956793..30feaca25e6 100644
--- a/drivers/spi/airoha_snfi_spi.c
+++ b/drivers/spi/airoha_snfi_spi.c
@@ -545,7 +545,7 @@ static int airoha_snand_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	if (desc->info.length > SPI_NAND_CACHE_SIZE)
 		return -E2BIG;
 
-	if (!airoha_snand_supports_op(desc->slave, &desc->info.op_tmpl))
+	if (!airoha_snand_supports_op(desc->slave, desc->info.op_tmpl))
 		return -EOPNOTSUPP;
 
 	return 0;
@@ -565,7 +565,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_read() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.in = buf;
@@ -584,7 +584,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	 * DUALIO and QUADIO opcodes are not supported by the spi controller,
 	 * replace them with supported opcodes.
 	 */
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE:
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE_FAST:
@@ -767,7 +767,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_write() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.out = buf;
@@ -782,7 +782,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	/* minimum oob size is 64 */
 	bytes = round_up(offs + len, 64);
 
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_PROGRAM_LOAD_SINGLE:
 	case SPI_NAND_OP_PROGRAM_LOAD_RAMDOM_SINGLE:
diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index fb773c44fec..b6f3bd0685b 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -982,13 +982,13 @@ static int aspeed_spi_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	struct aspeed_spi_priv *priv = dev_get_priv(bus);
 	struct dm_spi_slave_plat *slave_plat = dev_get_parent_plat(dev);
 	const struct aspeed_spi_info *info = priv->info;
-	struct spi_mem_op op_tmpl = desc->info.op_tmpl;
+	struct spi_mem_op op_tmpl = *desc->info.op_tmpl;
 	u32 i;
 	u32 cs = slave_plat->cs[0];
 	u32 cmd_io_conf;
 	uintptr_t ce_ctrl_reg;
 
-	if (desc->info.op_tmpl.data.dir == SPI_MEM_DATA_OUT) {
+	if (desc->info.op_tmpl->data.dir == SPI_MEM_DATA_OUT) {
 		/*
 		 * dirmap_write is not supported currently due to a HW
 		 * limitation for command write mode: The written data
@@ -1058,12 +1058,12 @@ static ssize_t aspeed_spi_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	int ret;
 
 	dev_dbg(dev, "read op:0x%x, addr:0x%llx, len:0x%zx\n",
-		desc->info.op_tmpl.cmd.opcode, offs, len);
+		desc->info.op_tmpl->cmd.opcode, offs, len);
 
 	if (priv->flashes[cs].ahb_decoded_sz < offs + len ||
 	    (offs % 4) != 0) {
 		ret = aspeed_spi_exec_op_user_mode(desc->slave,
-						   &desc->info.op_tmpl);
+						   desc->info.op_tmpl);
 		if (ret != 0)
 			return 0;
 	} else {
diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index b911134bfa9..667674c5f01 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -573,7 +573,7 @@ EXPORT_SYMBOL_GPL(spi_mem_calc_op_duration);
 static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 				      u64 offs, size_t len, void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -593,7 +593,7 @@ static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 static ssize_t spi_mem_no_dirmap_write(struct spi_mem_dirmap_desc *desc,
 				       u64 offs, size_t len, const void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -633,11 +633,11 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	int ret = -EOPNOTSUPP;
 
 	/* Make sure the number of address cycles is between 1 and 8 bytes. */
-	if (!info->op_tmpl.addr.nbytes || info->op_tmpl.addr.nbytes > 8)
+	if (!info->primary_op_tmpl.addr.nbytes || info->primary_op_tmpl.addr.nbytes > 8)
 		return ERR_PTR(-EINVAL);
 
 	/* data.dir should either be SPI_MEM_DATA_IN or SPI_MEM_DATA_OUT. */
-	if (info->op_tmpl.data.dir == SPI_MEM_NO_DATA)
+	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
@@ -646,12 +646,13 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 
 	desc->slave = slave;
 	desc->info = *info;
+	desc->info.op_tmpl = &desc->info.primary_op_tmpl;
 	if (ops->mem_ops && ops->mem_ops->dirmap_create)
 		ret = ops->mem_ops->dirmap_create(desc);
 
 	if (ret) {
 		desc->nodirmap = true;
-		if (!spi_mem_supports_op(desc->slave, &desc->info.op_tmpl))
+		if (!spi_mem_supports_op(desc->slave, &desc->info.primary_op_tmpl))
 			ret = -EOPNOTSUPP;
 		else
 			ret = 0;
@@ -779,7 +780,7 @@ ssize_t spi_mem_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_IN)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_IN)
 		return -EINVAL;
 
 	if (!len)
@@ -819,7 +820,7 @@ ssize_t spi_mem_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_OUT)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_OUT)
 		return -EINVAL;
 
 	if (!len)
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 8c20feebfca..81166492da2 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -211,7 +211,8 @@ struct spi_mem_op {
  * direction is directly encoded in the ->op_tmpl.data.dir field.
  */
 struct spi_mem_dirmap_info {
-	struct spi_mem_op op_tmpl;
+	struct spi_mem_op *op_tmpl;
+	struct spi_mem_op primary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
-- 
2.53.0

