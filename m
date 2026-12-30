Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE46606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yR6S9hIk;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=Ah1gL69a
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE59D80C11;
	Wed, 30 Dec 2026 13:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkQUutM1JDMX; Wed, 30 Dec 2026 13:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 96BAB80C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638531;
	b=CnRbTD20Rx49rdLifURSKl9xv0Z5E/F5swPmrDzz0MAAhoMNUHggf2beheW5bk9uKjBr
	 GVQxGZ3OVKxYlyciyWsB2PWvsY74d8uL4auzQm5MotjNtcAs7lr3E0jYnTfAvwVo64mGU
	 nYpMlCNTn8uXPV/1XRQ9NuXd/8y2+4/Pv8x1QkfLPsZBZpB/ltcYIDIqfhtq39a3WPXWI
	 v0vC6OMO3YFYgXwUMgzqD9aobj4vMZvIRyIdfe/Qw2vVlO35ninlN41hyXJ6v4jDzzapW
	 GgW5+jhIVzJvX7D9HNS+WeOiUaXAyL9I7LosaWjaB27ZrCsFojPqa9B5n/oyX279Ppg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=G3QC90bMtNH2AqKXfujDbrWg9/xOdT4QbVjEA37zuXQ=;
	b=KfKstarm+DE3QwGlt2FME32eMvzYs4snj31TFkwYXMWfdd0cK15uG4Z00nVjFHrDlMdl
	 6ot49kYI8xGjB1d3Uajww6Bxs76daw5AzCumS4CrWnBMxCU79rXa2u+9+ox7Xl7dSL0Qz
	 yYL/KqoKQ0mGXWVNLoIaeIRzzzNNDhwJsKSNCrSB13WluN+3GtyZxfkppMIMA/D35pTys
	 /prSNOhTX76rl+ml4YX71Fu0lUiZL3uFzyqMthI6Fmf7JR/U9SIbgAMukCEaeTAbIclqu
	 khRmE1FodFmKMFRrdHKCo6PdsjiOs/UtYW3H/HSuxp8FMfOI8zR+Dy5upvkDjEtbcQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638531;
	bh=G3QC90bMtNH2AqKXfujDbrWg9/xOdT4QbVjEA37zuXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yR6S9hIkuKCKGC6vSXS9buQ6OQXoR+SnutnBAkngHiAkVTLrwWdpF3mAvhfF6y83m
	 XiIvOHgW0XC/mCWaiwTcwtYQ2doXGY4kDex4aCgxIO49qEHD8o7A1rh6QBREqIPdzC
	 WXbr+tGg1q38p5od/u9sEENGf/WlwfzSBtlMRW71xD4mkTGFSxJYl4QbHCSTAq7TkW
	 M2462dbqxOJnx7Pl5TCE1qaXgnOtIKHX4A5Ohev7v7Hz6zBCuE0E3uNVda4HeyaQWu
	 dca/uE4VdQ3MqPm1KwL5oBaJtqLO4qoU7eTH5DfWFWt5ea6oD3vDY6onW3P6++FiSm
	 EwOrzoLSwIs3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96BAB80C0B;
	Wed, 30 Dec 2026 13:48:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AF54BDB4
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A127C403F0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NjxMiKm08cuu for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 07:28:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 62BBA40301
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=tze.yee.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=Ah1gL69a
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 62BBA40301
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 07:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G3QC90bMtNH2AqKXfujDbrWg9/xOdT4QbVjEA37zuXQ=;
 b=Ah1gL69aPcJwTIzmZ+ubZViuks/b44Qs4P+8hVYNhxBa1smt2EKglEYXiH46kxqG5OUlCsEVd1cnDH+sgPNaadkt9i2DSGgWhbWicPEn2wxr9mPs73QzCGQ550mR+GSnaoYafbUIBSBmIUjqQRRlyri2W1B2AYNObtHtiTpPy6UJDPdltuTNlMwMhdGSqnBWSE6hBNosTqr14Ue8vuZzbtPnGwDack5obaFK/+PlG+QkaNaRhGYKvFgs4g5vo/eV72M82eY1ZwQSGBN0RKuA1QHQG8JsWvJ3UlsEk7aIGJGTF2O5W/y1IIigQ4IkXvU73FmOBrYZnVgDR/itxhlUMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by BL1PR03MB6117.namprd03.prod.outlook.com (2603:10b6:208:308::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 07:28:35 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:28:35 +0000
From: tze.yee.ng@altera.com
To: u-boot@lists.denx.de
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 u-boot@lists.u-boot-project.org, chen.huei.lok@altera.com,
 alif.zakuan.yuslaimi@altera.com, boon.khai.ng@altera.com,
 kok.kiang.hea@altera.com
Subject: [PATCH v3 4/4] arm: dts: socfpga: agilex5: add SD/eMMC UHS PHY timing
Date: Wed, 30 Dec 2026 15:28:10 +0800
Message-Id: <20261230072810.2360280-5-tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20261230072810.2360280-1-tze.yee.ng@altera.com>
References: <20261111085056.15418-1-tze.yee.ng@altera.com>
 <20261230072810.2360280-1-tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|BL1PR03MB6117:EE_
X-MS-Office365-Filtering-Correlation-Id: c5576861-da45-4fc7-c42b-08df6646838d
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261223233116899003|11063799006|56012099006|4143699003|6133799003|3023799007|55112099003|18002099003|22082099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZzWPZS84RcnH0MbLEARSmiIKeMek/RRj8vuD4P+r0c7ANVetf8B58w+XcLS1W4jxXjfhPFHcdBgUYihnFPGGVoPoppdCPNQNhMvhXyWErwV+nlu63REtKdK1BlhbVpgcBBWg08579OnWFBIIbaQAs3YHob/Fiw+LrhC8bmGib1StE3f+qI2EJDBJUvBdsuukTuqnjV1uftblS5oQZ4/ETv7Kr2P3F2pTMSewD7jA9PH+pfoiI60q/M/tbWrHnIxP/zdURYX8SgCPrY+6w+OVqH7x7U5GPUbReKvESxxM7FVkKZ2Vs7p4Bb//Cbt+DUpjM3NJ0jrHNCQEvaCOO3dhyXfQprX6dMfMva4tVWA2vXxmFKpjygB6VyD4wE1S9CkEl3ulABLGR93cVLxI25gmlnV3TYo+8PJxm0IBKoPELuJpuddII2NEkmsj4FiUxRoKYYwKNQ70snatXpMS67kNowu5zvEcaUEpflW2arVSeNVeL8PWWVytq01sCzQxg5Q6AlBptFPNCU7+8P2yH3ha5GpUoOlGz/wjnlRPr7lv1PHZX3XCgCAnZtd9iWznY54YmzJSY6kwRgMe7TG+aMXWXXD6eNpnGC4jtGYzhbsyu3/c5GmvEt00MowBM0IrhAej/6DgXg7jPiawc8bDolABj4KsWEKSf0iI3b16lkWxYhQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR03MB5950.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261223233116899003)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(55112099003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5uykNvjmIJZBXorUeS9lgx3IGb8kDajAbTzPji5I65BJtjqtghhtJtOtOKXG?=
 =?us-ascii?Q?j5RPgqhu/VaM7hEcJMCcAMldliJwHFFj3iPQ/TkWt2JvF0W2llLvTVRJDuJN?=
 =?us-ascii?Q?KX1RPNUfcoLnuRaBUJozdpJ1w7cOXfi81JUANNv+J5BpbiDYZSU4INso3fB9?=
 =?us-ascii?Q?T4Lq2g3SRc/cswX9OP6Zk2mRPXPTUaAhNw029IBUIHw41oJdbkGneDMnxBbI?=
 =?us-ascii?Q?FIGzFyqtUuWcdfF9OmMM+Jy7LGoXj8thlFrmrol5sQIzRI5OH3VDq7PhyY5x?=
 =?us-ascii?Q?E5UjjlG6zeX/5OYcGGX29q4AH3r9mAFWtE9o/rxA0XGIUui2yUqsmDEgW7De?=
 =?us-ascii?Q?jfQAE1Qjo1F8s6Acr/oEmt7oLd08sGc6NemouI2T42cZsSf3gXTFKpqTmcvI?=
 =?us-ascii?Q?mWlSBogL2Xqv4Y6kfnb9R4mxncAY8mnR+mMMajqwfwqUzMJmrnmw89+JWWUT?=
 =?us-ascii?Q?e2mqLQKZWGQmIAw16QOKSF/N/nF0SLHaXMipA+GljMYdLFBMhTBH6dh0qRfU?=
 =?us-ascii?Q?VIWqahQZfQ046PU6DSNMURIuvMLOYte2juHdprZ3EswbqN++XtfVU5TEJ0du?=
 =?us-ascii?Q?dlL3qhAdIth3O/0Eph2HMiuX51iI/oieyxsAoHfDCan/HJZ8iPp4GQppOBLP?=
 =?us-ascii?Q?IfA1CuvMkHr0crp0MVx5A5H4Na5v+SN5T4ykCkdRRjUr0Pyc7rSHFfgWSv2S?=
 =?us-ascii?Q?Is6RXtpbt8W9lUrmjG8bLRZV1Ows4J3TY4eKapZY1tvVdzjaQwXp2Gaqwdam?=
 =?us-ascii?Q?HT/VKnXNwZUZdFCct7/x2iKht6xfI6z6AGQQ9/SUujMugCZZc1FFYPGDj9Z5?=
 =?us-ascii?Q?t15Rq/paT3ZsVcvmpErSqZT27yFVWkINY13lLWb+m9xAiHEfNwpfa1rB/GiX?=
 =?us-ascii?Q?eBdgHGslI9eytaPEU/p93VL/mrj6bylVoMZLfAfGxOL+EAClV8bxxpsAU+x1?=
 =?us-ascii?Q?BS0gTahp9LD78ZTMNjS/XgsIevLS6MUPgS12dtBHcCm5HXgCcrDJkh/rgYMs?=
 =?us-ascii?Q?TDdS4Lb0GaQyPaWu90D/4bquS0KiMpzn1k+h12461oP5JyECHmn/onfdlyX+?=
 =?us-ascii?Q?NykRsiTOw3sbFixTdko/NnFmmJIQwBfEuHysXybMRyji0/XQBz8O6g2WKZhe?=
 =?us-ascii?Q?uziSGfSU15NSga0RWU95Ei7fLkVlZAALbn7ORu+zrspS6sawJ0i1maHV76c0?=
 =?us-ascii?Q?T1heAmzkbRP9zQ270L+XrCeA44TYRTkX/zK+s/gmWKRzSWW90H5g88smm9Lg?=
 =?us-ascii?Q?dnJtYBckGLbshH4WKaLaLfAKagitHEpg5C+wD+ug9lgCxpKpPz7CMQliANKL?=
 =?us-ascii?Q?Riq8gyKiOT/QH2ElwmbNaB2Lm9Ps/goaPqNgghtH0LjCdZYK309urWx6Ak/6?=
 =?us-ascii?Q?lKJjC4kPuZ842/53w9raYjV/Z3hCopPRO1t6MtC1Ftx31qpN/MOmnwmTM86d?=
 =?us-ascii?Q?nhGUZRvzQzKDOhbMq6P+FrRRzf+LZVAue7PYxp0rgzzK3zK0hclp2tjjzLkn?=
 =?us-ascii?Q?4scBTVVMCM+1Uqr3NyR1Q4bEMO6L6Uyx461Hm5hFlVUgv2loFgm0wvK+MrlF?=
 =?us-ascii?Q?XF5Lla+WfZcXl5AQR5JT8cfooFCfvQUBoSkY3AJSkDZAkEEJOXKrcH/u96b0?=
 =?us-ascii?Q?qxwwOqB0Udvfbelr6NrBP/suqHuWvGRMh+xxdb0xZH04hMSmEalQKKg7NlSk?=
 =?us-ascii?Q?0Oxvq+NYVG2NxOGwmkZz6p2JDCcejl5TGlqSC+ntrcKkcCrYOA4ci5/T/Bnr?=
 =?us-ascii?Q?lhgqmTrGYQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5576861-da45-4fc7-c42b-08df6646838d
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 07:28:35.5268 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y+nt2VaOZ6yNT/gZAvg2sD7HRPm/VLpTArxlSnjOlFsYI0sdba78zb4tiUC8gJH0P0mv3UuieYlPmIAWwXWWPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR03MB6117
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add UHS-I PHY and controller timing so SD cards and eMMC can run in the
higher speed modes on the Agilex5 SoCDK and its 013B and modular
variants:

  - SoCDK: DDR50 (emmc-ddr) timing so SD cards / eMMC can run in UHS-I
    DDR50 / DDR52 mode; advertise sd-uhs-ddr50 on the SD board and
    mmc-ddr-1_8v on the eMMC board.
  - 013B: enable UHS-I SDR104 and DDR50 (unmask their capability bits
    and drop the cap-mmc-highspeed override) and add the matching
    emmc-hs200 / emmc-ddr timing; advertise sd-uhs-sdr50, sd-uhs-sdr104
    and sd-uhs-ddr50.
  - Modular: advertise sd-uhs-sdr50, sd-uhs-sdr104 and sd-uhs-ddr50 and
    add DDR50 (emmc-ddr) timing.

For the DDR read path the SD boards select the fabricated phony DQS
while the eMMC board keeps the recommended loopback DQS; the read-DQS
delay centres the read eye, 96 on the soldered-down boards and 24 on the
modular SoM for its longer SD flight time. The phony DQS timing itself
is derived by the driver, so no per-board value is set here.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v3:
- 013B: keep the UHS enabling in socfpga_agilex5_socdk_013b-u-boot.dtsi
  and enable SDR104/DDR50 by unmasking the capability bits
  (sdhci-caps-mask = <0x00002000 0x0000ff00>) and dropping the
  cap-mmc-highspeed override, instead of editing the Linux .dts /
  dropping no-1-8-v. The 013b.dts MMC essentials now come from the
  013B board patch.
- eMMC: raise the DDR52 read-DQS timing delay
  (cdns,phy-dqs-timing-delay-emmc-ddr) from 0x00580000 to 0x00780000,
  and document that the eMMC board keeps the loopback DQS read path, so
  the driver-derived phony DQS timing is a no-op.
- Modular: drop the now-removed "cdns,ddr-phony-dqs-timing = <0>"
  override and centre the read eye with a smaller read-DQS delay
  (cdns,phy-dll-slave-ctrl-emmc-ddr = <0x18>, 24) instead of the
  soldered-board default; the sd-uhs capabilities now come from the
  MDK board patch.
- Rework the commit message's DDR read-path explanation.

Changes in v2:
- Drop the now-redundant "cdns,phy-ctrl-emmc-ddr" overrides on the SoCDK,
  013B and eMMC boards; the driver now derives this value.
- Express the modular board's DDR read-path value via
  "cdns,ddr-phony-dqs-timing = <0>" instead of a raw
  "cdns,phy-ctrl-emmc-ddr" override.

 .../arm/dts/socfpga_agilex5_socdk-u-boot.dtsi | 12 +++++++++
 .../socfpga_agilex5_socdk_013b-u-boot.dtsi    | 26 +++++++++++++++++--
 arch/arm/dts/socfpga_agilex5_socdk_emmc.dts   | 16 ++++++++++++
 .../arm/dts/socfpga_agilex5_socdk_modular.dts | 17 ++++++++++++
 4 files changed, 69 insertions(+), 2 deletions(-)

diff --git a/arch/arm/dts/socfpga_agilex5_socdk-u-boot.dtsi b/arch/arm/dts/socfpga_agilex5_socdk-u-boot.dtsi
index b4b8f54b969..4768fdabe55 100644
--- a/arch/arm/dts/socfpga_agilex5_socdk-u-boot.dtsi
+++ b/arch/arm/dts/socfpga_agilex5_socdk-u-boot.dtsi
@@ -114,6 +114,7 @@
 	cap-sd-highspeed;
 	sd-uhs-sdr50;
 	sd-uhs-sdr104;
+	sd-uhs-ddr50;
 	vmmc-supply = <&sd_emmc_power>;
 	vqmmc-supply = <&sd_io_1v8_reg>;
 	max-frequency = <200000000>;
@@ -153,6 +154,17 @@
 	cdns,ctrl-hrs16-slave-ctrl-emmc-hs200 = <0x101>;
 	cdns,ctrl-hrs07-timing-delay-emmc-hs200 = <0xa0001>;
 
+	/* SD card UHS-I DDR50 mode & eMMC DDR52 mode timing configuration */
+	cdns,phy-dqs-timing-delay-emmc-ddr = <0x00580000>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-ddr = <0x81a40040>;
+	cdns,phy-dll-master-ctrl-emmc-ddr = <0xa00004>;
+	cdns,phy-dll-slave-ctrl-emmc-ddr = <0x60>;
+	cdns,phy-dq-timing-delay-emmc-ddr = <0x10000001>;
+	cdns,ctrl-hrs09-timing-delay-emmc-ddr = <0xf1c1800f>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-ddr = <0x00020000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-ddr = <0x11000000>;
+	cdns,ctrl-hrs07-timing-delay-emmc-ddr = <0x00090001>;
+
 	bootph-all;
 };
 
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi b/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
index 9c2a48206c1..90b092bea0a 100644
--- a/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
+++ b/arch/arm/dts/socfpga_agilex5_socdk_013b-u-boot.dtsi
@@ -118,15 +118,16 @@
 	status = "okay";
 
 	no-mmc;
-	/delete-property/ cap-mmc-highspeed;
 	disable-wp;
 	cap-sd-highspeed;
 	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	sd-uhs-ddr50;
 	vmmc-supply = <&sd_emmc_power>;
 	vqmmc-supply = <&sd_io_1v8_reg>;
 	max-frequency = <200000000>;
 	sdhci-caps = <0x00000000 0x0000c800>;
-	sdhci-caps-mask = <0x00002006 0x0000ff00>;
+	sdhci-caps-mask = <0x00002000 0x0000ff00>;
 
 	/* SD card default speed (DS) and UHS-I SDR12 mode timing configuration */
 	cdns,phy-dqs-timing-delay-sd-ds = <0x00780000>;
@@ -151,6 +152,27 @@
 	cdns,ctrl-hrs16-slave-ctrl-emmc-sdr = <0x101>;
 	cdns,ctrl-hrs07-timing-delay-emmc-sdr = <0x90005>;
 
+	/* SD card UHS-I SDR104 mode timing configuration */
+	cdns,phy-dq-timing-delay-emmc-hs200 = <0x11000001>;
+	cdns,phy-dqs-timing-delay-emmc-hs200 = <0x780004>;
+	cdns,phy-dll-slave-ctrl-emmc-hs200 = <0x4d4d00>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-hs200 = <0x81a40040>;
+	cdns,ctrl-hrs09-timing-delay-emmc-hs200 = <0xf1c18000>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-hs200 = <0x90000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-hs200 = <0x101>;
+	cdns,ctrl-hrs07-timing-delay-emmc-hs200 = <0xa0001>;
+
+	/* SD card UHS-I DDR50 mode & eMMC DDR52 mode timing configuration */
+	cdns,phy-dqs-timing-delay-emmc-ddr = <0x00580000>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-ddr = <0x81a40040>;
+	cdns,phy-dll-master-ctrl-emmc-ddr = <0xa00004>;
+	cdns,phy-dll-slave-ctrl-emmc-ddr = <0x60>;
+	cdns,phy-dq-timing-delay-emmc-ddr = <0x10000001>;
+	cdns,ctrl-hrs09-timing-delay-emmc-ddr = <0xf1c1800f>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-ddr = <0x00020000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-ddr = <0x11000000>;
+	cdns,ctrl-hrs07-timing-delay-emmc-ddr = <0x00090001>;
+
 	bootph-all;
 };
 
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_emmc.dts b/arch/arm/dts/socfpga_agilex5_socdk_emmc.dts
index 52aa92e4292..b55b4a936b5 100644
--- a/arch/arm/dts/socfpga_agilex5_socdk_emmc.dts
+++ b/arch/arm/dts/socfpga_agilex5_socdk_emmc.dts
@@ -25,6 +25,7 @@
 	disable-wp;
 	non-removable;
 	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
 	mmc-hs400-1_8v;
 	bus-width = <8>;
@@ -71,4 +72,19 @@
 	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-hs400 = <0x80000>;
 	cdns,ctrl-hrs16-slave-ctrl-emmc-hs400 = <0x11000001>;
 	cdns,ctrl-hrs07-timing-delay-emmc-hs400 = <0x90001>;
+
+	/*
+	 * eMMC DDR52 keeps the recommended loopback DQS read path
+	 * (PHY_DQS_TIMING.use_lpbk_dqs set), so the driver-derived phony DQS
+	 * timing is a no-op here; read-DQS delay is 96.
+	 */
+	cdns,phy-dqs-timing-delay-emmc-ddr = <0x00780000>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-ddr = <0x81a40040>;
+	cdns,phy-dll-master-ctrl-emmc-ddr = <0xa00004>;
+	cdns,phy-dll-slave-ctrl-emmc-ddr = <0x60>;
+	cdns,phy-dq-timing-delay-emmc-ddr = <0x10000001>;
+	cdns,ctrl-hrs09-timing-delay-emmc-ddr = <0xf1c1800f>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-ddr = <0x00020000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-ddr = <0x11000000>;
+	cdns,ctrl-hrs07-timing-delay-emmc-ddr = <0x00090001>;
 };
diff --git a/arch/arm/dts/socfpga_agilex5_socdk_modular.dts b/arch/arm/dts/socfpga_agilex5_socdk_modular.dts
index 51d3a0b76f6..6728d69409c 100644
--- a/arch/arm/dts/socfpga_agilex5_socdk_modular.dts
+++ b/arch/arm/dts/socfpga_agilex5_socdk_modular.dts
@@ -39,6 +39,7 @@
 	cap-sd-highspeed;
 	sd-uhs-sdr50;
 	sd-uhs-sdr104;
+	sd-uhs-ddr50;
 	vmmc-supply = <&sd_emmc_power>;
 	vqmmc-supply = <&sd_io_1v8_reg>;
 	max-frequency = <200000000>;
@@ -78,5 +79,21 @@
 	cdns,ctrl-hrs16-slave-ctrl-emmc-hs200 = <0x101>;
 	cdns,ctrl-hrs07-timing-delay-emmc-hs200 = <0xa0001>;
 
+	/* SD card UHS-I DDR50 mode & eMMC DDR52 mode timing configuration */
+	cdns,phy-dqs-timing-delay-emmc-ddr = <0x00580000>;
+	cdns,phy-gate-lpbk-ctrl-delay-emmc-ddr = <0x81a40040>;
+	cdns,phy-dll-master-ctrl-emmc-ddr = <0xa00004>;
+	/*
+	 * Modular SoM: the longer board-to-board SD flight time shifts the
+	 * returning DDR data, so centre the read eye with a smaller read-DQS
+	 * delay (24) instead of the soldered-board default of 96.
+	 */
+	cdns,phy-dll-slave-ctrl-emmc-ddr = <0x18>;
+	cdns,phy-dq-timing-delay-emmc-ddr = <0x10000001>;
+	cdns,ctrl-hrs09-timing-delay-emmc-ddr = <0xf1c1800f>;
+	cdns,ctrl-hrs10-lpbk-ctrl-delay-emmc-ddr = <0x00020000>;
+	cdns,ctrl-hrs16-slave-ctrl-emmc-ddr = <0x11000000>;
+	cdns,ctrl-hrs07-timing-delay-emmc-ddr = <0x00090001>;
+
 	bootph-all;
 };
-- 
2.47.3

