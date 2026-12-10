Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE97606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JGLge755;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=tHTGjmiR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F0B281FC7;
	Thu, 10 Dec 2026 22:23:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YiTnxaR5QZVT; Thu, 10 Dec 2026 22:23:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0B6481FBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941392;
	b=ZbmisQ7bgyjPFVaS2F5ue1jEkvfWzbRK13vLT+Wdexbf/Ear0pcMntxdcr2w1WuYLAxO
	 gnAPpXFOnYe53HKmwO9PQ4By/2ehfnDm35UncGRtfyaB0wkbMFzXVcu3wtENlWN83yBDL
	 aFNIdywWZt3j/g2zE3Z2ahGeUOY73fLSaH/0wxzLPENz/FA4kZf4U4/9nnUdxqd6WVu/8
	 mWMXJOHn8KWzbLd1SHrTisqjpqlFdjeUMW6LBTtoRMChzYaE4e8b2UptG20TFmu2xuBfT
	 BWawAXJCAu0Cia9QQhHz740jU7tCjWyPaVWVbhVe52gJ29e7isBT5xztt10QeMsSn4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941392;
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
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	b=THqHp5x0lSSX/uKDzaLpd391zGJd3yd3Bta/rQelPSKG5n8lE9IK4gPTRPmmghzVXfO6
	 jJw38oWqcu1wTsm5fzsa+TrT/SkjSwoaWuO7hDtaSq1H4gvjqVtVo5D+9CFNdhI+3H2hn
	 IphiC0xfO0uDMHgMF4DXzvnDon3Q5vND5FpUxDKUD9aVMbfdu4820bx9KLJDY4Y7SeN6M
	 sHz2P/dCcInU7d/NCxvhw6dcMqoXn555oqMG05r2L58kpQs0W0L1jTi2Jq73YINi77r7A
	 dYgR2qUE0MaWLQ07j1+eGO/k0A+1C8sh3m5bjIb6+ZbWwFs+2w1H3koImzxLna02PTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941392;
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JGLge755vlb5WzM/2EHnNyvLzrIyoXywoLauAAu4LiifpqBEUFsK9e9r0YrAWTXKR
	 1i2EXHot54GTwkaZNJoy9BKp8GH+mp73QCcxcmwvUbNtawtyO317POa3qnY8spfog9
	 cUj3ktMg4HWg526fZOVBC+xscNO05K1P8XcJUWRC8bf6GP6c8wEEm2buqbwSzlrYNT
	 lFHP1agfBcCmhbEVpdF0cnyFSornl214HvSHC8eTa2+xOPtZ7STboDwp3ziNoJ/cek
	 TELkZM4mG6q5FtUwaVKoe4Eco8IePu2daOHANaMeCWQmdHnglp6jJAP9rjbADQtMaO
	 XVNWsKV+7s2dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0B6481FBE;
	Thu, 10 Dec 2026 22:23:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F5B136A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 253DC60AE4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rysNyibXlSHO for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 230B860AFC
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=tHTGjmiR
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 230B860AFC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
 b=tHTGjmiRh4CcfvxOTYp59Nbz0GEoghE9A/3ZmC6N/26SbUb4VPl2ttSJWXFztNz/0H4AXu5kBFW5rSM2jRogIEccnjPQjQ6dDJxNzC68ZTIIEdx5OpGufYsKcoOB7zriYhh67Bwg6NYNUN8oLSvlJGvmyAUug3eM3pASPZrrVKcEwLTa6f1xcaRCDZzT4vnQDnF4EqVJq77epfzWmNFF0VCs07xR74pC6rs5epn4/DGTNA/J57Y6LTh0Ji29LQMqlO8/L0lBaYrc/oM5rohE+zPo0dZhLA9eGmrjKVprTYhNJ9y66SIuCPf3IuX+Ub3Mg/agR6SimaqzrJSb+iPq4g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VE1PR08MB5806.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:09 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:09 +0000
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
Subject: [PATCH v5 3/8] spi: spi-mem: Create a secondary read operation
Date: Thu, 10 Dec 2026 23:39:46 +0300
Message-ID: <20261210203951.1476332-4-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VE1PR08MB5806:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18a50499-d3fc-4c8c-a99c-0a806a50d5c8
request-id: 41c2b721-75f3-481b-633f-08df56fdc808
X-MS-Office365-Filtering-Correlation-Id: 41c2b721-75f3-481b-633f-08df56fdc808
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|52116014|376014|18002099003|22082099003|921020|38350700014|10067099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|5023799004|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lXxBPAelI1nhR+RYr5TGpgXU18CVhhoGc+AYVScL8l4olAbiCIG3hqtBS961C7ifqI3dOQRS8+42q/BfM3SLYavMqojsney3xtxBnia7i5smQ9GSOfLndAiXOfL+FoyJRvKb+/LMjY5trMeffZE8y8bzg1g8USZ2/m+qDL5rdRR6FFINAZEDRCtBA/au66cWdxKF9RiKnH3eS/7iNaw313s2aTTeqb7zzJb1nzbnrySn27HYpO68IO4F4LPTTyQM0kaHi9ZGz/zTXfnX/X+vyw1W5Bx4okTzcFHNdVFATfUN8rP4kuqZjAXwl9RjbWHaV+BUZ9ae/sZI/tXm4pRDVaD0MeUCv/KhAwS+oSm2q4wP0ad/CNPELlokMisHcvBMUTmidiG9kXNZuaWF4nsy6mMs13EMJM0F4gpCfZSV+ThqwPplQpOCDBBlQbdqJxb8Q7A1ehFaE+jrgaRN86LRuustX6+FhalpCfoUdkbyMPUWXx3hR+chpKAP9JsLjYE4p2zplDXcM2x+7VjimgDGhJSCrK5eMZTJG15qFG2ZYT0FaUnL2ZWZDvJmXSFF1dlJVFhamSB3z2NrXBw8pOyTLVp+pbMlTH5kMk9S7zCJERPkesvGzAcCBttZYDfRdPA6tRfqxhCbTIRDW/vFEbqWwXQXH2/r7ZUxZkZnF/oeRPUILy+964t2In8N6hOhMWLbQ4IrjbDy6ln9v4YQ4m7QOR20HAXTAcKVo2UaSEx1gPubWSQWVCrRLALvt/XXwyax
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(52116014)(376014)(18002099003)(22082099003)(921020)(38350700014)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(5023799004)(56012099006)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lsb8Ri5oRqj34DO885MOKRIZD1uGkM7LVOzMpuHdZa2dd8TLqits4XL/F2vb?=
 =?us-ascii?Q?iZFvTkC6BmCkKRFNzSLJjtYZdb4NsEG5GnsNoyXWeyETgfjPWpEZXk/NXhtw?=
 =?us-ascii?Q?hZVql8yH2cKY6pt5ramT4ZnV/mxa8iwwg2pU2WFFCfu9kwaZQ3Vsq9PAjVXU?=
 =?us-ascii?Q?ius6bhZzxHcXEutJH89xO7U30LRrscRZhtpke5NEFwwApFNJAnzSAFNAKV8e?=
 =?us-ascii?Q?pX6LAXql0S/f0Z7iLz7mzz5SzAmuiRlp20VDvxaFwIfURHP20QNCtzJ7yvWo?=
 =?us-ascii?Q?iMxF1HoDfChmG/IE0Tu+wXQLkXYxaDIVOuPnL8SukPdEipJH+oa2BR1CM+Rx?=
 =?us-ascii?Q?PCrXs4KgNXMIHgMwUCHoyphTx4Dq3PkhRvAO8FA4DicYjLYmFOSo1f0iOJFC?=
 =?us-ascii?Q?jQrnxo0WzrbtD9Xia6m+lXQRTAQEcPgn2pc81Fppprza/Kps7DT6fT2VZdfw?=
 =?us-ascii?Q?90fV0sWh5bMOszavL2YZh0nFzmH3fW2wKocrc5BP+Ofnw8FsZtrA7fBCjTT4?=
 =?us-ascii?Q?zJSpbZivrhNib8iVqhNSIDbeJubzPHq/t9V/kKJaNWYnT41Ah59vhAxbSltK?=
 =?us-ascii?Q?nuFgz1DXeWsqdA6A5V9AbfRAs9Q+DKPwqZZLCx5GCiXFcHlT2AvaOvW7ys5b?=
 =?us-ascii?Q?d2VB3eM+CvbRSN8RcudRdl3eMVghuvAehJpjK/wTnIas6ygV+8rZtlqbB0E2?=
 =?us-ascii?Q?vC2chEclQlD0XJedRkuUctK4QhQ7UWmL4KEoRCjEBK/8yLf1VZSCg1r1LpGf?=
 =?us-ascii?Q?TgGE69aPhyl56pGoLoLoYGRRg2fHvGcwBPoMGTt0J08dBfV6ZeVwWzupudUh?=
 =?us-ascii?Q?BtFnyqyK8ytzuaf34zqH5aACYOcUtODIRubk5342fkGm3F5Ei194JDrvFJKY?=
 =?us-ascii?Q?Gh2gmCppnfUm+LZf1vqQouSRLUyBmxQWgbrhXZz7A4skV48uPIt6MvWvqdqO?=
 =?us-ascii?Q?ovvtczqNMvTBv6sdqNG685LmFJvQQ+kXA7JV6hn219w/roCPvnT3mZVkxXtA?=
 =?us-ascii?Q?v0m0GaAn3M3ymxZs5R65uD4786DZhDix/8B+RhAnIeRAmHZdyN7qJms4J1zM?=
 =?us-ascii?Q?DOgFlUq2R3k4YD5sxGEL7eoi+XQYXklyjA7uI8O3oQNmBXdfO7heUmJ+6mak?=
 =?us-ascii?Q?jyF8nDDlXJijC04UF/FGpH4oMnbyZPhueodPUlaBmnLDkIFtIBqlOwuZzn8o?=
 =?us-ascii?Q?SaGc+J0qVCSlwWWLXsFAcirA3xS5xQdInsdSDMYQjS9qVXOo+6QGg+VOrsUj?=
 =?us-ascii?Q?jloi+3sLD8vdqJez3WWpPEHKUJZLi66vlYH2wselXAlicRWE7UlgtDXfo8WL?=
 =?us-ascii?Q?XmUuQ6o8Ay/c3ktFcOJIRgIbXGLdthPa+PKh7w0o2uNpSc3TnIob88mM82Xh?=
 =?us-ascii?Q?wtUnZ7A6Nex/xxBGh1fVUABKHV7auVcOJkZFu9K5S3J2WZrdgmUJ3kY3lTxr?=
 =?us-ascii?Q?mz1163TXo4mP2uUpCwvWZpcIvlOh0cbXs3ZkHlDCmp/YpJxy3I3A+fpqc3zu?=
 =?us-ascii?Q?qGeugre10G86zkxvI0RMD/mpJuL0CgtlFGhvxIeOUP+yXTMv3A9YgY3pr3Ct?=
 =?us-ascii?Q?WTBAkaLhF6EcP6Cu7TH+0NCE/4jrTE9TzEKRlCw4hx9IDBH1BmVVwkt+Dotc?=
 =?us-ascii?Q?AMSaeoZPY8EVsKL6LVn1kyPLNN4qyqTKa7BDAuNCd2/oYa2fPH4T2PYI0mNf?=
 =?us-ascii?Q?8JGwSUJm2OonmfgdO72cAh8E/mBQIwCbf1ovHrfpeBy1Rr7tfaQtyZRVxdIG?=
 =?us-ascii?Q?Kgq0ewFHuPc8bDaN/8IKuWSS+dhffZk=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 41c2b721-75f3-481b-633f-08df56fdc808
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:09.4931 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sUz7UcvJ6HHFi/u0KR5gfu0lHtAkVW+JRApjRp0vTzssa/0GtaeA2AW2cdkykFIFTsmG2uSmNjz/Ay+tmOI5Xp8V0aDnNxoDW/7K7l6W2Bg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5806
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

In some situations, direct mappings may need to use different
operation templates.

For instance, when enabling continuous reads, Winbond SPI NANDs no
longer expect address cycles because they would be ignoring them
otherwise. Hence, right after the command opcode, they start counting
dummy cycles, followed by the data cycles as usual.

This breaks the assumptions of "reads from cache" always being done
identically once the best variant has been picked up, across the
lifetime of the system.

In order to support this feature, we must give direct mapping more than
a single operation template to use, in order to switch to using
secondary operations upon request by the upper layer.

Create the concept of optional secondary operation template, which may
or may not be fulfilled by the SPI NAND and SPI NOR cores. If the
underlying SPI controller does not leverage any kind of direct mapping
acceleration, the feature has no impact and can be freely
used. Otherwise, the controller driver needs to opt-in for using this
feature, if supported.

The condition checked to know whether a secondary operation has been
provided or not is to look for a non zero opcode to limit the creation
of extra variables. In practice, the opcode 0x00 exist, but is not
related to any cache related operation.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 6f96f2fa152518d93ffeedbea781db50aef7f7dc]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 17 +++++++++++++++++
 include/spi-mem.h     |  5 +++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 667674c5f01..527d5e67aa7 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -640,6 +640,23 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
+	/* Apply similar constraints to the secondary template */
+	if (info->secondary_op_tmpl.cmd.opcode) {
+		if (!info->secondary_op_tmpl.addr.nbytes ||
+		    info->secondary_op_tmpl.addr.nbytes > 8)
+			return ERR_PTR(-EINVAL);
+
+		if (info->secondary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
+			return ERR_PTR(-EINVAL);
+
+		if (!spi_mem_supports_op(slave, &info->secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+
+		if (ops->mem_ops && ops->mem_ops->dirmap_create &&
+		    !spi_mem_controller_is_capable(ops, secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+	}
+
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 81166492da2..08d854b1e52 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -201,6 +201,8 @@ struct spi_mem_op {
  * struct spi_mem_dirmap_info - Direct mapping information
  * @op_tmpl: operation template that should be used by the direct mapping when
  *	     the memory device is accessed
+ * @secondary_op_tmpl: secondary template, may be used as an alternative to the
+ *                     primary template (decided by the upper layer)
  * @offset: absolute offset this direct mapping is pointing to
  * @length: length in byte of this direct mapping
  *
@@ -213,6 +215,7 @@ struct spi_mem_op {
 struct spi_mem_dirmap_info {
 	struct spi_mem_op *op_tmpl;
 	struct spi_mem_op primary_op_tmpl;
+	struct spi_mem_op secondary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
@@ -338,11 +341,13 @@ struct spi_controller_mem_ops {
  * @ecc: Supports operations with error correction
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
+ * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
+	bool secondary_op_tmpl;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

