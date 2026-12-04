Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CF5606A33E
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Dcyr2aSr;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Bfm4UAQk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D0DA61C4C;
	Fri,  4 Dec 2026 16:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OqqNLwqutIsF; Fri,  4 Dec 2026 16:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBDDB61B84
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400157;
	b=LC3oCbFD9RwmRWflHL66YeseG1MNHBkk8Ju9/ScGBf4VCj262JKfWpEPFtNv1y57z9J+
	 YJJWumvyrpdQLPJF8P6e1lFlL+QG4RiLwlaEK+A4qmWgJNTYRgbMETSk3aFyGjrp24TuP
	 /MZmfLyv6HrBFgm5OpxLnb7PMMG+WsopBLWNi7g+YolYbNkyMPqNKG37RhZ8limN/OYr0
	 QBV3RxH0eu/YAecngf8IGIZiQJbQcFctfoiF22RUd6o/y4VHLE9HV7gBJaVy5Jp1FTs+z
	 oHHR8gBXfhjYlAWNbQUR97l6/rVDO60gSsCVCBREDWwF6t8CzZ7zcLwlvoorpgZKG7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jqbhE7W6680Wqd1ivE0qngMFBiSWMnafIAjD6vcVKW0=;
	b=DEZZ9xqKw4f9iIaitQ4Dlh8Q/NY4KCQBKbi1uLHV/WV0d6LFF25Ni2qutXkI+9URswy3
	 ZpX0zgWieD4XHG8X1t+a4a5Jr30sNKz2Ntru5ER+IpJmMGzruP7T3UEpkhId+10026xar
	 3KnD1tBcHBVF78U/ChVpI4mFUTy3EeQ+PBWnA2HGUH7JBTP1UxAGEfRNVCnrUegMt/iyD
	 NbsWCMidlSCc/fy8ICb3y+x9hsHyQtDQXXQfcjHpG2Ir4JZLKrg85XW5uazh5ajj3vpnJ
	 rSBo5TUNn2nQDIUGtK4d92FFvS1z7CliZqut1E1RjoCT/VtTFgre6zaswtKSotF+oOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400157;
	bh=jqbhE7W6680Wqd1ivE0qngMFBiSWMnafIAjD6vcVKW0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Dcyr2aSr0xR6ohKbqgjzjSWhSbIduckfcxHoH6asF1+AbeO/09LNB7o4VEps8Xo8S
	 GujZMqOXILmOYfajOizfAhLGxQYHsX+6cUxXFBJfzZZnUoC9we0eiZZRzBkk6LLQEj
	 idL0ioQice7Ji2stgSQuWRXTAx3aACqZ7Lf+hUrSF/YgnUtAQ6K2txVo54slrUIKQ4
	 Nq746ro7G9pNpWTpkbZagj6K0UUAPR9loaVmw8Ttew4gNWovwuTDgBXa6xFK9OG1kM
	 RJwW546uQIDC7NfRlpF2ZcoavugboWU4fzY4O8+O6ZNu/GDF2VUuvAzd3NJGlQzLgM
	 sSXgHVjt3iOtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBDDB61B84;
	Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D2E7932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0F54040EBD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bfhtGMY_2lKh for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D01940DD2
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Bfm4UAQk
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D01940DD2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jqbhE7W6680Wqd1ivE0qngMFBiSWMnafIAjD6vcVKW0=;
 b=Bfm4UAQkxfkIQlEuwY4YsjKkqi8h+dhZ/YdYKLu0pE6klmIgLO23QVUb4D2fvGpxcI8Fcvf/L7OMIoCgZBmagrjjqURvM/nOs5pSdh9MWAUhqcpVSkDMdYvZX35dwDlGf5Fmw/9V5dufIsULIZwnSJM3aRx83TTg9cERForWpXcxShBU3XnzODOVU7Qkz7Bxuqy9N0Tc86ipXld0Bl7OQ0bnAWBNpMEKgFhpSKTqJv/TcktnhK60h54VHIQilV1/jETByW+H1a9JuBiiKEkrVfqjgcost+jIyXAbm5uiF2Pg5M8RlDpdtr9no6YZlGojrJnhgkuHDXb3YwmOOTIq8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by DB8PR04MB7066.eurprd04.prod.outlook.com
 (2603:10a6:10:12e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:02:27 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:02:27 +0000
From: marouene.boubakri@oss.nxp.com
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v4 0/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
Date: Fri,  4 Dec 2026 17:16:26 +0100
Message-Id: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4PR10CA0008.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::10) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|DB8PR04MB7066:EE_
X-MS-Office365-Filtering-Correlation-Id: bcc866b3-421b-41cc-52fb-08df521ffe1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|19092799006|18002099003|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: j2DemdqD4G6tkm2XyZ3WpcI/p7zGylE/1htHmdgP2/i4N1W2XvNQq/YAd3ig/Mu5zO0OM6u2jym2ETqj5TZxUjKm7tFYd2x/aTRlxf6Cl+1MLk5C7ETlZqBWRfzmEwYy1na7In3wodMB/EWwqPpaoGz4j9HDyz4otWgZMqe9sfGKEzPzMxiIO/tUYw8BSW1+UhS6Q/DCZQSJcbi2dJWmFxw9Jh7dvWUlAX70mDIIOAkYJAu9n+w0Hkm3yo/U+V9LMfR9a3lBCM+xoXLyq6iWt4hQTxvJh+CohI7TVLuEzrQaa01j9VhThT90R1WIGPHUphxVRkHfdZiz3O1TW9wLeWsClTwDwfOLAGoSIacD9onMI7+WlPth81IRJndQl2MMhsp0e4IiLaXaO61eVoL2Zi5ayjWrurBR6JVNqQIIxBxuWlGgPlIkf1GYzVAlMh4c3YFvaq8xuOhK4vU2nSHZM+PjJLUsvI3xj4QYhkrtMjIEsJpfadf7BPCLNUM7+0JbyVhXri/K2DDeD3L7DOB9XeKSXT56qRztNGqx0VmpWr0cnWenOce6QV/sPksO1OlL40NwA0gmR+vjpCz+rcazYhRwCg00KNvrVDQKUCVfHnWGrTc/59EOYLemeyhgRPQ0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11203.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(18002099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IEFq/2oRMvftqUZirYR8L+SGQ0Jz2ByV7QdBAH1MwVFgh1psomLYVA7oWYAl?=
 =?us-ascii?Q?SXLaz17+REP0OJYzPKEZhEi2Ss9IinuCEGEJuRrC2nilVpeBaA41iO4kSkOY?=
 =?us-ascii?Q?0tS9CM+k4WIH0jtSPPBh8ixN74Kph4wuUwuOahINkdFOgD0VwK6EhCUzc2uO?=
 =?us-ascii?Q?uBiS4faGPQVpN17ohJ6fn9GT8kS9+3z03p7ap0n8h22G43AiYSG5oI3pEC5y?=
 =?us-ascii?Q?l78YOy73gMPp2cIULOL6WTsNo3W5tIi67cDdF2Lg1HIlaFfcTwXC5f2P1/ES?=
 =?us-ascii?Q?CzvVQiS6z0bEL6wv/iVhdvKuVQfnK8brCOhckZeUGrxw9X6GItfKWrNcCR7s?=
 =?us-ascii?Q?P+4/Cx/RLxw44PCsDIDo11/sUam8GrjWpSm7wy9rZJkjnG2fkSMmTfusGUp7?=
 =?us-ascii?Q?jCsM4HH9xiMHQUjOvHwKIvetbjda7VrYhIbZJLj5sAW+k0E3a3j/1ZclsuFD?=
 =?us-ascii?Q?V3ey6d/soJE5OsPBK21lYJsUpjFoCObK6S0335HYprNaxWhvLcHwR6QiacFj?=
 =?us-ascii?Q?O2d4wAegd35T+MFkkvrcLxLsdNu1fSxNgd6/nSE1N3cHLL+spptz2sK1sgmA?=
 =?us-ascii?Q?O7VP38v8UH89xKQptcrcVgI77EQM+s7jA+5kkRLrjrtKfWWZI2Ekggo3j8HE?=
 =?us-ascii?Q?5Z1eNaWcqp/Y83Z5bG3oHKQmwYBc2pRCpUpq3s52xT4V985K5CH0L1Mr1qdK?=
 =?us-ascii?Q?nZo1BEv1dpndC87W7AVUJkr84rtHGNM8xqsyenR9i7kcckDPl3uWbZ7IFxGx?=
 =?us-ascii?Q?wMiGMV/5IcqHDckFh/rxNsI/Ok43wJO1/04AdKx17V2krOWfq+RcpPObsAdN?=
 =?us-ascii?Q?UW5O3tnd4Z8Rdlea6GvBmeYfkOBGfc/Y/bAfj2NP2rJ2xvrhiJTa2K7w3EHW?=
 =?us-ascii?Q?ZbF6JXv78MyYStgrpPMAP10q4xRLnm2zPBIfNT9vKevQJpYuwR42reEbFnVB?=
 =?us-ascii?Q?8rjuGgNmrPRzNG2Uu0yKmjWGnQTWU3D/KScex/rDQaZBoK0oZ3mP8pyVtxFy?=
 =?us-ascii?Q?y4MYVny73eQCuok9LIuAl4eUMMRXa3Hy5B3E7B6ibhLX0yZ7gXHO/FWCEpGZ?=
 =?us-ascii?Q?dfHTpbmy5qW5VmxUc9B2colWv36pCD504cBNLIVYvtwLDR3wgA/p6HqfD9/e?=
 =?us-ascii?Q?OItMGfOyZPtEKDQvJ91xLQl/wB7jDOGecqj8C3L7wfFVzaxWrKXqTDm3fJeY?=
 =?us-ascii?Q?MQyTDNTQeVfIyph2LHhf6uMluc/jmkCbOZfbziXfaqI/2GnyFU2zxfX+gsZK?=
 =?us-ascii?Q?5HL6f+G+/AMioQimpKlAyTT+M7hxouu38KmgUoTF6/pIjxOOf2dJvzW+wxUp?=
 =?us-ascii?Q?fAA/TQrll/JEnxA/GEwnuFPB016tlt+5J0VmzMPrL7x8MdQNd3+c3hF4a47S?=
 =?us-ascii?Q?+0ffSAFuORaxwgNSeWseGldBwEyEqYseo4yzhSCam+QDCUZTufq/O7l6vs/C?=
 =?us-ascii?Q?yHrO0KvQKNps5izor16+VrKtb133+c3lkA2ipF8Kkz+m9W15tRREZig5SoCc?=
 =?us-ascii?Q?XVa83tS8G+yOlAjCT7Za16WT9rUA35Eft6oj5SKWcJs6/GnHouaN/Dev2vjn?=
 =?us-ascii?Q?OxvCsb5SbNrUyceE5i7g6SA6aOpWay24iSVLmnSZgmDdFHeMjmETF0jJfC9I?=
 =?us-ascii?Q?Bgv2amkb/mvgjFMyUd5rNNW2ZSYJrLgTwxRPhc30ccFOyWUJPsK5v6OzjnTV?=
 =?us-ascii?Q?SggoBhE/1cUlYCVz5Ps5pXGObULtuuI4TACAR6T0KWQAPuUxHBC0g0WtpS4o?=
 =?us-ascii?Q?XLsB9EUYmI6NRp4EZeieSlRQHHXussgy3vJonR7Zsbca26Q05mPj+xKNKXTW?=
X-MS-Exchange-AntiSpam-MessageData-1: FjpBctadNILxmg==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcc866b3-421b-41cc-52fb-08df521ffe1c
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:02:27.5292 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p23cfec8THu+MokdH6YrpJazF9tTWQ2DBZyH/0WJyjOPXkXTdZFx+lJHMigMQW/BNaw8iPnicp0lkWifA6SZs4RA0+XTdTI/Cr0+sDYpPl358gtygeGGwh7KD17qlQ7H4SXR3lz9aCcA2Zt4VIFXJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7066
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
built around the CVA6 core (https://github.com/openhwgroup/cva6,
corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.

Both configurations of the core built for this board are covered: the
64-bit cv64a6 (rv64imafdc, Sv39, 1 GiB) and the 32-bit cv32a6 (rv32ima,
Sv32, 128 MiB). The SoC description is shared in a dtsi and the two
board .dts files only carry the core specific properties.

As for the QEMU and OpenPiton boards, each core gets two defconfigs. The
*_spl_defconfig variants use the standard RISC-V boot flow: the CVA6
boot ROM copies the first SD card partition to DRAM and jumps to the
U-Boot SPL, which runs in M-mode, loads u-boot.itb from a FAT partition
and hands over to OpenSBI fw_dynamic carried in the FIT, which starts
U-Boot proper in S-mode. The plain *_defconfig variants build U-Boot
proper alone, to be embedded in OpenSBI fw_payload placed in the first
partition, which is how the OpenHW Group CVA6 SDK boots the board today.
No change to the generic RISC-V code is needed.

Patch 1 adds the device trees, the board support and the defconfigs,
patch 2 the documentation.

The device trees follow the ones under review for Linux [1], where the
vendor prefix and the CPU, CLINT and PLIC compatibles have been acked by
Conor Dooley. Once they are merged there, the board can switch to
dts/upstream.

The series is based on u-boot/next, where the two cv64a6 configurations
are build tested. The cv64a6 SPL configuration was tested on the
Genesys 2 with v4 of the series applied to U-Boot 2026.10, built through
Buildroot with USE_BOOTCOMMAND enabled, which 2026.10 needs for the
default boot command, and the EFI loader disabled: the SPL loads
u-boot.itb from the SD card, OpenSBI v1.9 starts U-Boot proper, and
U-Boot boots Linux 7.3 through extlinux without user intervention.
OpenSBI v1.9 built with GCC 13.3 needed a fix for a stack corruption in
ariane_early_init(), which is not upstream yet. The cv32a6
configurations were build tested with v1 only; the 32-bit OpenSBI
command added to the documentation was checked to build fw_dynamic.bin
with OpenSBI v1.9.

[1] https://lore.kernel.org/r/20261102141727.640769-1-marouene.boubakri@oss.nxp.com

Changes in v4:
- Rebase on u-boot/next
- Patch 1: drop riscv,max-priority from the PLIC node, which nothing
  reads in U-Boot or OpenSBI and which the Linux device tree does not
  have (Raymond)
- Patch 1: drop the board_fit_config_name_match() override, so that the
  common code selects the default configuration of the FIT (Raymond)
- Patch 1: drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is
  not implemented for RISC-V (Raymond)
- Patch 2: add the command that builds the 32-bit OpenSBI
  fw_dynamic.bin for the cv32a6 SPL variant (Raymond)
- Patch 2: add Raymond's Reviewed-by
- Link to v3: https://lore.kernel.org/u-boot/20261129014817.986989-1-marouene.boubakri@oss.nxp.com/

Changes in v3:
- Rebase on u-boot/next
- Patch 1: enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no
  default boot command, so U-Boot proper stopped at its prompt; it now
  runs "bootflow scan" and boots through extlinux by itself
- Patch 2: replace the example log of the Booting section by one
  captured on the board and document that OpenSBI does not print its
  banner by default
- Link to v2: https://lore.kernel.org/u-boot/20261126173454.978816-1-marouene.boubakri@oss.nxp.com/

Changes in v2:
- Rebase on u-boot/next
- Patch 1: sync the device trees with v2 of the Linux series: version
  the board compatibles after the CVA6 release the bitstream is built
  from (openhwgroup,cv{32,64}a6-genesys2-v5.3.0,
  openhwgroup,cva6-apu-v5.3.0), replace clock-frequency in the cpu node
  by a clocks property and document that the 50 MHz clock is the output
  of an MMCM without a register interface
- Link to v1: https://lore.kernel.org/u-boot/20261102135820.640652-1-marouene.boubakri@oss.nxp.com/

Marouene Boubakri (2):
  riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2 board support
  doc: board: add OpenHW Group CVA6 APU on Digilent Genesys 2

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 ++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 ++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 +++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 +++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 168 +++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 ++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  18 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  24 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  17 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  23 +++
 doc/board/index.rst                           |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst       | 193 ++++++++++++++++++
 doc/board/openhwgroup/index.rst               |   9 +
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 23 files changed, 744 insertions(+)
 create mode 100644 arch/riscv/cpu/cva6/Kconfig
 create mode 100644 arch/riscv/cpu/cva6/Makefile
 create mode 100644 arch/riscv/cpu/cva6/dram.c
 create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
 create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
 create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
 create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
 create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h

-- 
2.43.0

