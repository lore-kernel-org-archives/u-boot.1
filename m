Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2C0606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 01:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E6d1Gbrv;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=FJhaD87K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A336080E23;
	Tue,  1 Dec 2026 01:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cyJ_0eTOiTYE; Tue,  1 Dec 2026 01:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B0D680DFD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090092;
	b=dE15NcWg4FfKrferPPenqk/4GrgtMJ+U5ZEgIMWQzs1QvfSsRqYcaFbUQoEz8NrouFk+
	 wqpE0UAXUixJvo18S0lvJyX+Jqv8k7Cy0r80XzfVwi9h3e85+zjjcDn+bnUr6j186aghS
	 IMAAfbl3+F7kIWLDOhbSkE5I+f/iK6EJed+22VlIhn6M2Z4a0tYnTeWdAhaB7ojkz0Ddd
	 +dwldxDyyIeos9jFnaqOyS5BqMdclMoBvRDiZqqmd8SurlrTaLz49icdhV1mS+31ybLSL
	 3Xfd6wd+G8wqND3rWU24Awp8gAKKL/7J5femQZtLAvuE7DVg9pgHQyct9ihUNtrRG5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=ixe0jK7uJmY8vhSNUgOLs8yPzAVAdKAg4ev63A36Ib4=;
	b=VkS8TPumGSdWTYzgwdy7McZfSXKLxeQMfSJOXFvonmQnJHxWb6J5315ai16+Kp/37uWf
	 cDuPR4vGFRcK8x/h/Ths6oHMvlo0c6oTdYyzNbLuEKyiHQaB7ZFKg9Nh0MgZGtFNeSpaN
	 srg3aAXU1wrgo0uGCZBsCnnZKSfYhENL02cDNh2bJMZz6WCSEU87VY0K7hBSg/LSJ4hbF
	 U3Oa0/bLZdfZyGjQ/7/SKCVUt0YUCtwMpeEtolzRDfPKSuH5n7Dn8t+4DeQX5jNUSNsb7
	 g7oeU4Ea0SHJ1RNcT/RznWHfzbVYwbkvKrl22FbRrMz6s7LOo/vXJUPvTMWLj9zZsrg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796090092;
	bh=ixe0jK7uJmY8vhSNUgOLs8yPzAVAdKAg4ev63A36Ib4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E6d1GbrvrUxhyR2w+tQcuBrtrS3LvIO9uLFNch+bZMjEa+ycAgZMA/DgEIIwbl+TF
	 6pCfXOd/uTIhsNEe/r3iNIHDeqTFwRVX6fj3GG66TUjIMUE64tEeyHoVeNM/QXrH8t
	 SwTTfB8dv7SE0k7UOSxEKhcm6xSfunE9oHHpJ6SUr45hy4Lw6hSemFr/OhZendQ1TX
	 CmI9/HY/1hDjNe6BLr24UqSU4DFxZEWSPQ6MM6ULV1CFOCzKiSkVLupBd+SeUxQlRD
	 77DV1mmgIIvZPl6Xw5bsbtCbE1zUWZz2pz0cVUuvIFC7+4Tkzqz37h1RG5X2Q0mnys
	 medEeUkrBIQ5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B0D680DFD;
	Tue,  1 Dec 2026 01:54:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B9C85325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 01:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 982F0607F3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 01:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VbwYCvhetxdU for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 01:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75B92607AB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::1;
 helo=ph8pr06cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=FJhaD87K
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170120001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 75B92607AB
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 01:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ixe0jK7uJmY8vhSNUgOLs8yPzAVAdKAg4ev63A36Ib4=;
 b=FJhaD87KOH8NYjO2PMzfgE6oPClGGyww9YVdysMNuQKZNv8ZixSUzMd/MmZoerp9lTUi4wZ6hrwWmhhdjti196/rxarYPn4qVavKbobVw/4PhmmV/L6mCVdlttTsxiTSVrUGNRX0Q+0KP03wIwKlfu2wmnwWmIsyUdp75HV3MLHPvLzMStT8tIjHMsUKL02bWO61/PiiGDyUBgvT7bDx3ppbDOwd5qChvJhfP7Qhrw633Hqzp9utE2gaosqSzgWJNoJS0uYgRKEeNHLZPxqvU9u2DJnpWUuJPMN92m6/UhqJEDzAyPqa+jTiEOTrThny9LfHQFhXv+MoQz4CU4hvzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by SA1PR03MB6497.namprd03.prod.outlook.com (2603:10b6:806:1c4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 01:54:45 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 01:54:44 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Peng Fan <peng.fan@nxp.com>, David Lechner <dlechner@baylibre.com>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Tze Yee Ng <tze.yee.ng@altera.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH v3] arm: dts: socfpga: Add Agilex5 E-Series 013B SoCDK variant
Date: Tue,  1 Dec 2026 09:54:24 +0800
Message-ID: <20261201015424.6098-1-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0019.namprd10.prod.outlook.com
 (2603:10b6:a03:255::24) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|SA1PR03MB6497:EE_
X-MS-Office365-Filtering-Correlation-Id: 3002ccbb-644b-4ded-48b0-08df4f4e1204
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|18002099003|55112099003|3023799007|13003099007|56012099006|10067099003|261028144727099003|261026121527099003|261022113327099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: NaG8kCM+uvoMz8fpTfs9N0M29tCrIjpgMi182iPuYBaAKvfQ9sRaOHxjbcaHkA2k9DY5HL4eAi9vhVxNg6Dyvq+AY+EqwwSgjpU+j5z4um65C2Vbl/mqmGBfsaUpkJnJjAYFvwBY8NNO4dalv0uD2SApOH+Y2ZVMl+zSP0IQCLck4E9BxYE80/gLoT9VPQXTYcRkThxecuqTYr3zE1Es9gLSpYAEzhQqxmqnfHg8+tOeo//gnu5KfThEdtuUotsgShEhCFzUsMxZJhN+mO4TVMSihUB2H2RyyhTInncqDGr9XV4CsX7PkUVeeAcW4KztWGYlW9jDvHAbbjXsee5MUfU46j3pltvMRmfstEJHFRvPtSQmuz6NynRN7z+GKUP/hro0sqsoqhMyX4HeGL3ARJkQH+a+NVv4Km0WXO5Y/K/NNC6Dt1/hsmuKPH/VlC5zlA7o2cN+eMnsSQybuNCZTFYrFjeIIlDwIZUk1mZmSWB9RAuj//QpzxfYxo+y6X0Yod4lNiXnnDBiYIRoKPjehKbRoAt9e/1P8JkptNBIj7ZUWihh+Zg2aHtFZli3SU5j+3LbFtEVDZIbZMgTyv8BRijhjBd9LtRnQgCuHh61hv0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(18002099003)(55112099003)(3023799007)(13003099007)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4zZeMukr7zCjEToEouj5l9TWF+mN75nql4ZTIz9+D64w0oAJkc1qPaXIM07b?=
 =?us-ascii?Q?bF3o3opI/TqyTOFc0Iauvs7W9QM6WfnUMwrWzWEUglM71YbVfhp8uMha+1+n?=
 =?us-ascii?Q?zMTg5q+Rml1Tdsowg5bINoWkPyDFGzmIgw/P3O0Ii2Q/961P7oiBrT8UgUnP?=
 =?us-ascii?Q?GSmH/aIWQek28kXM60nDr11HFXu6N7RNj/7UWZXceFIdf+iMDQOs6cctkBzN?=
 =?us-ascii?Q?PnneeHuO1y2ud5QAZ3DLxrnm4IfgXOLbwWNjxnwdwZCkFMlRDGMxBGkFvDk8?=
 =?us-ascii?Q?pZw8JEkS2YGxa5PvKmESr8Vl5HBlC3QhVCGP3Ugf+aJK98QeCEXErgYQxgPh?=
 =?us-ascii?Q?gZPcmjfO8GxdrIe/oV1vmFig937Hqj4t2VpmJZgok8mHgmp792ud3soqUyyT?=
 =?us-ascii?Q?NuJb4vLMNLl37Pc81ACmYqO24HgF8LPhPUIQFboHGC3B6B/SjAWtLq2e/RMQ?=
 =?us-ascii?Q?TCnheYoO+lCz4H8mgt8n+g3+H02Qeo3714UlzfNgLpCHosJtA/4WwzbAAE02?=
 =?us-ascii?Q?rKP3apFiP9d8bzdydT305QfRXcBis7vLDKAGbYDMS9VEgjqmAQBvyK8reg/0?=
 =?us-ascii?Q?8zx/y1Ndbn137aZV9b84nOhdP8SRzfXu60CtPtM2abFj11UwOqipOs6aXGW+?=
 =?us-ascii?Q?XK7HsEJzl9Mr3lTeDT+sjL+SoBMnIGPv7dGPRpVFAbt1j1k8ZyhEpA1cgF6m?=
 =?us-ascii?Q?NpUstFRVBj/xJzJs5vNitGOX7FFe+veBalTDduvuOAAFdFM/AkRpPU3blY2X?=
 =?us-ascii?Q?OmZN+HC/vop2Oti2j0aeq26QyfkQfufcqBH+FcFPwlCO8IixL4ICPKMhZE0C?=
 =?us-ascii?Q?XhyOOMDbcUd5syHnpkgs7p+VuEIr3XJzVI2YVTdZNalnTOtpfGNgZZb8IOhg?=
 =?us-ascii?Q?1e3luDCvqNI+MICkm15bonE5y8N4jHndH2Q5rBmnNl7TDbVsyq7vkp9ZLauH?=
 =?us-ascii?Q?oSZdxEA4f2vu/YVxnG1nyc9aoK+AF6Bwoc20x32FCVXFd/UdhOm22Q5Drj2o?=
 =?us-ascii?Q?WTTEq2TSmbERwYiTFZg2rYx0VlkFzt3zQzcytfCEl1d26YsGyKPyv7fdOWIm?=
 =?us-ascii?Q?4kCAPYV/kKKiVdzu/QOPrAtIYa2yjaYofYKVzpli6cQwmIfk/9Efz5Z+sIs2?=
 =?us-ascii?Q?xoW0eohX1gqSAYQFZzVrT0X+vvs3C/4fgzYGIKMc7skAKMQbCs6vlqhMmFXl?=
 =?us-ascii?Q?BxHjO061fBoO6CujlFJL5cB16GB2zgR8ApRCwTyR95yYZkLOpaFxWskIxPs2?=
 =?us-ascii?Q?o/XQXfz3XuACFDK/y39s3Y7zrFCiFH440P4IB72Okcen2/O3uAhP5sXnlpre?=
 =?us-ascii?Q?1aROVQtnhE7R/4UAGrCk6kPBHtDvh+b+ecfrAA1RPlYmrByuV68l5zLxsUHw?=
 =?us-ascii?Q?PUh1MGIo/Q/yS+0WKaC7n90b4twX3mJdqYUnIjZHAmfGj4PPC1BhUEnBaE2k?=
 =?us-ascii?Q?fss5iqqgRrb5wZu9oHi1lwfNO2fbWGRYqjtFlovs8ntzJ5CiyFi+Xvg4F+hh?=
 =?us-ascii?Q?7J0ra8IiA9HmnmVotf/rHbCXxdM+zt1WF5lvRmarHwFFwWtooRLcJME8UDRr?=
 =?us-ascii?Q?+zsMK3y0i8OBZiZfUjzx7qG4mFpixFM/PmGGIrU21qUvRWopI2inL1O8wtpI?=
 =?us-ascii?Q?z6ZPk43w4EgC02XAwxI7qxW+LmH6quiFB2jvR6ur56Q4pqJWmgJ5MhZSXMg9?=
 =?us-ascii?Q?P5MDN8CD9MpKcOrIgylmsx+xNv4t67WZWHHD6ul+pQhq3FW1pgRGQ/0o8JTz?=
 =?us-ascii?Q?bowAVnbwy0t79aXDvIngYgWYkq5bkHA=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3002ccbb-644b-4ded-48b0-08df4f4e1204
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:54:44.5163 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +IuSkRmXpgz6cVGfiBD3T039bhwZChR3KjCvv/ZcFJhh7ts8pcQ/7SeVYjp4AsSfrerZquCXK43Yp5OMujOeqjBXdGfO4XNs/4ufgioicgA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6497
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Add device tree, U-Boot dtsi and a defconfig for the Agilex5 E-Series
013B SoCDK (DK-A5E013BM16AEA). The board uses a 64 MB QSPI flash with
a different layout than the base SoCDK, so it needs its own DT and
defconfig rather than a DT overlay on the existing target.

Keep Linux-facing MMC essentials in the .dts and Cadence PHY timing in
the U-Boot dtsi, matching the base Agilex5 SoCDK split. Advertise
sd-uhs-sdr50 with 1.8 V signalling (sd_io_1v8_reg); leave SDR104 and
DDR50 to a separate UHS PHY timing series. Alias ethernet0 to the
enabled gmac2 port and use snps,dwxgmac-mdio for its MDIO child.
DK-A5E013BM16AEA populates a Micrel KSZ90x1 on gmac2, so the defconfig
disables PHY_MARVELL and enables PHY_MICREL/KSZ90X1.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
Changes in v2:
- Squash review follow-ups into the board-add commit
- Drop no-1-8-v; advertise sd-uhs-sdr50 only in -u-boot.dtsi
  (DK-A5E013BM16AEA supports 1.8 V switching). Leave SDR104 and
  DDR50 for a later series
- Follow base SoCDK MMC split (Linux essentials in .dts, Cadence
  timing in -u-boot.dtsi); /delete-property/ cap-mmc-highspeed
- Change gmac2 MDIO compatible to snps,dwxgmac-mdio
- Alias ethernet0 to enabled gmac2 only

Changes in v3:
- Taken over by Alif, Dinesh has left Altera
- Removed &binman { /delete-node/ kernel; } cleanup as this has been done
  at arch/arm/dts/socfpga_soc64_fit-u-boot.dtsi
- Updated Altera copyright year to 2026
- Add Alif as one of the Agilex5 board maintainers
- Commit message: Micrel KSZ90x1 on DK-A5E013BM16AEA gmac2
- &mmc: add status = "okay" in the Linux .dts
- QSPI: use mt25qu512a (schematic MT25QU512ABB8E12-0SIT)
- MAINTAINERS: keep F:\t path style
---
 arch/arm/dts/Makefile                         |   1 +
 .../socfpga_agilex5_socdk_013b-u-boot.dtsi    | 208 ++++++++++++++++++
 arch/arm/dts/socfpga_agilex5_socdk_013b.dts   | 154 +++++++++++++
 board/intel/agilex5-socdk/MAINTAINERS         |   4 +
 configs/socfpga_agilex5_013b_defconfig        |   7 +
 5 files changed, 374 insertions(+)
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
 create mode 100644 arch/arm/dts/socfpga_agilex5_socdk_013b.dts
 create mode 100644 configs/socfpga_agilex5_013b_defconfig

diff --git a/arch/arm/dts/Makefile b/arch/arm/dts/Makefile
index 22f10c8ecc5..a5ca896dc20 100644
--- a/arch/arm/dts/Makefile
+++ b/arch/arm/dts/Makefile
@@ -417,6 +417,7 @@ dtb-$(CONFIG_TARGET_THUNDERX_88XX) += thunderx-88xx.dtb
 
 dtb-$(CONFIG_ARCH_SOCFPGA) +=				\
 	socfpga_agilex5_socdk.dtb			\
+	socfpga_agilex5_socdk_013b.dtb			\
 	socfpga_agilex5_socdk_emmc.dtb		\
 	socfpga_arria5_secu1.dtb			\
 	socfpga_arria5_socdk.dtb			\
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi b/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
new file mode 100644
index 00000000000..9c2a48206c1
--- /dev/null
+++ b/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
@@ -0,0 +1,208 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * U-Boot additions for Agilex5 SocDK 013B
+ *
+ * Copyright (C) 2026 Altera Corporation <www.altera.com>
+ */
+
+#include "socfpga_agilex5-u-boot.dtsi"
+
+/{
+	aliases {
+		spi0 = &qspi;
+		freeze_br0 = &freeze_controller;
+	};
+
+	soc {
+		freeze_controller: freeze_controller@0x20000450 {
+			compatible = "altr,freeze-bridge-controller";
+			reg = <0x20000450 0x00000010>;
+			status = "disabled";
+		};
+	};
+
+	/*
+	 * Both Memory base address and size default info is retrieved from HW setting.
+	 * Reconfiguration / Overwrite these info can be done with examples below.
+	 *
+	 * When LPDDR ECC is enabled, the last 1/8 of the memory region must
+	 * be reserved for the Inline ECC buffer.
+	 *
+	 * Example for memory size with 2GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 8GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x1 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 32GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x7 0x80000000>;
+	 * };
+	 *
+	 * Example for memory size with 512GB:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x7 0x80000000>,
+	 *	      <0x88 0x00000000 0x78 0x00000000>;
+	 * };
+	 *
+	 * Example for memory size with 2GB with LPDDR Inline ECC ON:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x70000000>;
+	 * };
+	 *
+	 * Example for memory size with 8GB with LPDDR Inline ECC ON:
+	 * memory {
+	 *	reg = <0x0 0x80000000 0x0 0x80000000>,
+	 *	      <0x8 0x80000000 0x1 0x40000000>;
+	 * };
+	 */
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+		u-boot,spl-boot-order = &mmc,&flash0,"/memory";
+	};
+};
+
+&flash0 {
+	bootph-all;
+	/delete-property/ cdns,read-delay;
+};
+
+&i2c0 {
+	status = "okay";
+};
+
+&i2c1 {
+	status = "okay";
+};
+
+&i2c3 {
+	status = "okay";
+};
+
+&i3c0 {
+	bootph-all;
+};
+
+&i3c1 {
+	bootph-all;
+};
+
+&usbphy0 {
+	status = "okay";
+};
+
+&gpio1 {
+	portb: gpio-controller@0 {
+		bootph-all;
+	};
+};
+
+&sd_emmc_power {
+	bootph-all;
+};
+
+&sd_io_1v8_reg {
+	gpios = <&portb 3 GPIO_ACTIVE_HIGH>;
+	bootph-all;
+};
+
+&mmc {
+	status = "okay";
+
+	no-mmc;
+	/delete-property/ cap-mmc-highspeed;
+	disable-wp;
+	cap-sd-highspeed;
+	sd-uhs-sdr50;
+	vmmc-supply = <&sd_emmc_power>;
+	vqmmc-supply = <&sd_io_1v8_reg>;
+	max-frequency = <200000000>;
+	sdhci-caps = <0x00000000 0x0000c800>;
+	sdhci-caps-mask = <0x00002006 0x0000ff00>;
+
+	/* SD card default speed (DS) and UHS-I SDR12 mode timing configuration */
+	cdns,phy-dqs-timing-delay-sd-ds = <0x00780000>;
+	cdns,phy-gate-lpbk-ctrl-delay-sd-ds = <0x81a40040>;
+	cdns,phy-dll-slave-ctrl-sd-ds = <0x00a000fe>;
+	cdns,phy-dq-timing-delay-sd-ds = <0x28000001>;
+
+	/* SD card high speed and UHS-I SDR25 mode timing configuration */
+	cdns,phy-dqs-timing-delay-sd-hs = <0x780001>;
+	cdns,phy-gate-lpbk-ctrl-delay-sd-hs = <0x81a40040>;
+	cdns,phy-dq-timing-delay-sd-hs = <0x10000001>;
+	cdns,ctrl-hrs16-slave-ctrl-sd-hs = <0x101>;
+	cdns,ctrl-hrs07-timing-delay-sd-hs = <0xA0001>;
+
+	/* SD card UHS-I SDR50 mode timing configuration */
+	cdns,phy-dqs-timing-delay-emmc-sdr = <0x780004>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-sdr = <0x80a40040>;
+	cdns,phy-dll-slave-ctrl-emmc-sdr = <0x4000004>;
+	cdns,phy-dq-timing-delay-emmc-sdr = <0x38000001>;
+	cdns,ctrl-hrs09-timing-delay-emmc-sdr = <0xf1c1800c>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-sdr = <0x20000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-sdr = <0x101>;
+	cdns,ctrl-hrs07-timing-delay-emmc-sdr = <0x90005>;
+
+	bootph-all;
+};
+
+&qspi {
+	status = "okay";
+};
+
+&timer0 {
+	status = "okay";
+	bootph-all;
+};
+
+&timer1 {
+	status = "okay";
+	bootph-all;
+};
+
+&timer2 {
+	status = "okay";
+	bootph-all;
+};
+
+&timer3 {
+	status = "okay";
+	bootph-all;
+};
+
+&spi0 {
+	status = "okay";
+};
+
+&spi1 {
+	status = "okay";
+};
+
+&watchdog0 {
+	status = "okay";
+	bootph-all;
+};
+
+&watchdog1 {
+	status = "okay";
+};
+
+&watchdog2 {
+	status = "okay";
+};
+
+&watchdog3 {
+	status = "okay";
+};
+
+&watchdog4 {
+	status = "okay";
+};
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_013b.dts b/arch/arm/dts/socfpga_agilex5_socdk_013b.dts
new file mode 100644
index 00000000000..722e1d29fe3
--- /dev/null
+++ b/arch/arm/dts/socfpga_agilex5_socdk_013b.dts
@@ -0,0 +1,154 @@
+// SPDX-License-Identifier:     GPL-2.0
+/*
+ * Copyright (C) 2026 Altera Corporation <www.altera.com>
+ */
+
+#include "socfpga_agilex5.dtsi"
+
+/ {
+	model = "SoCFPGA Agilex5 013B SoCDK";
+
+	aliases {
+		serial0 = &uart0;
+		ethernet0 = &gmac2;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led0 {
+			label = "hps_led0";
+			gpios = <&porta 1 GPIO_ACTIVE_HIGH>;
+		};
+
+		led1 {
+			label = "hps_led1";
+			gpios = <&porta 12 GPIO_ACTIVE_HIGH>;
+		};
+
+	};
+
+	memory {
+		device_type = "memory";
+		/* We expect the bootloader to fill in the reg */
+		reg = <0 0 0 0>;
+	};
+};
+
+&gpio0 {
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
+&gmac2 {
+	status = "okay";
+	phy-mode = "rgmii-id";
+	phy-handle = <&emac2_phy0>;
+	max-frame-size = <9000>;
+	mdio0 {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		compatible = "snps,dwxgmac-mdio";
+		emac2_phy0: ethernet-phy@0 {
+			reg = <0>;
+			rxc-skew-ps = <0>;
+			rxdv-skew-ps = <0>;
+			rxd0-skew-ps = <0>;
+			rxd1-skew-ps = <0>;
+			rxd2-skew-ps = <0>;
+			rxd3-skew-ps = <0>;
+			txc-skew-ps = <0>;
+			txen-skew-ps = <60>;
+			txd0-skew-ps = <60>;
+			txd1-skew-ps = <60>;
+			txd2-skew-ps = <60>;
+			txd3-skew-ps = <60>;
+		};
+	};
+};
+
+&i3c0 {
+	status = "okay";
+};
+
+&i3c1 {
+	status = "okay";
+};
+
+&mmc {
+	status = "okay";
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+};
+
+&osc1 {
+	clock-frequency = <25000000>;
+};
+
+&qspi {
+	status = "okay";
+	cdns,fifo-depth = <0x400>;
+	flash0: flash@0 {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "mt25qu512a";
+		reg = <0>;
+		spi-max-frequency = <100000000>;
+		m25p,fast-read;
+		cdns,read-delay = <2>;
+		cdns,tshsl-ns = <50>;
+		cdns,tsd2d-ns = <50>;
+		cdns,tchsh-ns = <4>;
+		cdns,tslch-ns = <4>;
+		spi-tx-bus-width=<4>;
+		spi-rx-bus-width=<4>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+			rsu-handle = <&qspi_boot>;
+
+			qspi_boot: partition@0 {
+				label = "u-boot";
+				reg = <0x0 0x00c00000>;
+			};
+
+			root: partition@c00000 {
+				label = "root";
+				reg = <0x00c00000 0x03400000>;
+			};
+		};
+	};
+};
+
+&smmu {
+	status = "okay";
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&usb0 {
+	status = "okay";
+	disable-over-current;
+};
+
+&usb31 {
+	status = "okay";
+	dr_mode = "host";
+	maximum-speed = "high-speed";
+};
+
+&watchdog0 {
+	status = "okay";
+};
diff --git a/board/intel/agilex5-socdk/MAINTAINERS b/board/intel/agilex5-socdk/MAINTAINERS
index 4a52891e015..375ad233650 100644
--- a/board/intel/agilex5-socdk/MAINTAINERS
+++ b/board/intel/agilex5-socdk/MAINTAINERS
@@ -3,8 +3,12 @@ M:	Tien Fong Chee <tien.fong.chee@altera.com>
 M:	Teik Heng Chong <teik.heng.chong@intel.com>
 M:	Jit Loon Lim <jit.loon.lim@intel.com>
 M:	Dinesh Maniyam <dinesh.maniyam@altera.com>
+M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
 F:	board/intel/agilex5-socdk/
 F:	include/configs/socfpga_agilex5_socdk.h
 F:	configs/socfpga_agilex5_defconfig
+F:	configs/socfpga_agilex5_013b_defconfig
 F:	configs/socfpga_agilex5_nand2_defconfig
+F:	arch/arm/dts/socfpga_agilex5_socdk_013b.dts
+F:	arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
diff --git a/configs/socfpga_agilex5_013b_defconfig b/configs/socfpga_agilex5_013b_defconfig
new file mode 100644
index 00000000000..4aeaf6374e3
--- /dev/null
+++ b/configs/socfpga_agilex5_013b_defconfig
@@ -0,0 +1,7 @@
+#include <configs/socfpga_agilex5_defconfig>
+
+CONFIG_DEFAULT_DEVICE_TREE="socfpga_agilex5_socdk_013b"
+CONFIG_SYS_SPI_U_BOOT_OFFS=0x0a00000
+# CONFIG_PHY_MARVELL is not set
+CONFIG_PHY_MICREL=y
+CONFIG_PHY_MICREL_KSZ90X1=y
-- 
2.43.7

