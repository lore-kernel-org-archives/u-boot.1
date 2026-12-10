Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB27606A33C
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VnXHf2RR;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=VBFiz8Q8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CE3D81EE0;
	Thu, 10 Dec 2026 22:23:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3D5NRCLQJKUe; Thu, 10 Dec 2026 22:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F39781EE2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941400;
	b=bTk7as/reR58907H+8TcpXIZgNKLP0s29cLlvdsruGxE/eupjIwlIYKFm6+mnh5ssMWE
	 0BI/9ljoaCXb+rcx8rTj2WcGO7IkJAqYkXSmY+qxit24VywYNvf7HnoVW4dSLYZJE/wxh
	 Q1xGf5QUVUjmri89ewLKMLYbMO0i5ztSbMGVaxyf9YxrBjnmfOEDw+/bhWTYteZlt08io
	 U3U4AyTzF/iAVySpmJj+Oz+w8VS3GOcQsy1aNIqJ+HJxs3uqkjFWNb7Qa8/88m8/KV/cG
	 zTXdq1aIX68R/dREJIg7LoUJMMk64tO8t/r7TnPK6E8T7yLkXlWRSgRXdlKVubxGqQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941400;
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
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	b=C84Hnw66/3F8ZkLwNCTx2LO508LU+hDGh3J2klODWHJSoWLKf58A+S5fiJ99iqR9WTnJ
	 QKoSPpj53iDmvqNwAcE3BHq4KJSzGc8xXcXwaPAShNGroKET6Xf1BP/Oj22xmXlrA0wmO
	 fnDsUh4ek67XIGQAQ5IyZyVR4wQuHiUaLMga/41Cg1rFuLTCfzi4srqTakljoZrV1QKNL
	 /vdzqF52j2tSdT3i5wtwQBQ66pbr9/d487h4nGLxJb+8/tecb1Gj+jmGGHcePq52BxDpM
	 BOwbiSx+dB1sFi0HstjIa2Ks9a/DTqLKCrFTrAXfIizsNcwWTfLRaPwOGP0DwjZW0uA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941400;
	bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VnXHf2RRWGO14TDyUM3r//4MaFMt7EF2pX5wcweDhqv5TFUY7zBi6MJxVmQxqJ2Sk
	 dKqiZ4evNTmpDZXzdFTuaxKH/nAt2sUq/GySjVT1b2bxTMwJf73Z3NZfxAMIoQW4Lr
	 FhUzop0pEKu780oJmyBXMQsfrvkA9SCnZyNNvrnFHoMGVC2PUQb3vRQRees03cRn0k
	 a45w3l4IZeILloJm8dk1zTnTz77Z6TOz0swtmQb1QC8TerWmYHpLkdCxSDtJky21A7
	 ioQK9LFssMIh9My5SbKgoKZ3zAFI1iEOlFCbdAeVLqOsgEzadD+T4NQRrYKNNqanGy
	 w2aFM3uOc6EMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F39781EE2;
	Thu, 10 Dec 2026 22:23:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 99763325
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B7D560B4F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aR3EknkMEfbU for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:40:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E3960B4A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=VBFiz8Q8
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C0E3960B4A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/BTT/j6mn2X3QUa0XQH+8OlFNsj4n11qSw1ij8wJ4i4=;
 b=VBFiz8Q8eZmRY/HdRzjXhRamH/5WWbayX9TOoGAAzmWQroQ8dHtTwOEYQ/7WTCrwyGSRRt/y0aPWKsdJEbsSDSG3JsgKyVa4eW75gf29g1o3rYKcIstlTyEx+sbZtID+91kv7G+7HQ+LLl2n8XTNDys4I8N1OUkoUSSvbZO1+mXL6qfmeSxooVpkTGSVywEtHdfsvDqAe++i9YOXBylYki8UDQLimAm5cg5DcEhUuK75Qc8hJvJcRZWnxdi9iITsT5qKK6LDkU6P4hszUm7mYi3q2ZhyGbP4vX5aS4zaP4zPGJffkqEVOxGKcmb2p6qvqA3y0/VhJEvUYrJF7lnSeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by PAXPR08MB6431.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 10 Dec 2026 20:40:18 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:40:18 +0000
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
Subject: [PATCH v5 6/8] spi: cadence-qspi: Prevent SPI NAND continuous reads
Date: Thu, 10 Dec 2026 23:39:49 +0300
Message-ID: <20261210203951.1476332-7-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|PAXPR08MB6431:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6a7525de-7253-4789-96dc-52db06a0d418
request-id: 40ab1075-a3f5-4279-3888-08df56fdcd43
X-MS-Office365-Filtering-Correlation-Id: 40ab1075-a3f5-4279-3888-08df56fdcd43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|52116014|366016|7416014|23010399003|5023799004|11063799006|6133799003|18002099003|22082099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261009221727099003|261022105027099003|261026121527099003|261009223327099003|261009221227099003|261021121427099003|261026140227099003|261009223027099003|261009220027099003|38350700014;
X-Microsoft-Antispam-Message-Info: mx199xizADlTFMre0qheZe82TzPM/SyXOKL2Q8gYaGl+VrT7X+XxtZvBAG04ipGIZ7R29RzIY+KA86rQOJtOfuv2C96I/KQHinjXsqLMw9NXwv4UEdL1QZUP1eq3k8CLJmExYazQ/zmjs5v9aGza4vAkM56tVZFBU0jq7mwxcM4CQt1OPMHLntKezyq9HxyfAGoTpqlMzAGOEBncJrcoj5+2pNAJPTLPVJ2LvJ0ukGSoXqlDItCskg0EcNWXL2Aio1g9+8bJKq9UGLIFhBnJ4P/QVFyWL4BeRu2dmx73SFy9UFH9RoYiSDcdi7pXACB711DKW51I7OTz4mT1Sxci1GgkSIY8ST1ZGUUfnCoruODKwsMdtEoWvmtSM58f/7EMn4WBrkGDCbOIuPUHTf6fOgfn8znYNkcO5fYMoxP+gptT7ruGBySW6796Lf47cd08II85HXvGlS95sk95huW7f3BtYNbfj4xldFG8xhI90HLEEZyxiZ1nkdsfjNeG0i+g7JZnJT8upOIEAyjTSMIJtygGTXelptC067C2ECJtAoEH3WBpw0sizi/yP0VO5W7oYC8AEdG+LGoB2W13zWP3Gf6/74r9aEVgoY4+jEjV5/wYOpIk4CfRrxfBjT21GIK6UDu9nwfBeo6DmhpiqH8631qiF3m2QgZBtXXz+jILuPfTDSsYt7tYZMKUSgRsgSPXqzenpBLHdlZMO7ZDYwUmhs86Z6J1UKB3Z0RsXkV7dTZ6FeZGDqDAUs1/WYBSlhSV
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(52116014)(366016)(7416014)(23010399003)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261009221727099003)(261022105027099003)(261026121527099003)(261009223327099003)(261009221227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261009220027099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FVBtYngKpiUuk6c0hxu+H8e9snFUwdrsfFc4tIke5YGqeRSOkBPwRzLDacyU?=
 =?us-ascii?Q?QTcAIFdScJtP8zRonFFKeVtopw81jA9kXt3zSUXr3/n07PqlX31WvyWS4ldF?=
 =?us-ascii?Q?/dbwYaN8C4yjsBNERd7u09vt3ueZsmR6XXJwM+Rl36/43JMBfRdHtJ6t9Yw+?=
 =?us-ascii?Q?k62aEl1p0g2ynnMikKPn+vfC0AujmK8akm3Y4jKyNGL9pUQst7uTzHeko9Bx?=
 =?us-ascii?Q?JQph3lS+vK0YxcGZr3eiV5cGoZY5/JBhbURJjf4coT/A6hfAqpP+rqqKusVU?=
 =?us-ascii?Q?ZxS9+hh56lXMzYpP0E/6M9+KsufkgyxjCLbS0fh7EUdDZBq0p2qje3/65fG6?=
 =?us-ascii?Q?+JxjZoRi+3taepkd7oTfH9y7e38AQSKn7raZPknh1W6ev/8/TwTi9g3yZIRO?=
 =?us-ascii?Q?GbbbzNhLslH3kwNDTgqtTyXxNNxZhXXHJKK7R1jAzZojdvv26D4gYu8yuaxX?=
 =?us-ascii?Q?cCsiFAG7JacCaHPdXa5PPsCMJbUYUObBTe4DXtFA9pZ6Nt0rBMYwUKelpfP8?=
 =?us-ascii?Q?+nRayk9RZ2to/cTGZqdz/sUWInbR6+cISqZzAoFtcHnYxertEg5wRqE4FUQz?=
 =?us-ascii?Q?n2TVVuD4bQ99/Fdm27FVfIGxGtttU4IsCAQcPtansFn2x9nFRV0F5VtJLGsa?=
 =?us-ascii?Q?hGn7dzKzZsO+zLpbRDSUmCzdvmwXno4MSkFucfJXFbRaiuqJUVj1X6wz4JHA?=
 =?us-ascii?Q?3dHePhLc21gCGss318toPnK6KUkVPCIH3S/g0yvj0Pydh2P/WNOJjMhYSgtp?=
 =?us-ascii?Q?SJSLYgvFR0KWfP4x1rBiykywgEgwKTWIOUCgdy87qWvSal0rhPNEQIkSnAMN?=
 =?us-ascii?Q?CHDPyBZ/kyg0+IN/nPwCTZ/eM+IOCK+dBCCMIsyF42G3KXpU8sVCXchPKOpX?=
 =?us-ascii?Q?mgvMQAN3Oa9459PfGKgGN6OqrBuS3qIWaDsH/ulhHwXXMByVe0EmcGLbOc+P?=
 =?us-ascii?Q?2P/lPLJyt+UHa+aYiAgKHRnErSs2s/ST6RjbjcxbgZ5BQ+c9cqWR6XpteSZP?=
 =?us-ascii?Q?ygyzBioY5JNlEd2PBz7Usjwo+Y8Rt/ASrP0adPxpf/M9uoTu7o38b67WeEDo?=
 =?us-ascii?Q?OX2s4OebOfRQMx93uWx5u5+2zWLg429q0VrL+JVGN/jyhnt67Y6ZdEFHMt3f?=
 =?us-ascii?Q?4vOx5PhtSBUcCZfhSWIxN7sUeykTF9amP6YgIip8PDsYE2wi8rx74FO2QLww?=
 =?us-ascii?Q?kBWU9lqAl64RQmKXZJJAoxCPNnVgN7+Kyjht324sAHe/jKWS/mMnYj9jUM1J?=
 =?us-ascii?Q?z2k7qU8fkIUiXLtJrsFsTOwczyS6F3jUiDNVeMt9s5yjWayi99/wq6lLqsYT?=
 =?us-ascii?Q?Y+0+mPAxGzoU9pIIJOM+/GNg6QqKzTzUCpMpgs9yBTGWezQ8FpFJMUzf2hYe?=
 =?us-ascii?Q?QmrvRBZV9REQ8o/zMmkrTcDhIvSQdEIxjcE9W10/XYeF509tUzRI2bCRjtlt?=
 =?us-ascii?Q?SKjaF/2F9oOARxKxgPBvNRhwBUY7I7MXPL0VUCl0xXyYM4zb3EsX711MVYoy?=
 =?us-ascii?Q?i0LXRFPtWw9t8rsXv785EFh4qzpbGIidYgeU+Zyhod77KHKsWVNa9K99j91C?=
 =?us-ascii?Q?wJSv8uYvKXb3iE+4WhKjQDZWHlsxJKpZ+9LfYZwQVDJxm72xlRymppb0CrBu?=
 =?us-ascii?Q?0H7CGJdibLao333Ykb/Ri3fJuFpw8eUBI54QNkvJ2bRLb769LJTjjls57dHY?=
 =?us-ascii?Q?V+l+EuEauzkqafUEee2pNhJuN81fnnOWR8xcDPYJPWfeh9zEOVIyjFG60gdn?=
 =?us-ascii?Q?MhCJQVt0DRoFtSOv3ru1SrWp6NCQdoo=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 40ab1075-a3f5-4279-3888-08df56fdcd43
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:40:18.2062 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IKgm/Ay92cLs466gILhLoVglifna/qVF5lUSfwSV99759stQxnLvJTYiUpU76eF11r5wX0zGHb9/CHj6xOsBuef3KhZw79gzBw4Gk1jDxho=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6431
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
does not support Continuous Read mode with NAND Flash", explains that
the CS can be deasserted almost at any time during a transfer (basically
there is an interconnect arbitration every 1023 byte). This is an
expected internal behaviour of the controller, but this leads to
spurious CS deasserts. These are totally forbidden during SPI NAND
continuous read transfers, because they indicate an end of transfer and
the continuous read is then stopped on the flash side.

This patch will disable continuous read transfers for all cadence-qspi
controllers for safety reasons.

Based on linux commit 3716c71d1c7783c6d731092403eb9f44c2a3a995
("spi: cadence-qspi: Prevent SPI NAND continuous reads")

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/cadence_qspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index c3be4b1edb2..02e67ccf73c 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -471,6 +471,14 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 
 static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
 	.dtr = true,
+	/*
+	 * Some cadence quadspi controller is capable of deasserting
+	 * the CS automatically whenever a too long period of time
+	 * without any data to transfer elapses.
+	 *
+	 * Thus, set 'no_cs_assertion' to true for safety.
+	 */
+	.no_cs_assertion = true,
 };
 
 static const struct dm_spi_ops cadence_spi_ops = {
-- 
2.53.0

