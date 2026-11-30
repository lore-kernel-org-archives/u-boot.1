Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B356606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 02:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GfnKROU+;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K6nC7Dwn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8AEC960673;
	Mon, 30 Nov 2026 02:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id noedVh8_ls_9; Mon, 30 Nov 2026 02:44:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B729260604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796006682;
	b=LOkvOBN0huZDHzWOXjU1JnhWBdstWI4g/6ZWwkw23Uhxe5vAaYmw0fW1AqTuORbX7Vgm
	 r/uPkSxQoW0xhjrF93WLf/JuC1guFAGgIYh5kKZhoyCHvvQ2K0NV8BkK9rWhp8RX5i128
	 rc8CrLmXKs3wFHmwf0MMKtVrScnaF7x3bKDVKBydLA/NB4Tf6votrjbmWDv185PM/cxlX
	 ptKWSYY392bD1mw6IWoEw8lRQXuZPP5ensWof0RWE0Xb4w5qVgMZZtIr1I02uiwxnPjro
	 sPrV5Rq2npBRIUKl477OQQMROvPiycDBx+5AUU/yQK5qOwbY7UsMpbzoK+8kNT/Se2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796006682;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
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
	bh=EZGjRDIj4SFet/G9SB18eF9mqcntcyHu1vW6aPBo+Nw=;
	b=hSloKD9vBFU89dFb6X0oJSmgEBeMp0Zvnl4F3s2hSlMqOf28KQr4oNVn7lhdzeimBqqc
	 NOcU3gAkykSvXvWG0pV98iy9XLanzHdttVmEIobgpDbJIpUU5hxHjqrOFPsbA70Ik+gbO
	 KUXeZjMGdtU+09S9xgz/wWF0wQ2GKn2lOyuB6p7Sm0exVuH16rXau5eJsmslQ7mjlNG1M
	 f56LwOtMFHcBIc/riqbFO9LyUUMtNhUcOZO6xZS1skDGQ6YMKujUFM6awURXxmRZn6J3A
	 zxp3piNEpYq/r0J9Y9qCYHeFZtQl2sPu3mzpqvy2HYNOE5dqgr/cd8F3VWWGIg7eqCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=K6nC7Dwn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796006682;
	bh=EZGjRDIj4SFet/G9SB18eF9mqcntcyHu1vW6aPBo+Nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GfnKROU+6T7xYTwaWw7d86aj8H3a4/+wSRfaljoXI+DODLQ+B6MWU3BL3+sTECtF0
	 l+qtJtVXFYvYNgfG/ycVaXVzLla4weAJr/B9kZ/fvTfNAKoFZJARgw0ir+blYTb/yr
	 tiETvz75svWn22Lg6C5aHpYmMRGzMPoMYZEalGRZToOY3VHm+r/cvrEUzc7gIlk0CV
	 YbHLBMBObiHEnPDKcXeVRq7tqhqMd3tJucIkttirdEazddFne9O1ogDhJZowzxSedi
	 gvjaf3vaO8iQNaIn5glSaYpR4wiY4qHT7xJHS3iXovnKv7/bg/0lYgYXclx1dui73t
	 wsT1E1L1ytuqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B729260604;
	Mon, 30 Nov 2026 02:44:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 823439C7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 68217605F9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QOH5HeS5HzMk for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 02:44:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0EEE6605FA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=K6nC7Dwn
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0EEE6605FA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EZGjRDIj4SFet/G9SB18eF9mqcntcyHu1vW6aPBo+Nw=;
 b=K6nC7DwnJeBXs+sFWXMrSYtAF1B7+OBFWVafKICycz2LMzcUgjPhKpwEF1lunf5PA2mv/qyEdDlc42g2qzLuoKQ7j28fpeSxX0a9GqI24SDpPm2jCWbEbdwJVyV5nN3XLRh13ZZlFixhXHZRt8TdnNB0Xoj8Z0I/FJfL6FpWhAEvWLQETRDEO4enGa5szd4qnKencDhn31Lcb3DyUSrVkt8AxT7dVgO+WHhlmKugXs2jyG34MCXGxgsdgqNVIs3wt68TrwHzxYdyv6Y+/qon876oL1ovtcM81ctk0PMt1LnBnKrS7fM1Tlm/jBTzjR0N3Tl9jFCX3liEjv+hwqIFPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GV4PR04MB11732.eurprd04.prod.outlook.com (2603:10a6:150:2d7::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:44:34 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:44:34 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com,
 francesco.dolcini@toradex.com, emanuele.ghidoli@toradex.com
Subject: [PATCH 2/2] imx9: scmi: Extend early DDR mapping to cover U-Boot
Date: Mon, 30 Nov 2026 10:49:35 +0800
Message-Id: <20261130024935.1548157-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130024935.1548157-1-ye.li@oss.nxp.com>
References: <20261130024935.1548157-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0020.apcprd04.prod.outlook.com
 (2603:1096:4:28a::18) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GV4PR04MB11732:EE_
X-MS-Office365-Filtering-Correlation-Id: 21a819d4-82db-443d-f907-08df4e8bde50
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|376014|23010399003|366016|6133799003|22082099003|18002099003|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: pyd3G05ZvOE8nEdVFJlqDQ26d0OmKGJ4kT0culrkt0DF77fI0sWutfvOtjJWoJYD14QjZGDmAqLMmrJ+Am93zh7+z8uK3B2lku5HhpK0WqzsqMSZ+ie1rsV2N8KaMKJJ7TO+psvCXIZ0DskaMtuOt4lFlVOWEwyi7o4zCwdYGvbcpwpBvA+vPZ4CL6tpspU4x3pLQQFw9PXVQXi2o+dBMXlSe9EuR+OvST0hCooST24lOGqcbCaOG6CHcpPU8f7rBHritGhxEJI2K3kE1BGAfYxMvaAyq8evYrjEuoOZQmzs42WWKbBw2QZo8A9rC4sSHY516zQ/5H83z7cLuuzgtqRdXNld3J2Tg/lhh58gdpXtOD3a7ffpHwJ1NxxntiHGRtIEx1w+p0BivPsyairaiMPSXFIz9gcuKDw+uDzQX35Apdat8k8abbIPrgiywQM8NXg/pbl3spy+h+GdBxIiICK9mT6FEIp+QEGdXMV0l9Wb+7z4xRwiqeHaT7dfa9g4eD60FrkfxA38CunKfCq3kpIJCWzU6cpxsMFBex2EkzTWkl2Q2/XWb9Lid036/9jlEq2+L6uBo8aaKtUgPbNfs+YnIRJEOtbljZN14zH+GftWVsoijtmEunJpF195rSu2Tsws2Iie+eDAYxlkIWHfr3aGeS9HIsoq1lKCeJyOmDQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(6133799003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q42GQ2GH8qtF+p63UMDKJ6HNjWoDfASwcBPA3gU08wlirEDa04od8UKPjToJ?=
 =?us-ascii?Q?cFQdeoDtqlAO69YRleA3UwssuggaLKKt0co23iMVG2z1RXsjEBzqiqLRQ9JE?=
 =?us-ascii?Q?tDjE0qogurbqk3rlrdrrtpJI6RqOJnFKbITcmJdIMyBm4pO5sDRrqfCZEbst?=
 =?us-ascii?Q?I7W12erYPgK7ruLW8MVyCoLmu0Lzwt+msBdA8wr9+nYaZI3Gs7gT9QECZN0D?=
 =?us-ascii?Q?9y1AEaV0wybf0vGrV9zs8W8MlotssnMkAosPLlLJ4g6K56MD1WOGgll6x8Vz?=
 =?us-ascii?Q?tHZ48SoHbpR967njc6m9+jg3EiRYJfb5JvqR1CkamoiFHLfz0a4RlQ0c2+Xm?=
 =?us-ascii?Q?5TXGhF1odRF5saDBR+9XKymzrQDw/r1OfOXuqjj+kf1gLhSjDfMPbSkSIMgA?=
 =?us-ascii?Q?t3fy0UkwQ21WFaZ3eyfURLzjSV8j5CvGo2A+HcUwIInOZs9ZMnxpeE4kW3cm?=
 =?us-ascii?Q?JLVfauss1jUAh2nBEajTz0u1/VoCSc8NQKUmt4VbB33aKns+J1Z8X0LrBZn7?=
 =?us-ascii?Q?mdbY4qVxLJagpAfdTo0ghvi8Z7L43pC9nos+5vpvmkwsZJJ/qiY7R/FwEMHE?=
 =?us-ascii?Q?ldyeTV+I+b85MZMZyNH7R71BrOK80dztA3mLenzo2M+5r9ENWskFdpn44qHO?=
 =?us-ascii?Q?nJAZ3ESOBRVfWMM0DuDKiFCJc4d0gz6bjf+KzrdXOJNgI8mKt2BLrbDtIDlU?=
 =?us-ascii?Q?SQbTM4BNiqJu5HAbZ62ehuAntIdqlNiDVEApW/dBnOxU4RmmCeVvum6bmiHt?=
 =?us-ascii?Q?vdOQp/lLcOx9BixW7n5+XzKq8ioAbFCadqf3enG2ynubITD3zIXM8nHuTg/g?=
 =?us-ascii?Q?o9IL7pmFzEZqlHG8D4F0kcuBng/lE5vYng7OYMmCJUzhqZENfmZAxlZ+QjNZ?=
 =?us-ascii?Q?XDiG7k2YbVfYvMbKmCuvxdWypplqmGbA4DeG/v5aKqG9nuI9tfTO7SlL66yV?=
 =?us-ascii?Q?107pRHhDQenrOtj/QKjdERKCSpyNJoYdmZAeyGIqoCMLYDv2LytlH6pQh+o2?=
 =?us-ascii?Q?BsRoel9WFOn6FkDRQzbCtjbtVaJiJZcDKglCKKk4DGP5HBj5mDFVZOnyigow?=
 =?us-ascii?Q?F8F47xBjCVAV0EKJV91YR5VQB4+kI2ubpaVNS2HZqWo5GkRhyMuLn8m8RWGx?=
 =?us-ascii?Q?+0nKAThdi0ljOV0qAI96tqnPT1PHAw+mV9UEptxv8UjdDx3odYBFe5ODdDdM?=
 =?us-ascii?Q?liFrzPWyZGld61xCWmJWIq7GvmK1NXQHzluhmOmTRIdDNpOGeVL08OjRZqCh?=
 =?us-ascii?Q?31F2Bm7LJTfwfwzPaoWQUuKuLSWBsGLZAkxwKDxLhKLXooY71esgzVZTe72z?=
 =?us-ascii?Q?p8DYly33o+C3Ll7suZS+fbenrt5fwPWmhbIRyiLW573hn4dluRp+ee6XIF/c?=
 =?us-ascii?Q?w3mIVdbc2Ftqbs/UOWf0rxGux/e33HDlHC0e/KGKdjFHe+Sj6ttRgRP0j+Aw?=
 =?us-ascii?Q?8aduVmdlBAd/+Q6/tuvSxg/70d/ETg49B/qIe2asmWpf7w7Q4cUHzBJje0We?=
 =?us-ascii?Q?2x1HGwPbn4ggFJW0ne7Ue7/pHv/zyvf3hhcxl7qPaGw1siBK4PcHL2mDA2B3?=
 =?us-ascii?Q?DPjgEzUZn7lyFB5Y9dDedXU9lGzOjEHhOJQk7lU6tNAeh5gmABw+i6oB6OaH?=
 =?us-ascii?Q?zbcHerA0k8/UqSck9w5JMwYQucXGQ1WKm3SXZQy68EOjIAztR1Ah1zUT2NSh?=
 =?us-ascii?Q?nLtV0ZbC3HZHRvd8j906I3TEPzXwrCSvKErlQ5b6HVm2E/rmxIyK/LpzPIOr?=
 =?us-ascii?Q?9WcDa7HprLPzQqxqvbAHxcV/m+eciwA=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21a819d4-82db-443d-f907-08df4e8bde50
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:44:34.8737 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9y+pXs9pc7pe96On2C93sKM64YxMHGxzFqBpvIO+QKWES8S/STNNkuyjtvURA9ldi/dtHyg1F7P7M1616gEsYvSxzNSAEa8yteLZAPKTvEw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11732
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

The early MMU table maps only the first 64 MiB of non-secure DDR as
normal memory, leaving the remaining DDR mapped as device memory.
This can cause problems when CONFIG_TEXT_BASE lies outside the initial
normal-memory region.

Extend the normal-memory mapping from PHYS_SDRAM to 64 MiB beyond
CONFIG_TEXT_BASE aligned down to a 2 MiB boundary. Place the early MMU
page tables in the final 2 MiB of this region.

Adjust the subsequent DDR remapping to start at the end of the expanded
region and update the attributes only when additional memory remains
within the effective DDR range.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 arch/arm/mach-imx/imx9/scmi/soc.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/arm/mach-imx/imx9/scmi/soc.c b/arch/arm/mach-imx/imx9/scmi/soc.c
index bc60b071e02..657b71a6701 100644
--- a/arch/arm/mach-imx/imx9/scmi/soc.c
+++ b/arch/arm/mach-imx/imx9/scmi/soc.c
@@ -619,7 +619,7 @@ __weak unsigned long board_spl_mmu_tlb_base(void)
  */
 __weak unsigned long board_early_mmu_tlb_base(void)
 {
-	return CFG_SYS_SDRAM_BASE + SZ_64M - SZ_2M;
+	return ALIGN_DOWN(CONFIG_TEXT_BASE, SZ_2M) + SZ_64M - SZ_2M;
 }
 
 /*
@@ -664,7 +664,9 @@ static void early_enable_dcache(void)
 			/* Use the empty slot reserved in imx9_mem_map */
 			imx9_mem_map[i].phys = PHYS_SDRAM;
 			imx9_mem_map[i].virt = PHYS_SDRAM;
-			imx9_mem_map[i].size = SZ_64M;
+			/* map from PHYS_SDRAM to u-boot TEXT BASE + 64MB */
+			imx9_mem_map[i].size = ALIGN_DOWN(CONFIG_TEXT_BASE, SZ_2M) -
+					       PHYS_SDRAM + SZ_64M;
 			imx9_mem_map[i].attrs = PTE_BLOCK_MEMTYPE(MT_NORMAL) |
 						PTE_BLOCK_OUTER_SHARE;
 			e = i;
@@ -697,6 +699,7 @@ static void early_enable_dcache(void)
 static void update_early_mmu_table(void)
 {
 	phys_size_t effective_sz;
+	phys_addr_t val;
 
 	if (CONFIG_IS_ENABLED(SYS_ICACHE_OFF) || CONFIG_IS_ENABLED(SYS_DCACHE_OFF))
 		return;
@@ -706,13 +709,14 @@ static void update_early_mmu_table(void)
 
 	/* Remap u-boot effective size to normal memory */
 	effective_sz = get_effective_memsize();
-	if (effective_sz <= SZ_64M)
-		return;
 
-	mmu_change_region_attr(PHYS_SDRAM + SZ_64M, effective_sz - SZ_64M,
-			       PTE_BLOCK_MEMTYPE(MT_NORMAL)	|
-			       PTE_BLOCK_OUTER_SHARE		|
-			       PTE_TYPE_VALID);
+	val = ALIGN_DOWN(CONFIG_TEXT_BASE, SZ_2M) + SZ_64M;
+	if (val < PHYS_SDRAM + effective_sz) {
+		mmu_change_region_attr(val, PHYS_SDRAM + effective_sz - val,
+				       PTE_BLOCK_MEMTYPE(MT_NORMAL)	|
+				       PTE_BLOCK_OUTER_SHARE		|
+				       PTE_TYPE_VALID);
+	}
 }
 
 void spl_board_prepare_for_boot(void)
-- 
2.50.1

