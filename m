Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8F9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 06:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=byR9FDiV;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=NUyVdUW8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BEE6740538;
	Tue,  8 Dec 2026 06:14:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D7qoG6R7LJCD; Tue,  8 Dec 2026 06:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0CC8D4054C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796710449;
	b=jcI0IreK2UpF1MHxOGsdQJraP+z2FK/Mk1uY6TdM09/Cx86vF9N+epiwyCP4rtcYJe4D
	 DZgaI4EpldiC5fSWGEQRYOhu8PY5OXYiyzn8y4rw5u1KGGB7dB82YN0hw2H/GzJo62Pe6
	 9YsKz3dCLQCzExqzBFvaxwlb9ZxgRdRMN7gKuRNwbaPQ36vDm8dS45Iw3LwcB0rdhksd5
	 B5xPUfh2BhW46jSHytBPqp4B0v6jmWcqctVFO4Xm/ZIxXbaU2rZPshALda2UwMNJUsuqJ
	 gbEKfSsRtgwAUFZJpIqkdV2lSaEMIsiyW3OZt0gBFFOukayp48bVSBMveHcO3fmUkrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796710449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K7UutDsrhk19PadVMN+xT4DIiB7qaCeyyqMrHq5jQdE=;
	b=W3l+kB//t4TE3f0PTx0mUFlVIOI68KYh33Lxtvz31EtsxsENE/64EgAvuwUmURVF6r/m
	 9UGoGV0QEsbdz+FPicLGCdT6KlAbPNGE85FpBaI8OUtZKAtBfdBWSYpYH25Ffczd/uASP
	 ze0vLnAFlZFsGVDhUVfoSkJsoBQxWNSqHaRGeWLdG5TS1Ek89dmwDAnFWRLB9znjjuoVn
	 XYxo7kg1Jzd4jv00DwFYs0bP8tSWA3iy2EVM7hh2mahIikwjHKhlNZgcf047PgCpQctnt
	 iYyYbBLjTTRfZ3qTuqFJIl0nuOMdFMnhVnom4Xuyg/Xe3Ak9wBgzAr6YTboLlEKvVAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=NUyVdUW8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796710449;
	bh=K7UutDsrhk19PadVMN+xT4DIiB7qaCeyyqMrHq5jQdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=byR9FDiVpcmonsvVOzdbVgFlpX36LbJ4+TZvMycpCjH3CJCOvJPkk0ZOllmALG+0v
	 vxHony0PuBMoS0b6/D9Cs3ff6dy5NgN9TvziQQrMcUep72XWpIo0pznTb2gtcbmpVV
	 ik287M8Rq6OGU8qRLUaDZgFufgeBqZ68MjxxLFXcGD0E6TY7KGe3MW+Pmb8lfquB0u
	 W7J96UGnUKVfGwhk12ZwfvsMlPglEi7GSFC3vUmKXsW1khIeRs/H/7yV3ONpMMiiwW
	 D1SxdKwd1dh50WISlyKNytJs6WCMonGrhLZWOaU8RGYupQ6Rs33+wClRjsc4TM9zWx
	 rHLMdiA5ej5Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0CC8D4054C;
	Tue,  8 Dec 2026 06:14:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 05B40109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F0157406D8
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Grgb62V6r7yq for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 06:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 710F140674
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=NUyVdUW8
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 710F140674
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 06:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K7UutDsrhk19PadVMN+xT4DIiB7qaCeyyqMrHq5jQdE=;
 b=NUyVdUW8WXlr29/UCGJTzWD9k4TFZU6JZRYE2pTMRvNOqCVe6k+j4bAEcnjKkdyLXPtcunOZDjgJ67mOyyAMC7gl6VsRk+gjCc4RMrk3hHOk3SrjuKv6IP/6tlBc9lGRbjHrrTysk/WVarxEFm6aJMKWiF2sCUmdsZsoSk81pSy8hwf2bj6ONM/jjsziXYNY8pqKxa/DohZ/fg3UDX8/jLfRqmvbweEhzW1hNj8CM1Wa/FuenzSCStVYbnmikccNzjtL81i9rZzBKgvi8GXS2QS29StSSplfqhm87YWBerHW41zxJeKwMoPAMS4lJVeVI+1QykpLmhnBE1qUYVzT3w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from PH7PR03MB7063.namprd03.prod.outlook.com (2603:10b6:510:2a4::6)
 by PH0PR03MB7084.namprd03.prod.outlook.com (2603:10b6:510:29e::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:14:02 +0000
Received: from PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21]) by PH7PR03MB7063.namprd03.prod.outlook.com
 ([fe80::f6cf:4203:1cbc:cd21%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:14:02 +0000
From: alif.zakuan.yuslaimi@altera.com
To: U-Boot Mailing List <u-boot@lists.u-boot-project.org>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
Subject: [PATCH 2/2] MAINTAINERS: stratix10-socdk: drop departed maintainer
Date: Tue,  8 Dec 2026 14:13:43 +0800
Message-ID: <20261208061343.27725-3-alif.zakuan.yuslaimi@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
References: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0023.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::33) To PH7PR03MB7063.namprd03.prod.outlook.com
 (2603:10b6:510:2a4::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR03MB7063:EE_|PH0PR03MB7084:EE_
X-MS-Office365-Filtering-Correlation-Id: 24bd1828-998d-4116-1f5a-08df54f2745a
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|261009223027099003|55112099003|18002099003|22082099003|10067099003|261028144727099003|56012099006|261021123027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: vGN0wK6dLPQCvyR6IfdxWnIiMf3eD0PAYmqnVrdxkt3WhF+g7/ftnOhZSAAsVr5jP6e+zO8012uFhJf+8cPOolXZQz7nNdKYBtQ1TdgYak4/5R77jyLd+bQIkag7sbPKqRaa9k4U4CqPG6z/aeBWzape7HpOnaQGBlsikFqkufF+S5/cnmK7M6B0Rsqz+TP58WUkEbDTEOR0XRxpZoRagnD10rRJElzqgLVHgVg81EmIqNhiDPpqm6tzaBK2Qt8LlJD3lY2Ctm2vSf8ZMJPYpPImbPegEZxaKWBE0/GmUkPtIEVmqNtQH44OIfmhvVfhHAkYH+IxvOeuFZ6ETuUsdAU46/U5prvYRu4B3mcecyvvSHbFqTb0CobqBruHBRkDSOW3CFXHgfnvbnqGPEJ84lVaavGR9xbgtX7dFEeWaKl5F7G0+ED/MlIteYhouJzaSLa8MbMUB62hPOakQDzf8z2IKJbspF5QeCCcIEmJxN/urQyFUyokXyjuiPyHcI8fAB6BfZjYybv66X0Sh+UyHk+kt/he6QMBvoygg06WsWwx41Zb1zPntNsm1wMfM++3Amym2ioK4/4uhJTHQ4xao4J29wfmyMDQJhqdKJr+BDSEXTjJgJdrLrAvymgJZVUfRadqYuGVg0mDMwx9jkGNzaPagN6LJHT45Cd+Yqp0A0E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR03MB7063.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(55112099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261021123027099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wFuq0ux+9XAmdlVFlbtx123jOSl3G0R0LIfrYtbFplR3Jru4A0woPyZ6X53H?=
 =?us-ascii?Q?DMuYj5SYTBczOUIWwsfxGGCyXsah99l3Q4gC65V5YbVzxtfM/YpRfi1n2EPB?=
 =?us-ascii?Q?dvofMKgjQgWObTyo+HhorKre5A6KILPoh0KziPdvX3hlmNS+fwXPfeq/4A4X?=
 =?us-ascii?Q?6DKvMctwXFjDOsJhKqM+zYDvlrWAHC+wo+dkcnciIermuTWwe3ZTipd9W+1M?=
 =?us-ascii?Q?gLeliUpC53PgneD5V8pd/WX7pSzUppf5nGg6osb9hUWbr8eA376r1xmJWnrT?=
 =?us-ascii?Q?/TUNL2unqvaatmA57fN1L+TVttO+EZsw1U/ogNR+dCG1ZOLKyln24qpsho9B?=
 =?us-ascii?Q?WPHDJeGwtapd1/YUgaV370vaGOH5Guz0ccKgk6apTi73cm0Wqi12QuI4kq98?=
 =?us-ascii?Q?LqgkUqfxxbnRho71yz6h4+KNN/CN0s+SYT93KoE0WkeKULVmWCQdaxY1sYY9?=
 =?us-ascii?Q?R9JyF6Tbbqct7QJ3t44t1mnu1jRpeN92MPC32U4eNfOXoj3Q8lm3YjKPv4mv?=
 =?us-ascii?Q?LDfXfxngZLH9AYyN6sP2lzQEX0CLJSZY4ozgcMRYaBb4cEFjxgow3T+L99m6?=
 =?us-ascii?Q?1mLk8Oqg0//xJqzlSquAJYD9B45wt8fik92pzNgUB1Ny0UrB3KxEfkpTXU82?=
 =?us-ascii?Q?BP/LjJGn0aYdVuVWwoLiwpZx2MWM83Favavcswe3WCFOLOX9/4306j/q/qco?=
 =?us-ascii?Q?6sG+FtJ28202vlz/OsHgQGNPfR0FeQBhHToNgF/dsifndL5tgGmw1JuxPnoE?=
 =?us-ascii?Q?bVrKqj1an7NusSM6tC7/0DcC51wiA1jJRfUQcfcDCBFgwzJiLsHu3r9IZ1ee?=
 =?us-ascii?Q?WSMURoooIw2gIroMu5hLwtaFgEH43JMccVBq9YNL/D36iFzxBXVmwYAuYWIW?=
 =?us-ascii?Q?YGj2vBevx5lF+ecilPZgz/HRd2ws9oLwd7fz+mU2XqgaPv/72zYBwmUrXBRA?=
 =?us-ascii?Q?1+7kMP2zzP+NjfWrnKQPXzRPRTMApNsy3z9zNSO7Qf8qarcf5gaCbyoYo5Rj?=
 =?us-ascii?Q?53IuRgKA/51O1iX73hHrJsYin6bMVz+NN9CgGnYDvAq2x/q6+fjD3pyWONk+?=
 =?us-ascii?Q?mgOSGjD+j4kV5KXpxmQOWbdDwkaq9OksLMxKUiQfvC4kGaztyHXXuUSDuqrI?=
 =?us-ascii?Q?LXUTsqIo15LHhpjt+g1d7rcPtbqm8h6VagvjvHSR9LkjT7j/XrB9PsVGvhCf?=
 =?us-ascii?Q?imgZnLptKM2Tyu6/pVqJzJSTGK8Q26VOZrxPhRXWU40E+afrFTMVVOkpYQWJ?=
 =?us-ascii?Q?PW/cFxtryKI1hO7IzYfbsdBN/bTUV9gp/OZBP8A/ix3NCMplcvSSftaH8qd6?=
 =?us-ascii?Q?yRroMj9seNyRF6oBhX9IBdkSS7coqbko+KzHqOhM89WllLrhCltc595DBkUo?=
 =?us-ascii?Q?GsuNmrbwkWkpKTBpLQOWbps/LEbzXnWlXRKhbTfFu0+33nevTAeLcW3JN65X?=
 =?us-ascii?Q?7f8f55xGAnRN1bVfr43ywkxcFSphT3QQvNyJxLBhRxPJ9FnRDzMCUd7mZeXc?=
 =?us-ascii?Q?j0S++OHxlSNEUjd04w51lwu4ff4NLQ0YafaKNphNh2/ipvN0TE3AXzLNRsuj?=
 =?us-ascii?Q?+lG9z1HwEjiqYU0G/fuUF09T+0GuHgQfR28ohnvyglKv9YZVtHYhKVUVJiMN?=
 =?us-ascii?Q?MUBfWu7VRjT/siQqqTeHivJ//vmPemYHAF56lwGcArUODEaffvGoBFuCu2vq?=
 =?us-ascii?Q?jIw5LCwfNHHOxD8UGGpD3RX4OZU65AbKaZvN0CiZhhtqGKY+20Lx4snhzcHw?=
 =?us-ascii?Q?RusEHBa9a98YpOgqQ1ykho1bHC3s4Qc=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24bd1828-998d-4116-1f5a-08df54f2745a
X-MS-Exchange-CrossTenant-AuthSource: PH7PR03MB7063.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:14:02.4279 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q5qDXrhUd41qoaJ+oAVjLVPuXVjBYzqC1WLwSW06RDweq6q8Ra8+9ThLJgmptNUvv7xPzH/3o77E1Aqg9BIZyjlD9oROfznH7hsmEUTtLgE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7084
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

From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>

Chin-Liang See has left the company and this email address is
no longer valid.

Signed-off-by: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
---
 board/altera/stratix10-socdk/MAINTAINERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/board/altera/stratix10-socdk/MAINTAINERS b/board/altera/stratix10-socdk/MAINTAINERS
index 165fff7cdd8..f46d9243f37 100644
--- a/board/altera/stratix10-socdk/MAINTAINERS
+++ b/board/altera/stratix10-socdk/MAINTAINERS
@@ -1,5 +1,4 @@
 SOCFPGA BOARD
-M:	Chin-Liang See <chin.liang.see@intel.com>
 M:	Dinh Nguyen <dinguyen@kernel.org>
 M:	Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
 S:	Maintained
-- 
2.43.7

