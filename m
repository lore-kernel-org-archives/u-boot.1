Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA72606A329
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dpIVatZ1;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=GZQC/lMW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9186560651;
	Mon, 30 Nov 2026 06:20:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N7HHdCKkwTi4; Mon, 30 Nov 2026 06:20:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9156F60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019647;
	b=jOhiXGbMUgGd8V/ywbmp9+yzwdRXWRXFeIbKA80IE/QIUcMQopUyjCvbl4Oo2fjaeXYG
	 pN3Q3lbQukgdrFZAEFYxuY8gsz97BK+6JeVAwRMt3uLUHNkA5hPQfs3ESHStK9zPl18gH
	 qSIW7z9VKxsr7qWLQT6SualU73k5sKu1AahL+m7REDfpfJuNMjKfViogbpFMAkc+9pHeB
	 7sai4uzDWtO4sPepz7c+r08teGchQb1BvmnhHB8TWVNUAnm8uysNaWDX2Rqore9X5oeem
	 C+t+gGo5rqb6KEn5Zymepw36rzv8hDtSdoqXC/KfoDL7NM7hGLqdygZIFfAJh2xvQgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019647;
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
	bh=FjJWWleYwewopo6KdhtJGWYPEIvi9Jx67/vGZRaDfmU=;
	b=cy0n7ZL8bMWa6+hV9ARfAbtS7QSjZbuitp4ilEX3x9nsXjmGS+0iFfgBLSR1YgxRw8Lm
	 mtiuUuO//vUomGAZ+Rld0pWStce9ov6WXx32/WMFzgw6nNi78HOYHyhQqO+BK9yv0Du6i
	 YsyxpWAHkVV38UV7c31pANvE691hP0SmLCJHEUv1C3q/a4HBAUg02ap2tsqThjSRRp7Dj
	 FA4jz+ooBDEuZ7A6HtqeON+AzpHjW6RlW4+x+zCgYH2ujHmdc3P6DY3cpJPszW5JfHp8N
	 +Xl5WRuEcwrPxsYp0pCJsLmPeYpRdRc/LfotcUjvmrVtTXbdQ8XDl+5zN9X7Gj44YLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019647;
	bh=FjJWWleYwewopo6KdhtJGWYPEIvi9Jx67/vGZRaDfmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dpIVatZ1mMu14aSQ8e/4gdDR4sIOljqO5hyAyE5LMhFJdiaqIo720Ct1N4R1syqK3
	 groggoKz5xcBY0QljOq4pcWEY070tiwcGaGGTkS9B2uoEVu1t0pb4kQk7o1I35B/4S
	 WhcR/clihp9yAuDJ8HItW9dqPYyM2d+7syi3TEqQ1I74p9KLYcMjVkwWSRio2QH2Qq
	 kXtJtPi+f13zLRMef89GB8MwT4bqotjcfiaJwAEGMFhpf3w3hD/2eU/LiGZXx1jPtl
	 vVGN05UPy3L2zkZCCKCRRfuIV1jZLOjg+u8FAFLoxhN25CZFd+nUxeec6PO9+92P5G
	 aMxtti8Djeijg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9156F60600;
	Mon, 30 Nov 2026 06:20:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF5B52BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:20:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B01A980970
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:20:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wAoO3MBoTXX6 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:20:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A89D8808E7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=GZQC/lMW
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A89D8808E7
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FjJWWleYwewopo6KdhtJGWYPEIvi9Jx67/vGZRaDfmU=;
 b=GZQC/lMWOq4KNkDqNXWwWFAuQk4MNOZ5odpGeerilSxtndzwiauM0ZMJh07Gy7z8ENTngZgLVSjI0KwLjYJfxgXKwIi1eC+BeZceCYlIyyqaQU2byBjz+otfM0spYqIVOLpKUcawwnVhQP2U2VZZagv4E2Znl48J7MGFxLsIBf/YNEsOj7PP6jXuANbcfU9fEuvVN/skhEl5kf1wL/7uR0LN5ioC9yTnYWyMTbwYdq1tPk/lmbuDWK75UoNup7j4W05RdC3ftmUh52uYhmT+85G3S02MJ5SAwodBKyo0sQmZoSU4x3/Imhw+/CQhiJqO520yJcL4U2Fp8yBvqRC5dw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GV1PR04MB10728.eurprd04.prod.outlook.com (2603:10a6:150:200::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:20:32 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:20:32 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, michael@amarulasolutions.com,
 linux-amarula@amarulasolutions.com,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH next 3/4] arm64: dts: imx8mp: add Engicam i.Core MX8M Plus
 FE C.TOUCH 2.0 DTS
Date: Mon, 30 Nov 2026 14:17:22 +0800
Message-ID: <20261130061723.110414-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261129122015.2496161-4-dario.binacchi@amarulasolutions.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0040.apcprd02.prod.outlook.com
 (2603:1096:4:196::6) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GV1PR04MB10728:EE_
X-MS-Office365-Filtering-Correlation-Id: f1753f48-74ab-4c36-2b66-08df4eaa0994
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|23010399003|1800799024|22082099003|18002099003|5023799004|11063799006|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 2I80saAP3aDsylk7qzKvyC4Pr1HJYl9To/W/qqhl6DXLrOEaku+HN6+JEor6E7BXpTjG3JvsP4/upPJMa1m9WRrZOu+fEiuMwuIIGzE+sxVwHapVduoUqq5ZyaUecH6jM9dROFG9zZlfgBUXo4dUN0Y12dolc4P7irHEZuLZg19X0j40D5A9v5YVoeipeVjnJQg+cAyYoBU/qIuJnV0cHrXhoYuPlycnGNYt263mk6Ljn5v/P+Or+xST38HFS0XZtd2mQ1GG1lImv5VgFJ3tV+HVgG3+OpGt/J5OMj2z03HwfM1Dw8NWZ2aEQ/cqCe5OJIclTnDz5BRm03ps+6ZVKrTuKZGU2WcpBHkVfqljsmX/auB5A206GDJ+W5M4vZDE9kDhhtcXkmaLoo9PcPDv0M9I1zeAcW3E+ngBE3lJTr16h9x+nW0U2T7BmX0MOmMn+fnt+RezWFBSHD9P41g/OsoEpvzLp7HjbRpET4QXkAa8p1OzEwC8GLdQvQAS7gKgiHwmc5bIxPUnIIeV5OIkaiLmhKQJ+XaXkQgcKSBUWuY6Zevxb7fiaN2g9bc0RCdeZFntywPW8p2t9PtjybvK1J6e4dTQuNq3KNspEgx8KlA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(5023799004)(11063799006)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TJUDyUL6f2g5RviYFEaKM3ey4wgmGlOSXWUGwE/Zjr15TxjTzUUtvP6jqHGt?=
 =?us-ascii?Q?5nZfdnfXNPAxJJaVv6Gkm0zo5V1JgD4QMFhYoEb6pUpUe7ivjSDqNQ5WuAhW?=
 =?us-ascii?Q?aaBSK09L1EcHnU8L3h3zDny7AiQZQYQ/c9a5og336TeVIwSm6G8evrKHMXvl?=
 =?us-ascii?Q?LFV05ZXqlt0kSB8G0aaZFkhOHDisCxEQDXhCTofoAgtY5hX5Zq8CJ2cReLao?=
 =?us-ascii?Q?dklliWm5Fn+hQSjFcz/FsHaw9Oeq4CVXXnOaW5ioFa17fAw5n71VkNKDmR2r?=
 =?us-ascii?Q?rfqsv8UbEVeUC6KI/UrckPF9GTLrYuMWCYUMxAhfjlzTBv4qq0ZHLzEkWznX?=
 =?us-ascii?Q?PjLet25r1+yUJF7jjf1efFWa/xyMjoO2ByjdR8Gb2jv69b3/c7xMcWqd9fOZ?=
 =?us-ascii?Q?AYPfe9wk8vQQ/kqS1qNnKBB1XhzEugkuM5TlpftifiN1u+01hnGLhT+MrHnM?=
 =?us-ascii?Q?rhTPNrMDMsn9sdVvEWtAZ6yL4Cq7Pxwl19klf7U6OvpjBLmMmhK6Qk1wa+3J?=
 =?us-ascii?Q?mxtgFyjIKUfpDQ/4Sp+z+7ym7R9h3tl0ml8UgnbgkUCXMLkvV4Grknr/bqhl?=
 =?us-ascii?Q?m70v0hpFi1p+nlJkpTRReXIGHnsUiypwa+ioHIUN060NstU6SL1fJra2vsck?=
 =?us-ascii?Q?TNlitpoVC0c3opGpkmwYSbqysw/Wp9/4IZBurOAgO7Pnam/lsmhk32HCfSNs?=
 =?us-ascii?Q?gttQCerWBckU3Ebqz6ZXYqHerFVKasK7aOg79nSqnpZak8JilvqpYf3/s1Mv?=
 =?us-ascii?Q?diTahUD1KuiSNGB4Vbg/K4q+Zi+zq1B2v1Fo2WN9ZK3o0pAHpfuBqRnGc97u?=
 =?us-ascii?Q?kn1c8fDMw/F6GsmbjvC7fZHWGXx3pXn8ico+o2NnIW9Gao63kqWLp2z4xp2M?=
 =?us-ascii?Q?wJlRffq2B/+0oMO3j6xPHTkYODduyqxlMZXkTh6zO45AGEq/DMqNEDNQZUXD?=
 =?us-ascii?Q?2CxJzFu4DCHveycWG7JMWr/C7FngLNg60fEONND77iPH3uP99N+EdJvSVxBZ?=
 =?us-ascii?Q?UKJjXZg50ueA1ZBCoPiRo9J6l2BjAMvydHqDUYyyRvrnlNw/VCF5rYPz5S4w?=
 =?us-ascii?Q?nj6gXPZFyLa6DojbjiSn/fmWN5v9mtBqN5iz7Hnttt6E2St4WSBcjyqPQUdw?=
 =?us-ascii?Q?D0ptE2I9tktaYF5uUSg82BEQ1OUAD5Dyz18fLVw2taK/U1tp/XsD5p7HBJsl?=
 =?us-ascii?Q?VMjum7fFSd/m8rjJLCTx3wSZD+NwjBB6fyD4sf0Q6O9E68XA0lXkqZj+Mttk?=
 =?us-ascii?Q?OVb3e3V4Gc4Ek5RexCLGq/k8/cigfJ6VmBh2u3QMoLtXBX7Uo2FxFCk6ezkX?=
 =?us-ascii?Q?nsLjInnOS/N07+jWdr+dqi1R4MQ/up18HsEJkL/t//Qcskykbu2lnzsD22AI?=
 =?us-ascii?Q?CRLK4cRMOPO9arilZWHoP/Ux6uYVhUimP+jWX+uhZKaZou8p64nESuOgkOL6?=
 =?us-ascii?Q?ESelKznERKWDFeG7qZtnb8QIkPVsppW+uyc/+X/iaC4KzC+eL8Bxf/ootzFL?=
 =?us-ascii?Q?OxoMJYslJmvKbSUttZHfDjgIj0iwYfq0OFmXk5nWYr9zvSgZ1UdcEPcQX0SG?=
 =?us-ascii?Q?Rt4SK4dDdmbyC/kpa/tQ7CQBkE26EEYa0eEpGAqhrNSFmYJSyQcl/zEnRNP9?=
 =?us-ascii?Q?qHRMqBDqgnsOXS8c0b0unl852Y9ynOYtVb/Jb9JzUuxwvd8UBZbJRUX4KLjm?=
 =?us-ascii?Q?o10Qfy31wSWuqGsWg1HjVGMd5+fRrDFKBLay71RXbO1Feqdq6YP6ac/KWD22?=
 =?us-ascii?Q?NmzPmqPydKbW8bSQWQON2P5G8UZPi0PgnMgIed103weeEHvhAPzI?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1753f48-74ab-4c36-2b66-08df4eaa0994
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:20:32.3352 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Db1gmQODQburrZbdSD4tVubns28LrMVtduuy0PQgooj/pM4kQDKgffbmP0VtNMdn7/jNTI2IpWSoi3ObCMnIHTMszNuf65TeBYufABtzPTmN53w3AYEY6atKfbFxZL/n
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

On Sun, 29 Nov 2026 13:19:40 +0100 Dario Binacchi <dario.binacchi@amarulasolutions.com> wrote:

> Import the device tree files of the Engicam i.Core MX8M Plus FE
> C.TOUCH 2.0 board from Linux. They are a copy of the ones accepted in
> the i.MX tree [1] and merged into linux-next.
> 
> The Linux series also enables the watchdog in imx8mp-icore-mx8mp.dtsi.
> This file is already in dts/upstream, but without that change, so its
> updated version is imported too.
> 
> The board will be moved to OF_UPSTREAM once dts/upstream is
> synchronized with a Linux version that includes them.
> 
> [1] https://lore.kernel.org/all/179547204936.3036195.15781860181086275991.b4-ty@b4/
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

I think you could add the dtsi in dts/upstream if no difference compared
with linux-next.

Regards
Peng
