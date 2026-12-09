Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B95606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UjD+7q+J;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=lPcdy9Zr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0785C40ACB;
	Wed,  9 Dec 2026 22:10:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id faCbjbyUCq7G; Wed,  9 Dec 2026 22:10:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0899740A99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854201;
	b=FHYVqK3VJW+MToJJ8m8oucF+XjvqVstiLE/1CXS0Gt6tYiAA8Vwp8s38o/d9sPyJdoPn
	 DJokb846/mGa0eNNE6LUs1dYXzwjCln8MNYa8LRP9UZ4oC3kTM1qL+Jt34drzDyJBAU8h
	 FBFuAlwvF0QxMS2oYq1Fq1RF2SFuAihGThGcbWJSbq7fjfrNsmnC8CkQNAWKIhsS4S4X+
	 vlE8gKnkBbwZzoJXNSueXNGAULVRueOxu40cRBQWOLA1VLsv4LFES4P0eRZClWtB7TeIA
	 x57aMYMN+qN/eie7tx1Ya0pKh7TLhO11ryzxgsZ2b9xgac762o1pCFSwvFxdLrNbJBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854201;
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
	bh=axP/uZA215c1HKfQ9eiaMzqqhIRnATyxt4SHRSggSos=;
	b=ntEbpW1Rh58KFwPEXv3UDaEhpXH1v7eoh4fGaJNo8txbU2a24IboKCPClvXygWJVE2gZ
	 84f/xj5W+IQGXuSp/SuDMrEY6OJ4+zuu2t+oVby+ix7WbQCWIQ+49f8fvHrNW9F2vUuD6
	 9JNMdBaCDOWVImeIbFgfK1I2aBpFL7F7vHyW+LEUh18/JoCd7mxl5VD9gX7jLSGS1K+uI
	 TgYHGuiJurmgX1e52L0/e6YmVD6OZtMBhkjuuyUKpxH+g6hIJjVlES1VYYpqaTEIU2shN
	 mF9cBc1buh5lBuXBiHYdFfhE3hxJRFkJAX57EVYIF9BHQU4jNlZQ7uRE+KWV586OSaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854201;
	bh=axP/uZA215c1HKfQ9eiaMzqqhIRnATyxt4SHRSggSos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UjD+7q+JQWxkzOxRVOEY4g85d6l5K6UUAJicxgriE1r1NQNyjdAQGgG4EBFtgUTB3
	 KPJjVTqeoyKpnDyp1egQ5EqM6MVETijTWga6UENDKwVR24l8X2AKZFwfBKyzo5eudC
	 BHkfFbCNT2bswsK6Jb8tzCfd1EoVvdxMAa+sZrhnFfFpSht5rsturivqlOdSc7Vo5G
	 a8Z/v9lLjbfB+kau9m3HmUFYRCMjQdh3nCERedc8jdlkrWvKF7TlQW4us1heWA8eG+
	 ws1JkrLoqiU78oHPJi5iyqXBy5Wc1dHQHHHOs7Ifk9QbiNLqITh0vD7Cuj/CY1I2s0
	 BVoV+NaPvZKsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0899740A99;
	Wed,  9 Dec 2026 22:10:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1DA4426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AFFCE40724
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XgMM0e976aRJ for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:12:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 65F41405EA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=lPcdy9Zr
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 65F41405EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=axP/uZA215c1HKfQ9eiaMzqqhIRnATyxt4SHRSggSos=;
 b=lPcdy9Zr9XYtDrICsJJEUNaneobbBgO+vh/1+inK2aICGRvezfw92AN6LdDKZG/3L6fbkdQdYrKfb9Z0nrlyLzguOdrVce5kIjRjCH3c7AWys4ak2u9sbZPzbK/breJ9X+UCA7rrBauuLwt7yTzK+cyGN1bX1cj7aE5FM2LgOcdBp+4MrGIfeqt2v/MfPIvCNdDW1qKykFSdZvdsb1pTTt1EsePYR8DpoPXfUovdJhOFD16r1gscK29NE16OLVJyIFF7TXb6OTA1YKPzskijfy6z4jHh+xWbg915mqMdlT6k2cU3oMicl+73NfihoJz1RUGv3yUb1GcJQju8eU2geA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AM0PR08MB5364.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:39 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:39 +0000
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
Subject: [PATCH v4 1/9] spi: spi-mem: add spi-mem caps support
Date: Thu, 10 Dec 2026 00:12:14 +0300
Message-ID: <20261209211222.3871071-2-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AM0PR08MB5364:EE_
X-MS-PublicTrafficType: Email
client-request-id: c81e8241-23aa-4460-8509-2b718f671d3b
request-id: 2f37220d-c332-4b2b-69d7-08df563927fc
X-MS-Office365-Filtering-Correlation-Id: 2f37220d-c332-4b2b-69d7-08df563927fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|52116014|23010399003|1800799024|366016|5023799004|11063799006|6133799003|261009221727099003|261009221227099003|261009223027099003|261009220027099003|261009223327099003|921020|22082099003|18002099003|56012099006|261022075727099003|261021123027099003|261022105027099003|261102130727099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: v+oiM2zgznVN9zJGTuTqSg2c1o48raNgDJVuXnUYUgo2lJLX8F2CqgnBzRJXS5zKK/gzddYyXe2PTB5EpJCHXSrFsBRD/xXsmtmqo4woTnPUJuA4LIENqgoXGHeNWa+OBU9Bp6u/wGKxo7PZVx7kn/e7QmBDmlQx04YuhV9yPUutLQihbMI93YmyCvbRccz2/U/i/0Zd8WsuVEPoL4CezUswpI7WT2IDNI2Od6iPL07X9TegvWIaDtvKceplGcXWudlBvSxWkrUlkA+7/zCO78d0lJi2DYECIxTdkPax2rCsmbvpFEihe3f8kgS4Pu31HYA0XsRzYJ/2MJapsVEtDo/K0LAK8jEV03fWaV2IJViHiA6CljEEIgwVMXFYdqfkWAodEKRHaZpSeE/BAU9Aw87n1HX4ihQJLCwcTV6ay12ODxE3WUhi7ZDm+6FgY39v44hfTn2hV9txSKIfE1oJmXbAxTa1F5B7l1pWNTGxrtFoThLMbW3LES8wTz3oa8i+IwDemtjaHfrsHtqliXKSt7KilohDOolsETocXGE+9yEQBilbIu7vgCiC3mPHfkIzntrRhsvyJtKuXyjWpKRDllAJSV4ErQy4KGgBvjnpPvPGAHN+huC8EBH1gNbVuhMedq+7pgZLuOFI0Q4mcHpKrgWBuz113pNT/f+P65Bvn2DeQLNazJ4EB0KKvA6GeFmhMt4zFNFyXx+ZPfDekJYofoNUSc7Vcz3a8sw9RWBz19nx14XG1b7x1crI5C+4KXsC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(52116014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(6133799003)(261009221727099003)(261009221227099003)(261009223027099003)(261009220027099003)(261009223327099003)(921020)(22082099003)(18002099003)(56012099006)(261022075727099003)(261021123027099003)(261022105027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?raYx1+ERDbCasGOiJI/HteE8HgJ15Ix+jY/+gwMN7zYjJg6tw7kYWQ7Le9e5?=
 =?us-ascii?Q?kRUMUtUE3kUBl9Xx2rdd/C/sUBECBfBg1d+M6v4rd6it+XvpnyTbpjny737R?=
 =?us-ascii?Q?7yGXLpFB+tzpLsdwuObvQ+HDsWmDijWQDT6XL+waHzXogTUwrpNT3+/BhBxn?=
 =?us-ascii?Q?u8T76mWxdDqpWsyRIms7g7SGvjYvtgx02ImKW9ft6NSsoGI4wzWjPXyD7cQT?=
 =?us-ascii?Q?yXcp+XjY1wZ04DkSvVLjckbKd7r9+It3Hja8MyDqkfc0ookyAtu9aBKSEMx4?=
 =?us-ascii?Q?yYgd6W/xCDBs0dUcSV+f8fHbTdO+gygSxLzO8UBUEgsk0hRCvgCj61cJDvip?=
 =?us-ascii?Q?PpmOdlwC0O6oSHs0eIvEojaP2JAYOv/z6e+B3NINOZK+UtKcx9yH8pGdxCbE?=
 =?us-ascii?Q?1DRbN58Jnn1l5RoXpG5SCnN8Dx9dfc5o9eYVYjIO8CJkuqkP41D5C/NOqmMK?=
 =?us-ascii?Q?zdN08PrOjjnz/U3kdD3VPyugvXSYiC9Uum9CusJ/oi2EPbMJBonQ0XcjFMnK?=
 =?us-ascii?Q?3HW/5AAyjyXOTswbZyxTwQmQ12PhQklI7F1ZuWp9fAX59oZtfd1p5By148OF?=
 =?us-ascii?Q?0jRTFj3x7xOyEst1OTefoPMXG30TA78MNnTz95TQmriDVn9eifmHF89dddfA?=
 =?us-ascii?Q?EuoBlSE+jrN5MmdDBLc8XMMot5gZP3HVeRapmD/4VASYSC1ia80DTqhaVeV9?=
 =?us-ascii?Q?7nw0DJoDMcGMjGTiLnrZESa9w8b9tQ7+IG0YEkRfM8wUJhM1FWoEHAqwlLzS?=
 =?us-ascii?Q?jqjdpGhKoryinhynMni7D5IzBBccQtbvHlNe5P4+O5VQooL9+g9a8PHT4l+C?=
 =?us-ascii?Q?zUVdM6ukeHrq4gfmk5oNGp0cLnzF6IFMHSIpfKCAociLDlFoldpO7szL2Ekl?=
 =?us-ascii?Q?ajoWaC3pCLvdvita2XJsn6ZRs13HaS/ghhzNQ0MUfyNQIPnrDyDw77ovsyIk?=
 =?us-ascii?Q?u84kuPAv1IW0lJTn6KIzidOYQoq6lq4Dd3InCRTEdv4ZTfgSs5AM17+hSoAE?=
 =?us-ascii?Q?e4m/G9woAuH5ygUmgF4uPMZy1JX2m0j0vI9N8PNSM4OZ/Ml1+5PLlIY9DJru?=
 =?us-ascii?Q?/iYvXQaWmrZSuOfxH6YyGAscm2ySeBgdICWz/n4raz/+c5u81eYk+Q47aaQZ?=
 =?us-ascii?Q?vHBzfiffgV5QIzfFAi+f/q4aolCTCd7gDDYOHViNsq85IIFH103ZO5v8Z9Tp?=
 =?us-ascii?Q?kSaWaKLmtwMFjBYsbJeQsGJIZIJB6l7ehdfRq93vAzjbYAT+COMj5ENRRabC?=
 =?us-ascii?Q?wrnUdTQpRs+GhOjGcyPvRxHlTjyMdMPfG4F8TqeP04E/HAAaC1QhsDKhdush?=
 =?us-ascii?Q?R4AY/AwKvTAXAazPqTg60cyi6jdVo9LzRQZaFTrPscfbfr0kc0UJVwTKSKHT?=
 =?us-ascii?Q?hukFom0PCZcRWqdmFWy4hT5zJPVcvDk5R6E23ISpoTKDh0sWN903A/67MHb9?=
 =?us-ascii?Q?PIVas/4BaFr4gGtetxTgBssy3YoVQn9/pBL3Rs391ecxdUIhZPscBGqBJUox?=
 =?us-ascii?Q?r2zTpIZMVHs33jZgRj3izte9RaM6OvHLDDHVLKpeeviJMyK44OVrviBT3Cg+?=
 =?us-ascii?Q?gELdiun21VUKlNRSCOJFlXXUtz4Y2CMVUyPxD0rZQaevLp0w+UJAZhj2AtYD?=
 =?us-ascii?Q?LXrIDOxE3whDi+aS8j/pRKvLPUp1VeRk8gZtbppfu0gYVTrHDurROE3aP6Qe?=
 =?us-ascii?Q?0YFu5uVXyMyARm13yozL3sLarKxa88P1LO50WFUWVoo3ObX4xlTiLik73Uoa?=
 =?us-ascii?Q?sChPtgX2UJECuOv9dAOj4h4kk7Wt3Ps=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f37220d-c332-4b2b-69d7-08df563927fc
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:39.5297 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8jugRNH7ZASRdcpEGPn1c+zRpip56p63mWdCOnkaK944KHLV3rt1/v7O0YENW0CX1hKHbApr7gVZ2AM248MoeUpztIDKzE2WlYGwIRDWdwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR08MB5364
X-Mailman-Approved-At: Wed, 09 Dec 2026 22:09:54 +0000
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

This makes code more generic. Also it allows check for DTR support
and emit DTR operations only if it supported by the spi controller.

This is necessary for spinand DTR support.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 drivers/spi/cadence_qspi.c | 10 ++++---
 drivers/spi/nxp_xspi.c     | 12 ++++----
 drivers/spi/spi-mem.c      | 61 +++++++++++++++++++++-----------------
 include/spi-mem.h          | 19 ++++++++++--
 include/spi.h              |  1 +
 5 files changed, 63 insertions(+), 40 deletions(-)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index bb8e7004a34..c3be4b1edb2 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -400,10 +400,7 @@ static bool cadence_spi_mem_supports_op(struct spi_slave *slave,
 	if (!(all_true || all_false))
 		return false;
 
-	if (all_true)
-		return spi_mem_dtr_supports_op(slave, op);
-	else
-		return spi_mem_default_supports_op(slave, op);
+	return spi_mem_default_supports_op(slave, op);
 }
 
 static int cadence_spi_of_to_plat(struct udevice *bus)
@@ -472,10 +469,15 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 	.supports_op = cadence_spi_mem_supports_op,
 };
 
+static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
+	.dtr = true,
+};
+
 static const struct dm_spi_ops cadence_spi_ops = {
 	.set_speed	= cadence_spi_set_speed,
 	.set_mode	= cadence_spi_set_mode,
 	.mem_ops	= &cadence_spi_mem_ops,
+	.mem_caps	= &cadence_spi_mem_caps,
 	/*
 	 * cs_info is not needed, since we require all chip selects to be
 	 * in the device tree explicitly
diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index 7ba3f00e506..9c70a4a19c1 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -326,10 +326,7 @@ static bool nxp_xspi_supports_op(struct spi_slave *slave,
 	    op->data.nbytes > x->devtype_data->txfifo)
 		return false;
 
-	if (op->cmd.dtr)
-		return spi_mem_dtr_supports_op(slave, op);
-	else
-		return spi_mem_default_supports_op(slave, op);
+	return spi_mem_default_supports_op(slave, op);
 }
 
 static int xspi_update_lut(struct nxp_xspi *x, u32 seq_index, const u32 *lut_base, u32 num_of_seq)
@@ -700,11 +697,16 @@ static const struct spi_controller_mem_ops nxp_xspi_mem_ops = {
 	.exec_op = nxp_xspi_exec_op,
 };
 
+static const struct spi_controller_mem_caps nxp_xspi_mem_caps = {
+	.dtr = true,
+};
+
 static const struct dm_spi_ops nxp_xspi_ops = {
 	.claim_bus	= nxp_xspi_claim_bus,
 	.set_speed	= nxp_xspi_set_speed,
 	.set_mode	= nxp_xspi_set_mode,
-	.mem_ops        = &nxp_xspi_mem_ops,
+	.mem_ops	= &nxp_xspi_mem_ops,
+	.mem_caps	= &nxp_xspi_mem_caps,
 };
 
 static int nxp_xspi_of_to_plat(struct udevice *bus)
diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 3fd2353af94..1c23f3d8843 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -171,38 +171,43 @@ static bool spi_mem_check_buswidth(struct spi_slave *slave,
 	return true;
 }
 
-bool spi_mem_dtr_supports_op(struct spi_slave *slave,
-			     const struct spi_mem_op *op)
-{
-	if (op->cmd.buswidth == 8 && op->cmd.nbytes % 2)
-		return false;
-
-	if (op->addr.nbytes && op->addr.buswidth == 8 && op->addr.nbytes % 2)
-		return false;
-
-	if (op->dummy.nbytes && op->dummy.buswidth == 8 && op->dummy.nbytes % 2)
-		return false;
-
-	/*
-	 * Transactions of odd length do not make sense for 8D-8D-8D mode
-	 * because a byte is transferred in just half a cycle.
-	 */
-	if (op->data.dir != SPI_MEM_NO_DATA && op->data.dir != SPI_MEM_DATA_IN &&
-	    op->data.buswidth == 8 && op->data.nbytes % 2)
-		return false;
-
-	return spi_mem_check_buswidth(slave, op);
-}
-EXPORT_SYMBOL_GPL(spi_mem_dtr_supports_op);
-
 bool spi_mem_default_supports_op(struct spi_slave *slave,
 				 const struct spi_mem_op *op)
 {
-	if (op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr)
-		return false;
+	struct udevice *bus = slave->dev->parent;
+	struct dm_spi_ops *ops = spi_get_ops(bus);
+	bool op_is_dtr =
+		op->cmd.dtr || op->addr.dtr || op->dummy.dtr || op->data.dtr;
+
+	if (op_is_dtr) {
+		if (!spi_mem_controller_is_capable(ops, dtr))
+			return false;
+
+		if (op->data.swap16 && !spi_mem_controller_is_capable(ops, swap16))
+			return false;
+
+		/* Extra 8D-8D-8D limitations */
+		if (op->cmd.dtr && op->cmd.buswidth == 8) {
+			if (op->cmd.nbytes != 2)
+				return false;
+
+			if ((op->addr.nbytes % 2) ||
+			    (op->dummy.nbytes % 2) ||
+			    (op->data.nbytes % 2)) {
+				dev_err(bus,
+					"Even byte numbers not allowed in octal DTR operations\n");
+				return false;
+			}
+		}
+	} else {
+		if (op->cmd.nbytes != 1)
+			return false;
+	}
 
-	if (op->cmd.nbytes != 1)
-		return false;
+	if (op->data.ecc) {
+		if (!spi_mem_controller_is_capable(ops, ecc))
+			return false;
+	}
 
 	return spi_mem_check_buswidth(slave, op);
 }
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 36281a62f77..8c20feebfca 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -331,6 +331,22 @@ struct spi_controller_mem_ops {
 				u64 offs, size_t len, const void *buf);
 };
 
+/**
+ * struct spi_controller_mem_caps - SPI memory controller capabilities
+ * @dtr: Supports DTR operations
+ * @ecc: Supports operations with error correction
+ * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
+ *          Octal DTR
+ */
+struct spi_controller_mem_caps {
+	bool dtr;
+	bool ecc;
+	bool swap16;
+};
+
+#define spi_mem_controller_is_capable(spi_ops, cap)	\
+	((spi_ops)->mem_caps && (spi_ops)->mem_caps->cap)
+
 #ifndef __UBOOT__
 /**
  * struct spi_mem_driver - SPI memory driver
@@ -395,9 +411,6 @@ int spi_mem_adjust_op_size(struct spi_slave *slave, struct spi_mem_op *op);
 u64 spi_mem_calc_op_duration(struct spi_mem_op *op);
 
 bool spi_mem_supports_op(struct spi_slave *slave, const struct spi_mem_op *op);
-bool spi_mem_dtr_supports_op(struct spi_slave *slave,
-			     const struct spi_mem_op *op);
-
 bool spi_mem_default_supports_op(struct spi_slave *slave,
 				 const struct spi_mem_op *op);
 
diff --git a/include/spi.h b/include/spi.h
index f477763bdc6..6697d09e9e3 100644
--- a/include/spi.h
+++ b/include/spi.h
@@ -494,6 +494,7 @@ struct dm_spi_ops {
 	 * has native support for memory like operations.
 	 */
 	const struct spi_controller_mem_ops *mem_ops;
+	const struct spi_controller_mem_caps *mem_caps;
 
 	/**
 	 * Set transfer speed.
-- 
2.53.0

