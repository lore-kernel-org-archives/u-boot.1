Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BED3606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bWFsJjGg;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=p5JjWskU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4F0340566;
	Mon, 30 Nov 2026 06:16:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VfCp6EUi3-2W; Mon, 30 Nov 2026 06:16:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BEC74056B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019373;
	b=CyP5sxwk5Q9fJMtZ2sI8eKTnHGCyb3ELODYcYQk0wAQU/EcL6PkGv8vk2UkDwOWZleh4
	 U6e3DjEgObowR+hsw4ju6GDP1Eidrmw9OlkCwza+zLCw8kUmjEFQ1j6JX3IzRfBIL5ngp
	 9z85hZEbaHQlvewEE8aIFCT7ahnLXZNzrvCrWjnS6VQbZX1Wwxv4DtQ7NR3BCXAtoWqfw
	 jXHYg0YpgYdN3yGiLpe3j6OxaLxUQVckhA8W4QyeddMeIFjm87Ak1+L1eSgVGykxno8sJ
	 tnrxpaWR/bXIepKoNaQUnNXP3wpj33HZ46Mv4F6mzenwuaRgrLC1w64gJSrLis0R0FQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019373;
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
	bh=RAEgmn8vVNjqESyeuRnho0/D3W1NSVJrdA4qNvDTrjQ=;
	b=GzHHL6mKHYyWLDUz5vxIXLzDmpEbIJPiH409701IJ/6GuiJM1IB8VTZDN2LMCqBx2Q0X
	 REJBEvVN841+TV9EAonqcW+xDsTjVIw1iUnLrZMlGXmmQSFZKzOw1Fn1KvDTE77U5kt3x
	 uan5NDzw2y8MdOrCzEp5TAR3Ju4iLllqA42iNUfSDHr4t11SzIUZMIzRy5BxVXCbzTd+/
	 RTukuOk427i8awXwcX7dagz6EcfhZHAWYAv8bcNTgTZWQkArSzLw/BcCAMSPu5k/eUVVb
	 TBdGAXziAiLwB6LE6oiy3C0Qqyj/JyKj78NLBJ3UZTw2PN93HFgWeuQ3709CwRudUHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019373;
	bh=RAEgmn8vVNjqESyeuRnho0/D3W1NSVJrdA4qNvDTrjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bWFsJjGgj+gh3+ApHV/udMUVtlqMAbkMCHQXnv/j0qSIktypnsCmByWr9AMl7Bonm
	 coP1n/GA33xDSJ6dvBjUywe2tOoymKtpZd5xnbc72PBXO0wxq6EpRpCNl8E9Gk+ni7
	 vGqC3h/Ke3CUO7y65ARzw4wVFiWJqVHv6PJ6KeBceuQsKnfhpSFzq2VuFVpG017rsc
	 rYZw276x53hymVYsMB+VlNqURXfFHptSN3g94BWciBFcJYV+oENNcUD50iCDubFckH
	 LPteZmom3WqqnuU58VCEKNysQIe461vly6opSaNBSLrTgbUG5s65f++2gxObLoqd1m
	 POqOLsWj5ynlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3BEC74056B;
	Mon, 30 Nov 2026 06:16:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E048349D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:16:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D1CC280BCE
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:16:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qnc-RNv6J17V for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:16:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D8F98078C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=p5JjWskU
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0D8F98078C
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RAEgmn8vVNjqESyeuRnho0/D3W1NSVJrdA4qNvDTrjQ=;
 b=p5JjWskUYTCZzOdABufnc2aRCPn7TAw0ks5rJ0J9rTF2bA/R0NWCvpXKdcnNyKFQlgFjE+iRl1TvEPT0IC19z0b88vPgn1lW8Kau6gNMaUMGbQ7JiKZdoxR+1xfWnCrp1TX8f/IVF79gBQvSKipT33WAf10B13HNOlKGvFJjijc4V5qqwA6NzIzTR0yHy/kiQI08yi+ta3b3EjA49H/PRabNQKtrF3EfBDYB+niF0Fu3ZjZ/oY4ENX7MFIbRy/wSjIOG7FYGAJ8hK6YU3MOPfmaIbDdvlkbQx+INrjZ1fZ2AVBBrUGAl7z4XZVjYlJAUgS59j+s1WlQq1/jLHlhOrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU6PR04MB11086.eurprd04.prod.outlook.com (2603:10a6:10:5c0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:16:04 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:16:04 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Fabio Estevam <festevam@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: Re: [PATCH next] arm64: dts: imx8mp-icore-mx8mp-edimm2.2: merge
 reg_usdhc2_vmmc nodes
Date: Mon, 30 Nov 2026 14:12:52 +0800
Message-ID: <20261130061253.110382-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261129122200.2496973-1-dario.binacchi@amarulasolutions.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0008.apcprd04.prod.outlook.com
 (2603:1096:4:197::20) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU6PR04MB11086:EE_
X-MS-Office365-Filtering-Correlation-Id: 13174f00-0009-46a5-d4a5-08df4ea96990
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|5023799004|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: rZrzb6rkN80b70/MmT6KAJLgU9YYNu2R9A+zg96UxTKfV8JOGv/LFBt7P8yBoA2NapTlA5eD/WhOI0GFw576lgF2ViA8cURFOunoJnDIHgC3Bj62wQ2ZIqV3f73YbpSv+VemnLZjphdtkeN/4oVwKpdBGoPcz7trmm82z6eO643N/OcWhrzXGfcDE1GB0eGMfwqsPqD/ooXyEI5q8Hvyt+bBPHwLM+Mu04v1CEMGxf9hPW3kxU33hAuLu4g6t4ZuwbGVXtG7YY+gqXiF/5cvR8Uc2j1GivLTmiOVFq8GjBCrw0EQVXQV+IGJdo7qauHKB1B2BJHkBJ26PPyRrqbyQgU8VBO7wTLW7t1ljRPNREtYhdg21n+n5OlYBspBKDl+XFn02AoQrVmA62g/VCLGPPXvEmc+33kVtbxBxKn2ob/WSyyvEQHLztXccWKOjohwIIddc8hNy+HIjCL59ePYRGISo0TUuduNnVJZf4VegdyWeBssgRv1yE4C5z7vFzmsboOwbn26LsBJsBdPUCEh8Xcit16DclKFjMj1lzbSJjtV7pskGAkQOohWTP1ZsqP/lSSOO7G9PeqsTyAOb9t61TdqiBtMthEaHKbwfpD5trD5ztpFU3eeEVWH1iwf0YJfkCkiJpbWqYVnv6SnrCFHof/qmZkzZxejLHnI34CH/Sw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?vI5MkfvFlGARJACvj2g4ENMf07oqy+awe0lNs0kgW9gz4DqKzUtWw4lZZOGC?=
 =?us-ascii?Q?ZvW+BzpRihPICNg+7jRPe2NlSJToREg1FwwRi8yKUcMHk0NkrKF5SEhtUbM+?=
 =?us-ascii?Q?v8kGBJfH9uih4lXj35mUcC8yYxFSgbVDoxR/Y+8GQyQhD12p32rjg+kFv4PP?=
 =?us-ascii?Q?hOdYpaO//ZEnpq97O0uEwK+RqH8DOu+WrJ5wNjrIbh6JUxb6oHo2xGmfUzdO?=
 =?us-ascii?Q?NbFkJv84plAKqSlhxo8nP47e+m0h4s+R1Nq4F//D9I1yr5lQLPbWEFJ+EP7H?=
 =?us-ascii?Q?mM6kbGmC8F9iSna1wC8e3+JL564Td512S7JsIkMBCHX8/mD3QHHNVrFbo2hZ?=
 =?us-ascii?Q?mP+oWDfpFZB8IsS44dzqOaDdQxbM3W94RzYighHS013xt0Zw+Awagk6ZNsL3?=
 =?us-ascii?Q?Crt0mJCbCHeBG7COfwKudu5h0MU5kFF/r5ysS7SFsQkSDipl7+aTsg4xwaS6?=
 =?us-ascii?Q?5o7lxAb2CYaPgJHXHOf8yrar+MTAVR9YxAUMZbiijyzsZKnUHqRfYv/6bR0T?=
 =?us-ascii?Q?qSVecKZUuHY6JLoxNHSUEZApSCYJzK8yYtCEtfM2Ujc1GrfJbgTWX0fSRBhn?=
 =?us-ascii?Q?hZg8v8mKqBFY9eJ/cXB1edAR2KBI0iNHbq6xFQhKBd+Am5by6Ntumsj0z4p1?=
 =?us-ascii?Q?1MU2KzHTycFOMEH2f/NrNzleW2dHqTsHDeapb2CrCiECKObkPsS0+/vKj+Rb?=
 =?us-ascii?Q?Y5sxbBbHX2FyD4wi6BlFtms43Lgrd9qygYm43Rpc1J6SQdm2dG0c+f2mzWcA?=
 =?us-ascii?Q?uoUizgXGRSD9/5D/goH+tudo9ixGYLTz87Wa4me00ErJY45EL06GHJ3HjVk4?=
 =?us-ascii?Q?1EwitN0maUIduCrN7xBopSWDFwLYmL/YkAiay9BRei+SmD6wUS6Ozld7vbLL?=
 =?us-ascii?Q?lKRx2mnMVID1GK/QUrRYJWhClNwKCV6GDbJQ9k8OD1ZQHR5Vy7EvuN0hAaNo?=
 =?us-ascii?Q?FiEIMuN+9KI33H6aSFIcUwiAd2TT+JSW1whzQOgZ75iomzuMcz6EJ81DluY2?=
 =?us-ascii?Q?VNbeXyIyflz2lhR32kH2VAURsBxlb/F5K2+PBmZbvYcEViu4xHWJAGXQLXr+?=
 =?us-ascii?Q?C/Mp4/QNrOE2gIkqhISzSzNTCjX/UU0/pXWD2YFdcwXVF8nG6/TzZuDP6+Gh?=
 =?us-ascii?Q?G1Jjx/FFfkp13EBlwunGC9i159ZLErFNEtFGig1DscsXXUhtJ3PEYCw4pEOj?=
 =?us-ascii?Q?ItO5j5iT8H9/ExxBCvCcAmpiOquEmxlzMMK6a0zxUUGoCn5nADOnjxWD9KBQ?=
 =?us-ascii?Q?1MUVVaFnYHrkOtDMTGBx32iJcdHK9OipBedtVlrobMUL6981iaxC09HzZjOe?=
 =?us-ascii?Q?Gbx0FykTY4BuaPfToSQgOHPwXrccwgdd0dBoyuwvZ9w3etXWHnZ73YQzSKUF?=
 =?us-ascii?Q?lSCvEgVrvnYI+blRUEm7AgxaNXk9rIbun+p4mrUM5Ciqk/8UXxecW/0l/bev?=
 =?us-ascii?Q?21qevJjyTuGtolDlT+2ru+UcgXSZ850ZijzeHWHcZOGuR4fxNzmCmqmi9BzJ?=
 =?us-ascii?Q?K6xj2s1C3gLReSV095fh8pjinjxKegOVTTL/yuRRE7+Qq1EHTTcBTa5EAFun?=
 =?us-ascii?Q?7HtkqOvtQ/R/Durh1CiJrpN8Ynv9H5E8pzcFgBh56hqB3LEwk7eOFk1IELPD?=
 =?us-ascii?Q?FaG4b8uIC57xXjg9SSg2lGwHmGe0kPPPLcoI/M+gWVy192LqIVA9bVPVc8yc?=
 =?us-ascii?Q?yHBU43zbjlkD0M+49hdfwU+it1phvmOkAQcah2+8BRqJpmzOcHvtDlUUlJkb?=
 =?us-ascii?Q?mPdz2EgdYKWL1y2FQSywxvpkRf8sI4ZlqpEawvpCC8zJ8Cdjx647?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13174f00-0009-46a5-d4a5-08df4ea96990
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:16:03.9323 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XkrjqMbetBtYt/jZ2tzG0j1a/a2Dq21NKsiIVen+YJEEJGRSHByT+cHK6WzOZzZpJrGgBVDriHSKQqXwzQzXaV1xdj7dcuFRAc9sp7KWF5Lzwj31CUNi2d7wig32Tg7a
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11086
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 13:21:54 +0100 Dario Binacchi <dario.binacchi@amarulasolutions.com> wrote:

> Merge the two consecutive reg_usdhc2_vmmc nodes into one and fix a
> typo in the copyright notice. No functional change.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> ---
> 
>  arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi b/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
> index 13e1070c28e9..664bb1e94a06 100644
> --- a/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
> +++ b/arch/arm/dts/imx8mp-icore-mx8mp-edimm2.2-u-boot.dtsi
> @@ -1,7 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  /*
>   * Copyright 2019 NXP
> - * Copyright (c) 2020 Amarula Solutons(India)
> + * Copyright (c) 2020 Amarula Solutions(India)
>   */
>  
>  #include "imx8mp-u-boot.dtsi"
> @@ -14,12 +14,9 @@
>  	};
>  };
>  
> -&reg_usdhc2_vmmc {
> -	u-boot,off-on-delay-us = <20000>;
> -};
> -
>  &reg_usdhc2_vmmc {
>  	bootph-pre-ram;
> +	u-boot,off-on-delay-us = <20000>;

You could use "off-on-delay-us"

Regards
Peng
