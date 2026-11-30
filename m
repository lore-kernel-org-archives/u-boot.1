Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C3C606A32A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aOQ9TWmx;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=s86TsLap
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A64A40550;
	Mon, 30 Nov 2026 06:29:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4GFyzMZMivDW; Mon, 30 Nov 2026 06:29:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8889E40554
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796020152;
	b=K/GDW/LMY1//WQLJ8hQYKt+k1cD13UtPsTjlWrXs8k/Bn+R5Awz2+KPFH8k91r/tXeGf
	 V5BUjE3b2ICIIpET3qD0pXY2asO51MjUgnSAd0l6a91Kg1scWhJg07ShJGpZB2It5GLGK
	 DLku8VviV9S7etqaJd54mPUeCx45gs0lijoe815e7oTndCxJZJRiuo0NpbQw43GgrHvTP
	 RiZjiNtNcUszQqkvyyrzM8pjqmuHbdBl5MUC7kt2e19BNdKAZpOcZ5my/kN/HFWxv3sCl
	 DCdMCnZBy9jjGZ6NG//tJj4VjceO1FwrA+xs2WGA8R7AvQDHR6d2pDc9a+rRIVWWV6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020152;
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
	bh=EI5yPbGJ4CKTrbI6XSvmYDTP6a8sIX5p8ISpPADdWsQ=;
	b=RgQ+AbLvOtW34oAe37baYeXkWrN4lERvCjIOahDSXd8D8+pBEXnESjOmhxHjYunkmeP4
	 COC8QbCyrRWjB6hkG8KVJYbruYNXjXBfjewdsadccYtY3f2TrlZvXewi73JlEna/xBdXy
	 TiE1tuDvXD0Zpg4cAVRcwWbWE14Zyx3FEThap1gjtkVUEsbscEfbaShL9iwomFFptvNQ/
	 NcbSl9dV4iNux5vIbKooZfrDkTahPuGg9KqNLAdHJrL2GWATEMExe7ZnhMoUyUONCeBWM
	 tCPyOQzGzsb/4BtA0Gio3MfeoroN9qLgwV8HH6XN28UWVRF33n5HKq513wnU96l1B9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796020152;
	bh=EI5yPbGJ4CKTrbI6XSvmYDTP6a8sIX5p8ISpPADdWsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aOQ9TWmxGCqecrRd7JsPsJvnZAlRGN62Dr+G0lURyTMtwwmCiK2jKri3XgQCAe2Zz
	 Bte7Vm6sGr0YrHxJA3QQTnqKNAqsFF6sztUFssT42Y01cwGvnQimvDb7KV3lXMKCAT
	 mEwIxCDf9/sPl0NjVTEMlv19uqbYPys4KpvU6nR7c2uKrGa92EROtvdwJ6RdF0sQms
	 PTYNwyaP0pGI67INjgmw84Ul+cJOUT9QXJfwl7+0RS9kTZcCFwnI2Dm4oVqjxQKAy6
	 vkspvWIckbp+4yeVbKN+9YrL+zJW0zJcNXDiNyNjiIiDnkj1RMAvQMfDo+jz+Q7KK8
	 rb/ZvpVCRifRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8889E40554;
	Mon, 30 Nov 2026 06:29:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FE48D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 21A2E400A8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fkcx9x47UIVC for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:29:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5B1C740099
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=s86TsLap
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B1C740099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EI5yPbGJ4CKTrbI6XSvmYDTP6a8sIX5p8ISpPADdWsQ=;
 b=s86TsLapny4dTJP1v26nrI3Nf5eJcJopIMBnH3hORMhtwyEK3KgFbAd8f00LrsalF6xoxCmujxqX02ryJEBiyFyjoiRk5A0dwUMlv8QhFNV2YcpXGtowXGI9MVApu7bwYu5OvkaqHuvEmGGZZwI0eq5WIm3H1+i1PXwEZ+lXVjF4lWFZPHK4gGMccH7oGs3ppWPhwFyhc/VzwJBoRf98RuKNlr1IxEHszOP4ykA0L2dGRKJRIDRfyTaCQ4Ys7n99ia5I6UzLI+UYzZ4/5U2eJD3vhgYPW/vrkTEEYMPS+lVdzDcZtY6qwqsy1oOTwcDxzt1jkpe3K4NNkWL9ckDkdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB10728.eurprd04.prod.outlook.com (2603:10a6:150:200::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:29:05 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:29:05 +0000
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
Subject: Re: [PATCH 3/8] serial: lpuart: take the ipg clock on the VF610
Date: Mon, 30 Nov 2026 14:25:55 +0800
Message-ID: <20261130062555.110478-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261127182905.2836449-4-mehmet.fide@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0033.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::23) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV1PR04MB10728:EE_
X-MS-Office365-Filtering-Correlation-Id: 669456e2-2eb9-4dda-71e2-08df4eab3b3e
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|7416014|23010399003|1800799024|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: G0LUrw/Jh22ttbTL6z0d6jVTWVSajnzKWB7qiuf76UCqBm/plUJbgVyTd0MLohr3QXvtS+r5m+3Z7X3JwLt3zWfq6WSKanYwVJVnyHEEJQDcPHq4i2XJ1neMaZq9jgMekh0h+/Xc/bneX5Mb2uDA2KHWZwtRWQqcu0rmiTrJ4KAX0x/wawniJB/mMZpaJsWgEAFsfrQj9xPY0srrmtHg4uyDm053qjlIMUD24k61B48ZBjtD2+rkaobYzYeLvgvaQSSSr0+pybILpaIplnR6EZfJFPxfalLb77GrAZrnKU191elGSS29Zc7ERpVS6JeDF5BPcXK87QSih1VcFBsHQUdqNoyoE9brluvgrHaU1ysaWbBO0zxRKkpfkFMSjra9YTOC5s6Aaj0OCQDOwb/m75qNPjiDPFuS5d8RKdEU+WO3bQrHjvEv+oqE7O6Y/SN93QYXtedv9Adi3nFRt9d6bGuXzoNmNYppQLzo+BYZJZ7YGxA2D48eQ1Izu5AG7dMjypKzZ+e6+KoAJgSTPkSxH//JzIdUzEbXnXE+T60kCwChyyFHmQ7E+ZKbO+RS3kipKAtcGFaB+jTcvBkcwLUtRuC49zoAWOTgNaswbX/69lKjFIoGvWWHzXGrLsBEsgL9bfANwLNLC/fL7rF7xl0iWctxb2CF3Xz+ea2Ho4lgwzE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7gCjfw9SsEcD/QP020Sd1lTa3Ol7lMiOJaDjvJdJV9xNc2Cqkn4s+I8KxSNg?=
 =?us-ascii?Q?lXzBYqnd7xmI9OJnIldCEFoL6Vl1XCVIR1dPcZo5Fiucmz+1S4kGqiwIlwyz?=
 =?us-ascii?Q?BmjzzYo5bQbKEPCXbg4IxLhgbP6oMVidjsugrl/M7aJIJa534LqTFtN2nPqx?=
 =?us-ascii?Q?UresYwm/QE9YQjzMJKV5va+Rx0X4TZ2w7DefP3BM6AbK7Op2129/qeKspf4O?=
 =?us-ascii?Q?M7CNMtCLbMibBvX/fP0sVN16k4rx0jMfGqMSaW0im2eyJ8oc/mWN8amBfYc5?=
 =?us-ascii?Q?Zo9vAHIbM4Hm0EycJSV4YYsHU5DOqJbTrmiefNRy1tFGmMCmlr7F+6FRFzkh?=
 =?us-ascii?Q?QnYekS+zPK1hrKqPzjrqtG63+iNzE6jSkr/MYbhWHQcrFZHAjAig0h9iouov?=
 =?us-ascii?Q?ZptfuxIXyMEvZcWVL9AhR2leT6FpMByHhGNThge/VYok1cl1y8blxOU13DtX?=
 =?us-ascii?Q?ZRfZCj/gO20JCpwbuKijhgTncP+H5wz3Om6qRGpP/i9gQ5SUMGORJIV35DLf?=
 =?us-ascii?Q?fzGWB/pueneZ1TWjRHZfBjJ6K5djhunx/z8IdsXPQfIhC0uEQIr4koPyFUZ7?=
 =?us-ascii?Q?ePiPCdribVrIZCijRa6IbaXHviyb2xemISQsBe7fsfPt7eFmGbP3fq0Xd/Se?=
 =?us-ascii?Q?KXLbeO1pz+qcFFrMd4dekskhGdWnGDaiFt18RxAy+nRLqDcRkKE4plnKQX4y?=
 =?us-ascii?Q?M6dF2V7y607gM0UCtsdbdaLWnTCCQzSkKVnIzg7VcZ82PTRi58Oremcl0m3g?=
 =?us-ascii?Q?xLu2tar2QUnPDrCrRdQJxnfhmmllb6qWBxACQtAtVqs/vFPyjroB8R7E6bD4?=
 =?us-ascii?Q?mfcaXq0xSZfglXtnQ4O6+QheK9hYTQN59rVBFh4ndM3Jcglmzl+uaFK/GdMB?=
 =?us-ascii?Q?ArM3LzTw+Fgzn0Sj9ALM31BJL7P4ZwdWcrbbMGj6ZaUEbARebSlqduIHyh1f?=
 =?us-ascii?Q?S9AYUeAJAsMYSlCxLxVrOxkEirK6uQM6fNRCwdK0bywFork+wHHaoMb1qfM8?=
 =?us-ascii?Q?UWLTNbdJbYGBqn6C8/Zxl1hW1u0/iyuDC8RdmWVlzHKpcg+Sw0rgu5UBEWyr?=
 =?us-ascii?Q?8nh8nJMuL44/NfES9hmGaycBsk0O2TGGMb83S8t4Dvx8JrYIQm4qaFeV8HzD?=
 =?us-ascii?Q?hoYhdSD8QCiTCLJGCc8i1nsnrCfGknG+4kQANq9vlWnJ8+6WrdYc16TiG5nG?=
 =?us-ascii?Q?773FFYJnjT4a9KSgqyi7OMcgJIawqUvoPWkY1DUXPgXIWivIjhIwizkwfkjc?=
 =?us-ascii?Q?NRspsK8kdYeCYBWBEz8LhqLqTX52c7b2jI0FGtroDPh/QcxviNPcJEk5V0Gs?=
 =?us-ascii?Q?iq0ZAyeTV9g7ypHKwM6EP8zxlIkrZCCNPZzPosQUz6/ADlRf8d9mBlZ9wti2?=
 =?us-ascii?Q?8LtKZuiPQCEQoIB+14QqqIGPu4FNywJNupwTJBS9RA5F7njrSaaKnOcJqIA6?=
 =?us-ascii?Q?g5Dbqmy80AL6Ot8U/SnIo5OdXK+1I7Pdjqfp8z6pCzfzr2q9kP9VW1qk9L50?=
 =?us-ascii?Q?LLqfBGwSasA9LKHeVF8yJ3Ze68PNZyLJtqzqiaynN39wXz72LOqNLzpANupT?=
 =?us-ascii?Q?YgEarx7wNDTtsOEBLJGv3Ey29899CWHjN6/OULpJ0bJ5i7x4orPbOSflTWzR?=
 =?us-ascii?Q?lynx09Go5yYVqfnn26pG+71/HyYW+vzraMVi4e1m0U6LxDjrc2Ykn7R0PH5G?=
 =?us-ascii?Q?MArnjyxfDG7d9+68eCJNsUUzq35sNCh8s+sINw40Ve3JRfQNop/J0N8sHILr?=
 =?us-ascii?Q?ZCQPRqvJyNkX994xT2ERSOF/QmZ6ponBlsg2JyFpE0tD+Tl6IKGQ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 669456e2-2eb9-4dda-71e2-08df4eab3b3e
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:29:05.1266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OSyZJ0e4PCjCZfXJFJpsYu7KY2V7pVhGavi+9e5RPsA+hDqISAokCJKI+PhlczPRi22v63onCfyqWoAdYyNA1UMGAvUJBfPgFSUSTU0Z3SIwCvgsNfaSl67ke854zN9R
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,T_SPF_PERMERROR,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 19:29:00 +0100 Mehmet Fide <mehmet.fide@gmail.com> wrote:

> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> With CONFIG_CLK the driver reads the rate of the baud clock from the
> clock named "per" on every SoC but the i.MX7ULP. The device tree of the
> VF610 names the one clock of its LPUARTs "ipg", so the lookup fails and
> the baud rate is never set.
> 
> Read the rate from "ipg" on the VF610 as well.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
