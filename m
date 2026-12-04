Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2940606A337
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rQRqrLMV;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w7lqhGuj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5386C40EC8;
	Fri,  4 Dec 2026 16:02:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 91FfqlZmQcdW; Fri,  4 Dec 2026 16:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 78EEB40EBA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400158;
	b=gww0aGdq9nUMsM2yr7za4wbq6V0zyN5oKkQ9tQDqbGBA404lM6R1sOw+GWdQIn+FkRLh
	 sIBFCRFfbsukKtTuEeAB+RNHX3fl9OxXqnvDaEh+ZCKWxiTmJs9rs+TL1xFcFHVHTEesP
	 M5E/+fKIdugP1FS6lUyEPm5qUjAtbOXjRlcz3gc5Skikmn0BmOZqPXlm9s2NoVxXT5Tnq
	 YGVIVMLQ5Y/Ej1I2unsGUkYVlpukoeM3haYoDgEAY+CogyFhWBRu72rSifzC+zkiVmDnj
	 vVup0vThC1/BOE26TlwbFOa9jjRpEH7sKeqX1K2vwKL1sWD/09vN7KdSJ4tGP8KpkZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400158;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=tDbkOEM/ygKFfQCNBb9NYY4DK4rBLWQD4jisFNTu8yU=;
	b=OQrzTmjvkvutKMzE015a8NHdQTmfTK7UlEGZ18RmC8J2VO+5zuiiJZeojE9ush7Ao9Eb
	 Od/fPNZ1DVfPr0SifJxdyBys2WfHYqYcxzXxLXK+cHwGs+WRKsQoOmckaHZjKe/p5eN4x
	 DFICOGgl96Ps4sxJ40nFhElrl3tdtKUlBPV1kaftbuLmKuMuNXDuU5FlI45R6V29mXqKh
	 f18SBSVUslI4t3fFYW7Nqee26D1I+0iWrhgSvx1tqT1gzF5mVlupuibplw2tOV2VPbOq1
	 ZzgkhcU2gCjBqgKrq71qmtLwvvCGpFa19PKE/J/Uyv1/GYqyG3cF6zN5LPdyRg4Qr9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w7lqhGuj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400158;
	bh=tDbkOEM/ygKFfQCNBb9NYY4DK4rBLWQD4jisFNTu8yU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rQRqrLMVTguqtQcd5WTJUbJgFg1uSiMlWiD3Yzyhhvr2gMyplkxswM8CQ3Zz2DrTF
	 1lZFDajDS+2IgBnrSZPTBbm0uWZYG86K7BbOwvJRUwSQ/8BIBRSrbCBCEAs9kJcw1x
	 vzV+8HY543jP1LqnwcYzZjh20V8RbCCqu0sfEgvscr/05fZX4JNI7wCLIu0K0uF5Yn
	 7GtGLtbbfWQIEmw+fOBKjzp18QGx67/y0CK8HeY5RaOH2scLbxIgn6W+KfLz4+bTAP
	 L1Df+8WMHn0F3eTn2B9ok9kWp7XuXvN+Hfhno1BYoCYzHhwghvCrSXRFltqzWJPa1K
	 ewnTWZupA3Z+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78EEB40EBA;
	Fri,  4 Dec 2026 16:02:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F6B3158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2194440EBD
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5ph5eJGQIza for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C1CE40EBA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=w7lqhGuj
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C1CE40EBA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tDbkOEM/ygKFfQCNBb9NYY4DK4rBLWQD4jisFNTu8yU=;
 b=w7lqhGujhVlZCWvC/OVPGfuJ45oW5y/LuDnMVvh3rlOGBjNsq4QdMdXZvQaasrlTJlMGeI48JVHHF1cpmaBHW/IvoRDcvrvyCn5qOsL95s695SdGhOYjTQ8cI6LoXeSvBVdiAl3hqmKSUB08QjMmh+hi1Se2NRf0XDsN4C8UtRaIXMVW8+G1WhdDxnYO3x3Y2E0vsHuUkbMxL6bNxaasuEIgRGHVY53PMkO7bqs4nX3VSOmqOYN15bs+C5XAJ+/IYcL/1cVeVl+TMTTS93kUVQHh7y6uPHC7u8O8rZTRDl8UFPU0XQ6XUr2ee3+WtR2OZX+0L+VM8m4N7Oi5yYctUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by DB8PR04MB7066.eurprd04.prod.outlook.com
 (2603:10a6:10:12e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:02:30 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:02:30 +0000
From: marouene.boubakri@oss.nxp.com
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v4 1/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
 board support
Date: Fri,  4 Dec 2026 17:16:27 +0100
Message-Id: <20261204161628.1007595-2-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
References: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P250CA0005.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:20b:5df::16) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|DB8PR04MB7066:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d126b96-2e60-48fc-4061-08df521fff2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022115727099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261102124527099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ktcHc/jwYha24AUyIIxcmgAe5hmubXAI7Tb8XmC7z8QMXmrEj+xTxVMaYCK81NL9g7JlHGQ8neQtJfH+I/d3O5LI3meQjB6XtD8j+2xg9DP6yA5R0m3grA/H+hJscZXfMggLVwSbOwlzOMAsjiTv3k0kkPEL2fVQrBU7CRI9d7S+8pO3zZvnUZNVmBE+7fWjgcC5e4PEN/HJkK7ERAqm7rzf8u//nHuVwJYcfKStI8x8lo8kDckzzh2UtfXCWMnmMSklopYCngK9VamBZFn7f/CNMOaMXUNFR3wiBkcuOzejvIN5NOr7IsiOAmZ595FkF2/7P3N/XZ5UpzMKfiCWsQLZCOVlbfnDolZe7+dQpmB/oe3+U0h359yuy3kvO218gQ8eLofyJE6UZr3VHAZMIxMmBRXQ3Q29TyfjG4Maj0tb5pu/VIJ+0R6HoyZUGKH/BZw+kREXO9/1isR0j//9d92Tl3p3saGtUFcU5h2f05PUDgl9gCLCG9jY5N8hDMcwaQJ3mYwOtUCQVzXdGP4k9W0CurxWmIZ6d/lqr7+zmhGmMZn5xkfkPJlmtK8fFFV2IBmEtemPfg5T/VYvZowjGEW6eSs3E96uQneUmNaLv43tAH6BUmPxYC/HW/aKjGf2wXxPRG+kLGApVPfU7Y5uxoosm+O0IpBOa5ulS7rPYXc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11203.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022115727099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102124527099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UV1rZ6xJLJCIKSsu4s244Hezszzv9vtkib25rO+WPr858CsfpGbDLQoOXwNu?=
 =?us-ascii?Q?d2G0VgxwBSLMQUpsyRn6ol+4neMyY4YY9DE9RD80gSD5qkKFO8BJzM+k2NM6?=
 =?us-ascii?Q?NifAvWIeCGMFV/qzkDyRZjvtpXXtvIpl72yB5DezeumpXd1gMaZHMuyxbT9C?=
 =?us-ascii?Q?Ap5WMY592bhp1aLlVhrOBdcMuSCrLPSpI9dZtutunzm0Q5rB87BZCJKgXOa2?=
 =?us-ascii?Q?NvcnW2hPGBxDOdoTZ26V0ZmhD3cxEP6XdvrR3ObZO1gm0zy3IqrIIXaRArj+?=
 =?us-ascii?Q?UY7QfKqpqi+akoVe0iL6zfvzZ5+kKDxCZFZYg7YSaPOZ4o2RrbZF+FuxygcY?=
 =?us-ascii?Q?i96Cn1BeCij2OIpY7lBA0Z9+1PHKn641XXoc+LDKkCXHzyK1zMLvaziOi9Pt?=
 =?us-ascii?Q?agnrEz0l8L4CXV+51IEZERiVJ5WjsYYH2zctiWs0sYhmH4RUDNLyGBY1yzHl?=
 =?us-ascii?Q?/F8OXF2TsXNrV/57cqPrxwrSLO7L5HI8RZ7zCAmGFCoYyi5fhmPK2bmJ89GQ?=
 =?us-ascii?Q?M3HY5LI7iZN0lycuD3IiZZ0EtfvNUPip8NWwq54jKYJnWXV7FznFUxGoUJH6?=
 =?us-ascii?Q?BOwB6nolyRxxRvHWgnFDybVhqLHTlmjJsKefn8i0wWsdZiIleSHoosf+HnN5?=
 =?us-ascii?Q?oYwKdAG74aQeswRM86ariEAzOQgWyiB/ycRSuKwiOLqklDSKpAs/kKeHYjyw?=
 =?us-ascii?Q?auu3KxPObjgnswHv1TgG209VH//mj29W9pg0M2H9inJX8zxQwdESzoBS05Kj?=
 =?us-ascii?Q?36XObbzwmjz3+zMrs79bEaZhsYOdMIriua2nil7G5KO4TU3NQi1HOchUT2mT?=
 =?us-ascii?Q?NekngUA+Ou4pr4yKTjbFJZDnOvdKzdGwoYfDMR1TRCzUhPTqSOKQwNV7r2vo?=
 =?us-ascii?Q?8os4X+t6/qzH7mPM1QPQo4FLTTbQfbG4jDOfphDmBfetjBm+Ahm/N7PRyL5S?=
 =?us-ascii?Q?H4GmmJXcXG1wlItQZpIekZACx99LgT720LXQriooWLiDkvpOzbEBZG+GSx9D?=
 =?us-ascii?Q?NwboORr/fLrw7nXeJmPS1HZjSXNGVQJUTo/uNCjhCq+2uJb++wyzjgLDD4fB?=
 =?us-ascii?Q?ZSNCHH9SNRRn1ruKXnoZQSfzquqeXo81HWhOW6dsL7uBqsOBT3pMivrFNOmH?=
 =?us-ascii?Q?dgByHz+Tepqo/l+uaHV0DLTEk7hUhFoVWBmtSvV6kM8lF1mkY5VO+XkBPfOe?=
 =?us-ascii?Q?9OgZnccAO/TuKfe3uB14YUsWlkBqsa+9wW9gMxYzoWXmWoMGNrObhFLuiO22?=
 =?us-ascii?Q?gkyJwtUL5Li2f44ohJaUIi+f6mSFcIzYigoUxz1XyQhX6exQyfFfos0iPdsj?=
 =?us-ascii?Q?9iN8/i8A2KXscXxwfFgWQh7WFIBs4OhonPhTwRtJrkd33Ao9y+a0SCfGF9qv?=
 =?us-ascii?Q?KcNKanYoa8oNOlO0PmFbRv0Lcb5+8rS+6idV8iiOB2U6krebSkMu4Ny6HfDI?=
 =?us-ascii?Q?oEZVGnwP18hv0CBYc6TWuSFnx/z+qJO28xhCMPnkmNIsOS/JNtUywoVoRz+1?=
 =?us-ascii?Q?Hqsfx3P8FF+7CPOZD2nT8m/e2wav44+RAOOahk/lQpnTAc7u09jDC1K9x4wn?=
 =?us-ascii?Q?+8u8y+YHQHZDsMnw5LjAvJcXcxE/Cwn1f98QOscut95voTMeschloxrPat6E?=
 =?us-ascii?Q?rq9QD8O4RCF/wmcFeroAGm5+2m9uWD8PPVe0/dDyhjNABVszsqqim3+pz7ud?=
 =?us-ascii?Q?l9+94AI1ZMeZoHMq2EQZBGx5ogV9gAyXq5NbtAo1yFIntahRmLXfsFIeuyxI?=
 =?us-ascii?Q?b41Z4LdKIAQPfRUfIIEt78dWrt4o4k1JhnzigZKSK18uBHxhEtDsGkiPYC2Z?=
X-MS-Exchange-AntiSpam-MessageData-1: qRYOK4+wPCrekQ==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d126b96-2e60-48fc-4061-08df521fff2e
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:02:29.2333 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dMa6D3UqV68se/zjCQyJaUwLUECgMycfWo+SvhDgqA8Phpi1asD50QPE5OjqSw06DnfiwOdKdsZI26e2T5+HlWL6DCTcguvWjOtUkgvDjzG5doDpFMkfAbsaOU3KrG+p9ufcZd4TmeaWopx78H6FKQ==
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

The CVA6 APU is the FPGA SoC built around the OpenHW Group CVA6 core in
the CVA6 repository (corev_apu/fpga, release v5.3.0). It targets the
Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a
Xilinx SPI controller connected to the SD card slot, a Xilinx GPIO
block for the LEDs and a lowRISC Ethernet controller.

Describe the SoC in cva6-genesys2.dtsi, shared by the two configurations
of the core that the FPGA platform builds, and add a board device tree
for each of them:

  - cv64a6: rv64imafdc with the B, Zcb, Zicond and Zkn extensions,
    Sv39, 1 GiB of DDR3
  - cv32a6: rv32ima, Sv32, 128 MiB of DDR3

The ISA extensions follow the core configurations of CVA6 v5.3.0 and
match the Linux device trees for the board.

The root compatible string "eth,ariane-bare-dev" and the "riscv,clint0"
and "riscv,plic0" fallbacks are the ones the OpenSBI generic platform
matches to recognize this SoC, so they are kept behind the compatible
strings used by the Linux device trees for the board.

Add the CVA6 CPU support in arch/riscv/cpu/cva6: the core has 16-byte
cache lines, the DDR controller is set up by the FPGA design and the
memory layout comes from the device tree. Add the board support and two
defconfigs for each core, following the pattern of the QEMU and
OpenPiton boards.

The boot ROM parses the GPT of the SD card, copies the first partition
to 0x80000000 and jumps to it.

The *_spl_defconfig variants put the U-Boot SPL there and follow the
standard RISC-V boot flow:

  Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI -> U-Boot (S-mode)

The SPL loads u-boot.itb from the FAT file system on the second
partition. The FIT image is generated by binman from
cva6-genesys2-u-boot.dtsi and carries OpenSBI fw_dynamic (0x80100000),
U-Boot proper (0x80400000) and the device tree. The SPL BSS and malloc
pool live at 0x81000000, out of the way of the images loaded from the
FIT. The CVA6 is single hart, so SMP support is disabled in the SPL.

The plain *_defconfig variants build U-Boot proper alone, to be embedded
in OpenSBI fw_payload placed in the first partition. U-Boot then runs
from 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and takes the device
tree handed over by OpenSBI.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
---

Notes:
    Changes in v4:
    - Rebase on u-boot/next
    - Drop riscv,max-priority from the PLIC node: nothing reads it in
      U-Boot or OpenSBI and the Linux device tree does not have it (Raymond)
    - Drop the board_fit_config_name_match() override, so that the common
      code selects the default configuration of the FIT (Raymond)
    - Drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is not
      implemented for RISC-V (Raymond)
    
    Changes in v3:
    - Rebase on u-boot/next
    - Enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no default
      boot command, so U-Boot proper stopped at its prompt; it now runs
      "bootflow scan" and boots through extlinux by itself
    
    Changes in v2:
    - Rebase on u-boot/next
    - Sync the device trees with v2 of the Linux series: version the board
      compatibles after the CVA6 release the bitstream is built from
      (openhwgroup,cv{32,64}a6-genesys2-v5.3.0, openhwgroup,cva6-apu-v5.3.0),
      replace clock-frequency in the cpu node by a clocks property and
      document that the 50 MHz clock is the output of an MMCM without a
      register interface

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 +++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 +++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 ++++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 ++++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 168 ++++++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 +++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  18 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  24 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  17 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  23 +++
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 20 files changed, 541 insertions(+)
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
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 386241efd4a..adba603c8d1 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -32,6 +32,9 @@ config TARGET_MILKV_DUO
 config TARGET_MILKV_DUO_256M
 	bool "Support Milk-V Duo 256M Board"
 
+config TARGET_OPENHWGROUP_CVA6_GENESYS2
+	bool "Support OpenHW Group CVA6 APU on Digilent Genesys 2"
+
 config TARGET_OPENPITON_RISCV64
 	bool "Support RISC-V cores on OpenPiton SoC"
 
@@ -119,6 +122,7 @@ source "board/beagle/beaglev_fire/Kconfig"
 source "board/canaan/k230_canmv/Kconfig"
 source "board/emulation/qemu-riscv/Kconfig"
 source "board/microchip/mpfs_generic/Kconfig"
+source "board/openhwgroup/cva6_genesys2/Kconfig"
 source "board/openpiton/riscv64/Kconfig"
 source "board/sifive/unleashed/Kconfig"
 source "board/sifive/unmatched/Kconfig"
@@ -135,6 +139,7 @@ source "board/xilinx/mbv/Kconfig"
 # platform-specific options below
 source "arch/riscv/cpu/andes/Kconfig"
 source "arch/riscv/cpu/cv1800b/Kconfig"
+source "arch/riscv/cpu/cva6/Kconfig"
 source "arch/riscv/cpu/fu540/Kconfig"
 source "arch/riscv/cpu/fu740/Kconfig"
 source "arch/riscv/cpu/ast2700/Kconfig"
diff --git a/arch/riscv/cpu/cva6/Kconfig b/arch/riscv/cpu/cva6/Kconfig
new file mode 100644
index 00000000000..0a999a55f40
--- /dev/null
+++ b/arch/riscv/cpu/cva6/Kconfig
@@ -0,0 +1,21 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+config OPENHWGROUP_CVA6
+	bool
+	select ARCH_EARLY_INIT_R
+	select BINMAN if SPL
+	select SYS_CACHE_SHIFT_4
+	imply CPU
+	imply CPU_RISCV
+	imply RISCV_TIMER if (RISCV_SMODE || SPL_RISCV_SMODE)
+	imply SPL_RISCV_ACLINT if SPL_RISCV_MMODE
+	imply CMD_CPU
+	imply SPL_CPU
+	imply SPL_OPENSBI
+	imply SPL_LOAD_FIT
+	help
+	  OpenHW Group CVA6 application class RISC-V core, as integrated in
+	  the CVA6 APU FPGA platform. The instruction and data caches use
+	  128-bit (16-byte) lines.
diff --git a/arch/riscv/cpu/cva6/Makefile b/arch/riscv/cpu/cva6/Makefile
new file mode 100644
index 00000000000..745306276ba
--- /dev/null
+++ b/arch/riscv/cpu/cva6/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+obj-y += dram.o
diff --git a/arch/riscv/cpu/cva6/dram.c b/arch/riscv/cpu/cva6/dram.c
new file mode 100644
index 00000000000..8a0bc132cc0
--- /dev/null
+++ b/arch/riscv/cpu/cva6/dram.c
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2026 NXP
+ *
+ * The DDR controller of the CVA6 APU is set up by the FPGA design, the
+ * memory layout is taken from the device tree.
+ */
+
+#include <fdtdec.h>
+#include <init.h>
+
+int dram_init(void)
+{
+	return fdtdec_setup_mem_size_base();
+}
+
+int dram_init_banksize(void)
+{
+	return fdtdec_setup_memory_banksize();
+}
diff --git a/arch/riscv/dts/Makefile b/arch/riscv/dts/Makefile
index c588ce546bf..92801cc2bd1 100644
--- a/arch/riscv/dts/Makefile
+++ b/arch/riscv/dts/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_TARGET_ANDES_VOYAGER) += qilai-voyager.dtb
 dtb-$(CONFIG_TARGET_K230_CANMV) += k230-canmv.dtb
 dtb-$(CONFIG_TARGET_MICROCHIP_ICICLE) += mpfs-icicle-kit.dtb
 dtb-$(CONFIG_TARGET_QEMU_VIRT) += qemu-virt32.dtb qemu-virt64.dtb
+dtb-$(CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2) += cv32a6-genesys2.dtb cv64a6-genesys2.dtb
 dtb-$(CONFIG_TARGET_OPENPITON_RISCV64) += openpiton-riscv64.dtb
 dtb-$(CONFIG_TARGET_SIPEED_MAIX) += k210-maix-bit.dtb
 dtb-$(CONFIG_TARGET_XILINX_MBV) += xilinx-mbv32.dtb
diff --git a/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi b/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..0ec9ec3c8a1
--- /dev/null
+++ b/arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ */
+
+#include "cva6-genesys2-u-boot.dtsi"
diff --git a/arch/riscv/dts/cv32a6-genesys2.dts b/arch/riscv/dts/cv32a6-genesys2.dts
new file mode 100644
index 00000000000..3f6e80bd1d4
--- /dev/null
+++ b/arch/riscv/dts/cv32a6-genesys2.dts
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU, 32-bit core (cv32a6), on the Digilent Genesys 2.
+ */
+
+/dts-v1/;
+
+#include "cva6-genesys2.dtsi"
+
+/ {
+	model = "OpenHW Group CVA6 cv32a6 on Digilent Genesys 2";
+	compatible = "openhwgroup,cv32a6-genesys2-v5.3.0",
+		     "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev";
+
+	memory@80000000 {
+		device_type = "memory";
+		/* 128 MiB of DDR3, as configured for this core by the FPGA build */
+		reg = <0x0 0x80000000 0x0 0x8000000>;
+	};
+};
+
+&cpu0 {
+	compatible = "openhwgroup,cv32a6", "riscv";
+	riscv,isa-base = "rv32i";
+	riscv,isa-extensions = "i", "m", "a", "zicntr", "zicsr", "zifencei",
+			       "zihpm";
+	mmu-type = "riscv,sv32";
+};
diff --git a/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi b/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..0ec9ec3c8a1
--- /dev/null
+++ b/arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ */
+
+#include "cva6-genesys2-u-boot.dtsi"
diff --git a/arch/riscv/dts/cv64a6-genesys2.dts b/arch/riscv/dts/cv64a6-genesys2.dts
new file mode 100644
index 00000000000..d2a534274fd
--- /dev/null
+++ b/arch/riscv/dts/cv64a6-genesys2.dts
@@ -0,0 +1,32 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU, 64-bit core (cv64a6), on the Digilent Genesys 2.
+ */
+
+/dts-v1/;
+
+#include "cva6-genesys2.dtsi"
+
+/ {
+	model = "OpenHW Group CVA6 cv64a6 on Digilent Genesys 2";
+	compatible = "openhwgroup,cv64a6-genesys2-v5.3.0",
+		     "openhwgroup,cva6-apu-v5.3.0", "eth,ariane-bare-dev";
+
+	memory@80000000 {
+		device_type = "memory";
+		/* 1 GiB of DDR3, as configured for this core by the FPGA build */
+		reg = <0x0 0x80000000 0x0 0x40000000>;
+	};
+};
+
+&cpu0 {
+	compatible = "openhwgroup,cv64a6", "riscv";
+	riscv,isa-base = "rv64i";
+	riscv,isa-extensions = "i", "m", "a", "f", "d", "c", "b", "zba",
+			       "zbb", "zbc", "zbkb", "zbkc", "zbkx", "zbs",
+			       "zca", "zcb", "zcd", "zicntr", "zicond", "zicsr",
+			       "zifencei", "zihpm", "zknd", "zkne", "zknh";
+	mmu-type = "riscv,sv39";
+};
diff --git a/arch/riscv/dts/cva6-genesys2-u-boot.dtsi b/arch/riscv/dts/cva6-genesys2-u-boot.dtsi
new file mode 100644
index 00000000000..be2f1226c2d
--- /dev/null
+++ b/arch/riscv/dts/cva6-genesys2-u-boot.dtsi
@@ -0,0 +1,47 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * U-Boot specific additions for the CVA6 APU on the Digilent Genesys 2:
+ * the nodes needed by the SPL and the binman description of u-boot.itb.
+ */
+
+#include <config.h>
+
+#ifdef CONFIG_SPL
+#include "binman.dtsi"
+#endif
+
+/ {
+	cpus {
+		bootph-all;
+
+		cpu0: cpu@0 {
+			bootph-all;
+		};
+	};
+
+	memory@80000000 {
+		bootph-all;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&clint {
+	bootph-all;
+};
+
+&uart0 {
+	bootph-all;
+};
+
+&spi0 {
+	bootph-all;
+};
+
+&mmc0 {
+	bootph-all;
+};
diff --git a/arch/riscv/dts/cva6-genesys2.dtsi b/arch/riscv/dts/cva6-genesys2.dtsi
new file mode 100644
index 00000000000..10b924bc48c
--- /dev/null
+++ b/arch/riscv/dts/cva6-genesys2.dtsi
@@ -0,0 +1,168 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ *
+ * The SoC description is shared between the 32-bit (cv32a6) and the
+ * 64-bit (cv64a6) configurations of the CVA6 core. The core specific
+ * properties and the memory size are set in the board .dts files.
+ *
+ * The root compatible string "eth,ariane-bare-dev" and the CLINT and
+ * PLIC fallback compatible strings are the ones matched by the OpenSBI
+ * generic platform to recognize this SoC.
+ */
+
+/ {
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	aliases {
+		serial0 = &uart0;
+		spi0 = &spi0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+		/* The CLINT mtime counter runs at half the core clock */
+		timebase-frequency = <25000000>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			reg = <0>;
+			status = "okay";
+			clocks = <&clk50>;
+			tlb-split;
+
+			cpu0_intc: interrupt-controller {
+				#interrupt-cells = <1>;
+				interrupt-controller;
+				compatible = "riscv,cpu-intc";
+			};
+		};
+	};
+
+	/*
+	 * Core and peripheral clock. It is an output of an MMCM that the
+	 * bitstream configures for 50 MHz and that has no register interface.
+	 */
+	clk50: clock-50mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <50000000>;
+		clock-output-names = "clk50";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			gpios = <&gpio0 1 0>;
+			linux,default-trigger = "heartbeat";
+		};
+	};
+
+	soc {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		compatible = "simple-bus";
+		ranges;
+
+		clint: clint@2000000 {
+			compatible = "openhwgroup,cva6-clint", "sifive,clint0",
+				     "riscv,clint0";
+			reg = <0x0 0x2000000 0x0 0xc0000>;
+			interrupts-extended = <&cpu0_intc 3>, <&cpu0_intc 7>;
+		};
+
+		plic: interrupt-controller@c000000 {
+			compatible = "openhwgroup,cva6-plic", "sifive,plic-1.0.0",
+				     "riscv,plic0";
+			reg = <0x0 0xc000000 0x0 0x4000000>;
+			#address-cells = <0>;
+			#interrupt-cells = <1>;
+			interrupt-controller;
+			interrupts-extended = <&cpu0_intc 11>, <&cpu0_intc 9>;
+			riscv,ndev = <30>;
+		};
+
+		uart0: serial@10000000 {
+			compatible = "ns16550a";
+			reg = <0x0 0x10000000 0x0 0x1000>;
+			clock-frequency = <50000000>;
+			current-speed = <115200>;
+			interrupt-parent = <&plic>;
+			interrupts = <1>;
+			/* Registers are 32-bit wide and 32-bit aligned */
+			reg-shift = <2>;
+			reg-io-width = <4>;
+		};
+
+		timer@18000000 {
+			compatible = "pulp,apb_timer";
+			reg = <0x0 0x18000000 0x0 0x1000>;
+			interrupt-parent = <&plic>;
+			interrupts = <4>, <5>, <6>, <7>;
+		};
+
+		spi0: spi@20000000 {
+			compatible = "xlnx,xps-spi-2.00.a";
+			reg = <0x0 0x20000000 0x0 0x1000>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			interrupt-parent = <&plic>;
+			interrupts = <2>;
+			xlnx,num-ss-bits = <1>;
+			xlnx,num-transfer-bits = <8>;
+
+			mmc0: mmc@0 {
+				compatible = "mmc-spi-slot";
+				reg = <0>;
+				spi-max-frequency = <12500000>;
+				voltage-ranges = <3300 3300>;
+				disable-wp;
+			};
+		};
+
+		ethernet@30000000 {
+			compatible = "lowrisc-eth";
+			reg = <0x0 0x30000000 0x0 0x8000>;
+			interrupt-parent = <&plic>;
+			interrupts = <3>;
+			phy-handle = <&phy0>;
+
+			mdio {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				/* Realtek RTL8211E-VL */
+				phy0: ethernet-phy@0 {
+					reg = <0>;
+				};
+			};
+		};
+
+		gpio0: gpio@40000000 {
+			compatible = "xlnx,xps-gpio-1.00.a";
+			reg = <0x0 0x40000000 0x0 0x10000>;
+			clocks = <&clk50>;
+			#gpio-cells = <2>;
+			gpio-controller;
+			xlnx,all-inputs = <0>;
+			xlnx,all-inputs-2 = <0>;
+			xlnx,dout-default = <0>;
+			xlnx,dout-default-2 = <0>;
+			xlnx,gpio-width = <8>;
+			xlnx,gpio2-width = <8>;
+			xlnx,interrupt-present = <0>;
+			xlnx,is-dual = <1>;
+			xlnx,tri-default = <0xffffffff>;
+			xlnx,tri-default-2 = <0xffffffff>;
+		};
+	};
+};
diff --git a/board/openhwgroup/cva6_genesys2/Kconfig b/board/openhwgroup/cva6_genesys2/Kconfig
new file mode 100644
index 00000000000..5e49cad56d6
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/Kconfig
@@ -0,0 +1,60 @@
+if TARGET_OPENHWGROUP_CVA6_GENESYS2
+
+config SYS_BOARD
+	default "cva6_genesys2"
+
+config SYS_VENDOR
+	default "openhwgroup"
+
+config SYS_CPU
+	default "cva6"
+
+config SYS_CONFIG_NAME
+	default "openhwgroup_cva6_genesys2"
+
+config TEXT_BASE
+	default 0x80400000 if SPL
+	default 0x80000000 if !RISCV_SMODE
+	default 0x80200000 if RISCV_SMODE && ARCH_RV64I
+	default 0x80400000 if RISCV_SMODE && ARCH_RV32I
+
+config SPL_TEXT_BASE
+	default 0x80000000
+
+config SPL_OPENSBI_LOAD_ADDR
+	hex
+	default 0x80100000
+
+config BOARD_SPECIFIC_OPTIONS # dummy
+	def_bool y
+	select OPENHWGROUP_CVA6
+	select SUPPORT_SPL
+	imply SPL_CPU_RISCV
+	imply SYS_NS16550
+	imply DM_GPIO
+	imply XILINX_GPIO
+	imply SPI
+	imply DM_SPI
+	imply XILINX_SPI
+	imply MMC
+	imply DM_MMC
+	imply MMC_SPI
+	imply SPL_SPI
+	imply SPL_DM_SPI
+	imply SPL_DM_MMC
+	imply SPL_MMC
+	imply SPL_FS_FAT
+	imply SPL_LIBDISK_SUPPORT
+	imply SPL_EFI_PARTITION
+	imply SPL_SYS_MALLOC
+	imply CMD_MMC
+	imply CMD_FAT
+	imply CMD_EXT4
+	imply CMD_FS_GENERIC
+	imply CMD_GPT
+	imply CMD_PART
+	imply DOS_PARTITION
+	imply EFI_PARTITION
+	imply PARTITION_TYPE_GUID if EFI_PARTITION
+
+endif
diff --git a/board/openhwgroup/cva6_genesys2/MAINTAINERS b/board/openhwgroup/cva6_genesys2/MAINTAINERS
new file mode 100644
index 00000000000..2f6eddd63a5
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/MAINTAINERS
@@ -0,0 +1,12 @@
+OPENHW GROUP CVA6 GENESYS 2 BOARD
+M:	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
+S:	Maintained
+F:	arch/riscv/cpu/cva6/
+F:	arch/riscv/dts/cv32a6-genesys2*
+F:	arch/riscv/dts/cv64a6-genesys2*
+F:	arch/riscv/dts/cva6-genesys2*
+F:	board/openhwgroup/cva6_genesys2/
+F:	configs/openhwgroup_cv32a6_genesys2*
+F:	configs/openhwgroup_cv64a6_genesys2*
+F:	doc/board/openhwgroup/
+F:	include/configs/openhwgroup_cva6_genesys2.h
diff --git a/board/openhwgroup/cva6_genesys2/Makefile b/board/openhwgroup/cva6_genesys2/Makefile
new file mode 100644
index 00000000000..bbeee483181
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/Makefile
@@ -0,0 +1,5 @@
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Copyright 2026 NXP
+
+obj-y	+= cva6_genesys2.o
diff --git a/board/openhwgroup/cva6_genesys2/cva6_genesys2.c b/board/openhwgroup/cva6_genesys2/cva6_genesys2.c
new file mode 100644
index 00000000000..70ed9377154
--- /dev/null
+++ b/board/openhwgroup/cva6_genesys2/cva6_genesys2.c
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ */
+
+#include <spl.h>
+
+#ifdef CONFIG_SPL
+u32 spl_boot_device(void)
+{
+	/* The boot ROM only loads the SPL from the SD card */
+	return BOOT_DEVICE_MMC1;
+}
+#endif
diff --git a/configs/openhwgroup_cv32a6_genesys2_defconfig b/configs/openhwgroup_cv32a6_genesys2_defconfig
new file mode 100644
index 00000000000..f9994efc209
--- /dev/null
+++ b/configs/openhwgroup_cv32a6_genesys2_defconfig
@@ -0,0 +1,18 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv32a6-genesys2"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_RISCV_ISA_C is not set
+# CONFIG_RISCV_ISA_F is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_OF_BOARD=y
diff --git a/configs/openhwgroup_cv32a6_genesys2_spl_defconfig b/configs/openhwgroup_cv32a6_genesys2_spl_defconfig
new file mode 100644
index 00000000000..da7794de8b5
--- /dev/null
+++ b/configs/openhwgroup_cv32a6_genesys2_spl_defconfig
@@ -0,0 +1,24 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv32a6-genesys2"
+CONFIG_SPL_BSS_START_ADDR=0x81000000
+CONFIG_SPL_BSS_MAX_SIZE=0x10000
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_SPL=y
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_RISCV_ISA_C is not set
+# CONFIG_RISCV_ISA_F is not set
+# CONFIG_SPL_SMP is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x80000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
+CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=2
diff --git a/configs/openhwgroup_cv64a6_genesys2_defconfig b/configs/openhwgroup_cv64a6_genesys2_defconfig
new file mode 100644
index 00000000000..ac4b0d8c92c
--- /dev/null
+++ b/configs/openhwgroup_cv64a6_genesys2_defconfig
@@ -0,0 +1,17 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80200000
+CONFIG_DEFAULT_DEVICE_TREE="cv64a6-genesys2"
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_OF_BOARD=y
diff --git a/configs/openhwgroup_cv64a6_genesys2_spl_defconfig b/configs/openhwgroup_cv64a6_genesys2_spl_defconfig
new file mode 100644
index 00000000000..a5293c0ee82
--- /dev/null
+++ b/configs/openhwgroup_cv64a6_genesys2_spl_defconfig
@@ -0,0 +1,23 @@
+CONFIG_RISCV=y
+CONFIG_SYS_MALLOC_LEN=0x800000
+CONFIG_NR_DRAM_BANKS=1
+CONFIG_HAS_CUSTOM_SYS_INIT_SP_ADDR=y
+CONFIG_CUSTOM_SYS_INIT_SP_ADDR=0x80400000
+CONFIG_DEFAULT_DEVICE_TREE="cv64a6-genesys2"
+CONFIG_SPL_BSS_START_ADDR=0x81000000
+CONFIG_SPL_BSS_MAX_SIZE=0x10000
+CONFIG_SYS_BOOTM_LEN=0x4000000
+CONFIG_SYS_LOAD_ADDR=0x84000000
+CONFIG_SPL=y
+CONFIG_TARGET_OPENHWGROUP_CVA6_GENESYS2=y
+CONFIG_ARCH_RV64I=y
+CONFIG_RISCV_SMODE=y
+# CONFIG_SPL_SMP is not set
+CONFIG_FIT=y
+CONFIG_BOOTSTD_DEFAULTS=y
+CONFIG_DISPLAY_CPUINFO=y
+CONFIG_DISPLAY_BOARDINFO=y
+# CONFIG_BOARD_INIT is not set
+CONFIG_SPL_MAX_SIZE=0x80000
+CONFIG_SPL_SYS_MALLOC_SIZE=0x200000
+CONFIG_SYS_MMCSD_FS_BOOT_PARTITION=2
diff --git a/include/configs/openhwgroup_cva6_genesys2.h b/include/configs/openhwgroup_cva6_genesys2.h
new file mode 100644
index 00000000000..cbeda7ee906
--- /dev/null
+++ b/include/configs/openhwgroup_cva6_genesys2.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/*
+ * Copyright 2026 NXP
+ *
+ * OpenHW Group CVA6 APU on the Digilent Genesys 2 FPGA board.
+ */
+
+#ifndef __OPENHWGROUP_CVA6_GENESYS2_H
+#define __OPENHWGROUP_CVA6_GENESYS2_H
+
+#include <linux/sizes.h>
+
+#define CFG_SYS_SDRAM_BASE		0x80000000
+
+/* Environment options */
+#define CFG_EXTRA_ENV_SETTINGS \
+	"kernel_addr_r=0x84000000\0" \
+	"kernel_comp_addr_r=0x88000000\0" \
+	"kernel_comp_size=0x4000000\0" \
+	"fdt_addr_r=0x8c000000\0" \
+	"scriptaddr=0x8c100000\0" \
+	"pxefile_addr_r=0x8c200000\0" \
+	"ramdisk_addr_r=0x8c300000\0"
+
+#endif /* __OPENHWGROUP_CVA6_GENESYS2_H */
-- 
2.43.0

