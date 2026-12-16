Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA54606A324
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D4CZ0JBy;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=PUdckZpY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 471F740F96;
	Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8BaNFgKnqlie; Thu, 17 Dec 2026 00:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E4C740C12
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466744;
	b=kq+jjTf54iBoxnkONofvTBNgYjYM/ZjryKpsIZ8DgNHVcNb9d7QgtmunTEWYHBaDzC+/
	 3EE6Vb97ozb2u632dXpHdcJNMFtNdWBqjFdK+hDkxXMCvtFDZEQyTn0292IFjDBPH2kjJ
	 Ox2PDPLfXGbzpkfoVdBNmZUzvi92/HMswvK1UFTITl8mzs3PkdjafDupkyg6IhVC1wtwY
	 benubLoEMY8/WY2IblvaCbdJymIWfh0tBQsEkqDHiuo49VRF6mDnJu6opOuF6RMpQJJvk
	 auZMZ8dfMFHm7cICmVVJkcuCx5veiJDEsCQ8TCJryx1Qzr5WeLTv1rPgdKb1NhSC9HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466744;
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
	bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
	b=P1/p/LvCuPNMgG9EW9AVpYCHn0O7lBhN9v5sbparZ3JhAKRc2eUdTN5CqgjPvGAyNwjc
	 wfl/tf9wE2Ie6BaG7RF3rO22WGwgSMFbKxiUpLggUOLqfmTtdOc4V4F8Ox3MsC95spa6r
	 XMqC5/Kavang0UpdfRjmItHT/O7Rc+z45uuhUqGWHXdRIPM60SsCDDoRakAPl9jhLGo2d
	 8gbxJrDoJROG5Gw3ywtJ6apsluVOLJg97F9YinH297BRQrSGGrrt2exRSmGO5qu9fR8tm
	 B4+La8/QZXJt3ulrff9CYtl5jiUahIOIFL5ZPNF08TbFHbLdclFlsFHNGYpWoVqsbQA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797466744;
	bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D4CZ0JByRe2MzbgCTvXwSNBcmN3WONC6qW4+Y24lB+9YrT7RrJxh0mO+wvNfbq8os
	 YgPpM1QFw9WCCWGla8bylJxwycPJeEIWjIJGerCwDZ6cFMb6xtQWMJZzkrxJfMRK1t
	 FVdQZJ0DRbSJ5Bqxl1Ix9IK8XHfww8NhpjK595eD2pZdFvp3Da05nXTb0UVgFMZH/m
	 rWZU4aYqgQjl37ZrhktbnPkiK4ounsy+nEUm2DESBxi+2ajwfMrQm1zR00sRlPMrH9
	 isDxt+DNZhd4jwVt93K4KPLzKKkmHZGGrZhvDjXQN12a8NjYFbIEGo3x+SPPhnnXSv
	 ziaZXnuifKxRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E4C740C12;
	Thu, 17 Dec 2026 00:19:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8012725C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 661E4810CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b6UyYOK7rfcZ for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:48:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD3E3810C8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=PUdckZpY
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CD3E3810C8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tVMupGMRoWnwTmrxbfJCj7dl5vE0nLOfLpW1bQpE0S8=;
 b=PUdckZpYXjd0QHgPqG0UbAMg7Y6pg6pkY3bKjHET2paKlz8Jh0taLt6xjT755aznsDN2E+MduJdcjb/Uq6FXSkFEbwPct/Biihpm6S7twHVw7qtFZDz9fTlxWhFJZsiUEg9FYotzR3twCEPJMg32DBaNORuADspy/EzzoitCjEedTaLPu3sz3r7j1tXxx/y25CMh/XqnNqXo95jx7cu1nWkeW6/gIRnIwhHAqxwqbFD//uzBipz5HC585QGx2j4s2G1mml2PVAjZ2wBFG0NyPE5NfIsrHz9O5lwo8AAkC0fq+ddKomW+Fzk4GYWM4IxJBF5JGcfcwAB7uiNzYwuQiw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by CPH1PF4CAE42788.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 23:48:20 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 23:48:20 +0000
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
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v6 1/9] spi: spi-mem: add spi-mem caps support
Date: Thu, 17 Dec 2026 02:47:34 +0300
Message-ID: <20261216234742.3987624-2-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261216234742.3987624-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PN3PR01CA0127.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:bf::17) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|CPH1PF4CAE42788:EE_
X-MS-PublicTrafficType: Email
client-request-id: 719a9e78-b1f9-415d-a655-f8d9b7e582f0
request-id: 730bd42f-396f-4e3c-eefd-08df5bcf107a
X-MS-Office365-Filtering-Correlation-Id: 730bd42f-396f-4e3c-eefd-08df5bcf107a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|52116014|376014|22082099003|18002099003|921020|38350700014|10067099003|261026140227099003|261028144727099003|261021123027099003|261022105027099003|261022075727099003|261026121527099003|261102130727099003|261021121427099003|261102123227099003|261009221727099003|261009223027099003|261009223327099003|261009221227099003|6133799003|5023799004|11063799006|56012099006|261009220027099003;
X-Microsoft-Antispam-Message-Info: l8KGO6PhvbWs+anqz5n5HWYYi3SkBRnNnxYZEmDAe3inL3L+0Butpe2gZrsPzxL2bzL2wvX/gTOkc+zOXtGkzflaAGJPX7//ZVTpdtAaOGLaYOy9tekv6i7LMXdw/WiaQc8qGw47n7jUbMoib9Ye0RfWJb/eUgtpxfWeAEPT6H6Vq2pLatUhObzxp6MXl5vvU3jIfjUp2sBy/RIl4PHRbliktqOAhOfSM/aNGv29TwnYJ/hGlVFfHrGP1LhMxcxWvSk8PWBEqYmVXIsBHLtdoHj3DIm34NcPl+fcpq8Hmk/nYkhCUoeFEJdW44QXLatZFknQfF5syV9DeS0RPMy8mm2O1RmI/iOU8yRi8tTOxzIdoY7wegAyx1GDewgkaTFqUJVO9IOym/HV0ZjJyE7FfLwmB9NF3thownPJa0wMJTWCyfuLQ6WpSyoQaOLFY4bwMgXy2jgIuTd1dNMSyiT56bwEcPJTWRepF3bGIyo1S1uIJHCJ5I3BfXnwdDujT5pvmDbRth0oq5iQqGMqk2F5bKKknk2Y1974mHHmBDPVa4s5Dg9Dy8GvgY44ChjlCcdJf06S5qBYUMrdAIsvBw0O9ncpXTXLPGpGyI0Foe1HBGcDy3zy1zgm0XJmXQYp1tE4YifLkNM5a0BFGdVmNSf/vBOulUmxtRTzvJJGyuyDW1GzSYhMU8EM18HPhijewOm8G0pIpEVxCIYDH0o53qEucQ0jFxYqfkkmmsqx16IakCkRk30iFnmxqDkF7AFwUSh3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(52116014)(376014)(22082099003)(18002099003)(921020)(38350700014)(10067099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102130727099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009221227099003)(6133799003)(5023799004)(11063799006)(56012099006)(261009220027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NRoZgRWfMArJaNBQXyfnRAzlRJwQoEBiCCid5Kncf+PJbBpZLAq9HO6m0ypO?=
 =?us-ascii?Q?r24PPmcqGY8mwoyTAZOCbjz+XkMtGuBQ9rPIBCImMHwyI0DYBHpGEinbMsJD?=
 =?us-ascii?Q?Y12OAR11iOavD0AguvbW9FsGxxzea5fIFZ5lc5Sd3F/lJrl5Y47IAzyGSOuc?=
 =?us-ascii?Q?uerz3eyPaMqFafy0nsW4zCutT4QIZCwkXbb3yLydzNAwPgYi2U+mMsYqKHFe?=
 =?us-ascii?Q?DalI8zAJ0RrMYlvXSbt0u86jyx2Xv4pGJB3aqvrqDJQZEAyVo+sAPL7nugtP?=
 =?us-ascii?Q?0UONGgOMTkapnteBTki2aRF0S+foSRD1ltO1h3NcLbF0nmUJdiL5W2zRkchf?=
 =?us-ascii?Q?lgESX+YHMsnvH37pZXUidPW1TSZP1zzCXoQWVtPsTUs6kReZ2qNlmkDYsooV?=
 =?us-ascii?Q?DBmBqsZQ0/hTh2ZCtfON8/qacXwvVu4MO6I3sZ5wK/g+1nohYCE692P6t9nd?=
 =?us-ascii?Q?/xHu7973r9UmUxUnHn5mXw/gi3O2dqRShQ5Ly8b4ZBoMI9HWcdDnuawlXL5n?=
 =?us-ascii?Q?NqGTTzxPhp5do4Kf8gZBlNTJ3RtBq9c7TuXyqppF7KiaDFXcbjzAKXjw2QLz?=
 =?us-ascii?Q?dyqPQMmPh29q32vqYHCECZNDiclKqt2UBK7QEAXEZHqBDAOVHJwgPnHKPd8+?=
 =?us-ascii?Q?wHCUz3UzlqHmtvOud3AW/KuqRN3aOf9lxkeTR8OAbgaOAjrtraVXcuHVrPds?=
 =?us-ascii?Q?JfWwyLhNoLmbpMHhuq85F+NLYruvNYDNrOgiFQy4raEWW/QqLtlF1X01XKzd?=
 =?us-ascii?Q?bymOdPXI/qBDCZl43bAn1u4XmBp7E2WmNHduAO/WacQq8hcvOwzQ6g6jh3rW?=
 =?us-ascii?Q?K+vtucZtffqXwvC9PSTQvao5ntEa3gDqRBlesPpbpjm1+ARZL/EiLB+xRcOb?=
 =?us-ascii?Q?L2PIV+pqYIejF03NyjMWQDbieZ/ZKFA2BolKv+GG0K8Is829Ptzn5Wuz2U3p?=
 =?us-ascii?Q?VysUdtKUIWgkir29gr0tHTWcOixN5wAS0RjCA+591RqafsAPx2WgLDHUGxvG?=
 =?us-ascii?Q?o11BXu5aUlkOCi7AFUbgNy4sRcRmdtUpjI2CQt8G/tz5YA944y1G90mL1sYC?=
 =?us-ascii?Q?fsg9j1uUMbCuIXlskZs9mld89EQp3yB2abhZntCPh/agJCynroalHTkb4gZx?=
 =?us-ascii?Q?/BV0QcKeZjx0rM27FTLlHWnlrM1SI13yTwQF9glTkxU7P1szyMjehjVN98Ec?=
 =?us-ascii?Q?HYOeFYJwFGBViFQ9GvR+s5CA4Uk4P4lGpnuJyo6Vzk9wR2tQ6vXnlcKSGbWl?=
 =?us-ascii?Q?c4s/oLy7Uoic3eWz2NjVtDRoUypLW49td7+6flo5XBGErgx+j6tpPv79MnJl?=
 =?us-ascii?Q?nGp68MzNkScJDZD9oDEoMuXYQ/aQQ2TLacK3EP983m6JdA25v6Vn0KXhrfiI?=
 =?us-ascii?Q?+KltTuduuc3uZyHyoFQaHfAV40Ytd+xrLxOAHsYA06gZyhDuI1XFs/Rr97BO?=
 =?us-ascii?Q?Yvd8YVdVq66Donoc9MQD5hay06R8nPO3T6xgFRhOKKq3x25SwxgdLyJp3/RK?=
 =?us-ascii?Q?OtgVKoPnzUuY6fkexuxtfHXidqMH75B9XvI8R8G5TkZH/W1jfD2jNkbthYMj?=
 =?us-ascii?Q?Q68pzhD1segK/QlleP4fDC7vMEhwWD+gsXG3YH6otllwMInM5E4wr53+FmY3?=
 =?us-ascii?Q?kAFn3DdxoayFtYb9sa0xRm7Wu2wdlLMY1d427I6qam0Phsg/OBL8r9xqERyg?=
 =?us-ascii?Q?7zHJ7NfpkL6V9fP5Kv7+ZPdbAjyfpi3nMz6ue+1kcMBHLjgulB1aYHmc79eg?=
 =?us-ascii?Q?uWUxglkN/E/YflHvhsSqWWNLR0rFQ48=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 730bd42f-396f-4e3c-eefd-08df5bcf107a
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 23:48:20.6159 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mILPLiUNfal+30yUU/VTRvemzJuYTuhKRuHuaTbIsplALVepsYyyfE7K++uWEhvY+uciTzjGoWlkrdkxkrMcARj1Wfczy42rME7fguBAdrI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PF4CAE42788
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:19:00 +0000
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

The patch preserves original u-boot behavior introduced in commit
db58dc5438e ("spi: spi-mem: perform odd len check only while writing
data"). Thus u-boot's behavior of spi_mem_default_supports_op()
slightly differ from the corresponding linux function.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 drivers/spi/cadence_qspi.c | 10 +++---
 drivers/spi/nxp_xspi.c     | 12 +++++---
 drivers/spi/spi-mem.c      | 62 +++++++++++++++++++++-----------------
 include/spi-mem.h          | 19 ++++++++++--
 include/spi.h              |  1 +
 5 files changed, 64 insertions(+), 40 deletions(-)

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
index 3fd2353af94..b911134bfa9 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -171,38 +171,44 @@ static bool spi_mem_check_buswidth(struct spi_slave *slave,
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
+			    (op->data.dir != SPI_MEM_DATA_IN &&
+			     op->data.nbytes % 2)) {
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

