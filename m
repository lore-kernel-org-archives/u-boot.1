Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04422606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rcLXMUe3;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WaCOBpJQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C939B61C90;
	Fri,  4 Dec 2026 16:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Guvt53stCe9c; Fri,  4 Dec 2026 16:02:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84CC661C35
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400160;
	b=owukCzhu97Pn9NhPmGK+3EG1bu+HyMX1dv1ZK8F0cNWKdL+ThIQqf/ShBMa6nu/pG3vy
	 dR882b3BcxGayc/mc3llRyTQvN7lV9+tMRvE4iA3/2lxcRWHmbFX/4+16LeYtsRzD4Kbv
	 twqoqii1OtjTcXgJS9qNTMiH00KIvkt6SS5nh7mflWU5MZV1lin+c8dJJ8hW9kQO+xz5T
	 kzzH0jt+IhDqA9bKBvXp3S73S4cUB6B86otUFrNC/elFZ28OifBExAPRjNXvsfGgmSGv4
	 XoS/9ppm5P9CYCpvsQ8QbVVY/lTWkj35B2WTNTVN7NoOGpW5wAtxkcmZBIkfH0sG0XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400160;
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
	bh=sqKGLjrVum+gz1FWgMkseqJir/+i8LEukxz6h9zsq/M=;
	b=b109DDZccrrCXgpTOPB3JHaSTUmDifGIVLd8M/KeFb7JwPyD4SjAGtC1G+NU3mRreKRw
	 yd0YoeSHcHtye0TiCBrVZyBlRL7bEyw3bIEB1FFndjHfHmEktQ+B0lWArIWNjdOHlO4SY
	 78wBtHFb0ASC275lGW6+RTjRvIALv4GU6JU+7lpfgXJae0fwbgdHL0ZK6/t3DnNiIPsN9
	 3uzsaNdeJfH3BhbVUC1/7RXGPKRC4eAkan6E/Yacx5Tq05y5Mho2XwDy2KAsQY11A8Ujb
	 LQ/SUytyxUPMK7yJMON+0/k685zN/NJLVlARsPjcuL2ysrZP5XMooKGPazpQ5q328Fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400160;
	bh=sqKGLjrVum+gz1FWgMkseqJir/+i8LEukxz6h9zsq/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rcLXMUe36xNrlWjrTFkOHJWwtVMmEk5EefWAAEoC0VHvZ4X0yrBn6XR6NeTIxOhdJ
	 OraWWPRice1qHO+pizj+lISg2fdVHAXqyJGAVTj5+TjoRg+o6o1mlFI7By3yMWEXdU
	 XWkwPEeb4LAjnlo4JscOPjvXEgfIzJvuR7d7tH9b18glcbtpd5eUmTyR0+n3r7pcph
	 7yv3bCDr0S1uLvrV49l5uuAIAzGC3sUM3IJOawwjuISi1yNEJodpk8dcE3Y3vPJzD7
	 YoBfLgvUDBzB+k8/jqtPIA6QepoDLyppGyCy0Q8MQIZzZfbPvg591c6tGB4Y4gLwwz
	 S7Id9yqqcmgcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84CC661C35;
	Fri,  4 Dec 2026 16:02:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 899ACA11
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7023C40EBA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gytCn0PBfLv9 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:02:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1401240DD2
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
 header.s=selector1-NXP1-onmicrosoft-com header.b=WaCOBpJQ
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1401240DD2
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sqKGLjrVum+gz1FWgMkseqJir/+i8LEukxz6h9zsq/M=;
 b=WaCOBpJQBY0hfkCtslkoeQ75BVqRueiwhQH3PUMYzvhw9HLdYYRh35yUPff0LHKsqjOwEwruYKYyI5TmedDvuKmB3bi+PHq11yuUwvCergD/iLe9ihNaw4VRWvqfgQqWpcUL4pDp+zNYIDJtfoGSF5mjgWR+dvB5Iq5UQdtuY7UuQm14Dvkf+EStVTUvS/CT+lf8XpTfehaXndeMHGLdP/LRP9go6iM+YcvW1cy1t27LnvZgmFlSWmtL6Y327QU8u2JslOA1SBYypsvGXGq14iJs9Bz2JsFMr/wCVv4gXaXZRYu7HL1aRLpZIL19o2+X3LtKanG1slEwAUVzH/aqKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by DB8PR04MB7066.eurprd04.prod.outlook.com
 (2603:10a6:10:12e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:02:31 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:02:30 +0000
From: marouene.boubakri@oss.nxp.com
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v4 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
Date: Fri,  4 Dec 2026 17:16:28 +0100
Message-Id: <20261204161628.1007595-3-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
References: <20261204161628.1007595-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4PR10CA0001.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::17) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|DB8PR04MB7066:EE_
X-MS-Office365-Filtering-Correlation-Id: c5c6b763-4c35-4ceb-cbdd-08df52200050
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|19092799006|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022115727099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261102124527099003|261102130727099003|261009223027099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: ugtrRsfWEsfIeqzGRuuGCHgfrRN1ZIQOqmUKKqCsJggRoXTc1VajJ6foe/c5ZcS6ANBo6WVKjjIc6kzqc7eeVpPdArUkZebYkk5xut0C67cbknLWNnmRpDa07Ej40Y2lDDTCAk3/VYZ5NC1F/MSVxdpYkdV9lK7nmvU1E2FEMYB7oLzgx16lW2AkgQoiKUlEZaoam5tHnJTo+T+8YXgql1Qay6s+D4efPtw86M+tA+aiPYb1sfR4EqWvW0n6WLluYkgzaaV9w0NopJWQQpeqCakZ2V4ZI7pLPgZJ9cKv70qKD1YAy0vXaanFrvFJLUkO3c2ICZuAsMK7FDS7bgGqVeCyZFnUaLPhIhh8s0ChC3Ix67ENeFfdqKoekB+ciLSeUo7mS9KNsnaotjj0PTgDyTt+aSwFB3PjKhkfsqaJEQPX03e+sGS4W2LeOsvQQ2fCn2CyXrzB6uf91e+TUY9DvK5/Y90tT8UXJIdbxKzoB4xyGBzrMlvs4JR4/CQ0zpLKBdeiy/mrAo6r3wcR29VVxxHsZdL+XMKlmsstVRIHp3HVdxoxn9zIv6bX8lFPKhmxdYc2EKkVUi6Ku7uVsI0omPayTYX/Hpxd4mM+4kdRGNw1KWJ7HYSs1B1dJvO6H6KCPOWa1+/mEhhIk6HAPqwvsRFva2kwX9kF7cEV/YB8QjE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11203.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022115727099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102124527099003)(261102130727099003)(261009223027099003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Fk0AWtZzTuNJrbunmjWpXEezlbrobYiche3fvroXGy2yAgflqg9wzlsMFu96?=
 =?us-ascii?Q?dbmgZGtsCWKnl+Os4hrRfyIIF/wIQR6b2LDXbOAjlAq6357EV0yZyHzoxPvZ?=
 =?us-ascii?Q?uEqrnRK4awdqSJ7gDl4LNgFNUmZLCezP71iueKuk9tAilWlvVkmuuTweYKSI?=
 =?us-ascii?Q?J3S3RnFXXHyhoxsTRzwNIzwRE4t61Jgdb4zBOPPQDBaMfgY3j9qcp0EUuG/E?=
 =?us-ascii?Q?sO/ijaTwIq0eZRQthaqzf8bvec0mo40pdY2NkyYQ8MN62GSAT5gIvkZmeEtS?=
 =?us-ascii?Q?DI5zHqzOmXJtqgCf0Hr/1GIVsHJwiLx3eALY/veSju3vxF04Mn7YUpeHydHv?=
 =?us-ascii?Q?UOgtYhB07Yo08ACNJuHPFOjKAYZqZlTZwiG/uAGW/Tzv5RT9q3xXIitvIkG0?=
 =?us-ascii?Q?zVBM+tqig5fFGd1xA9guWm4ZMpEzYoXCH2cZKIRIdc9sxxM0+hlp/tZ4WR0C?=
 =?us-ascii?Q?5uHlmR0wc8Qv8izZE19QdMj0zTgtqaBz69oekdhYXyyyCBeXRsvWeOT44sS/?=
 =?us-ascii?Q?k3mDBmutBdNMaiGAc7t/fVFz96QjuPDai/jYBq5Ce+GSnxNKIs3k/SHZ4TpA?=
 =?us-ascii?Q?4RexQTeINOCSriJM80kkQgQ/hNGUhl6FJkg90+vwXC0TBxdNUGGiOMW457MX?=
 =?us-ascii?Q?8eHhvVR4DAn4IRuFYSFAAXCY11jfNtGMnj+gm1SB+dyv7YHYCTyZVkMGMZaO?=
 =?us-ascii?Q?jt5mji7Z21sGJYliKfhOXBflUe9MUvhAAonXUz/jVwhmR+tkPluLGiVsRhuU?=
 =?us-ascii?Q?fisx3XwjzJQE23BAy9kt26SFyO0JppmbZRRGyGEO1o0KRqgcJNIht5OHvvQ6?=
 =?us-ascii?Q?aQokaIwgmU8h4v0bts93d/CbBUB20D4zKXSY3rwe21zY+UbjWh69tDk3WIWp?=
 =?us-ascii?Q?ytAkddsWk6oIWhi6Iz+QCmIN5yX1UCWGbJpox4MgiHStl+bGRA3NfGPJn2ce?=
 =?us-ascii?Q?KwaCAcwFP4H/nEd4wlk3AjFekYtxfPBlCSkQHgBEiTRkPOE9qQt7N4KWVhM3?=
 =?us-ascii?Q?dm7N6FUKNMgdUmoCUvfGepFjgLYtcfZ06jnvM25twT7jZzizOcFgK1IN69D7?=
 =?us-ascii?Q?TO0pD6CvE7d+K82ntlGRv9LaEeYOSFwtREcV/yofibBF7lwXXBeHu+8UZWRX?=
 =?us-ascii?Q?s/N+8VKW5llndz9EnO8hBmJF/JI3qCah7HtuLVrjuMkjhcd8QwAp5Vmar5GM?=
 =?us-ascii?Q?YIL2fWL1U1avLX0+rYPMxZo4PcZHHfEQ+fYBkpBP243Q+ymOqeJDMODyzWaG?=
 =?us-ascii?Q?owhdZ+1IcOPBB8CIIMOUNZCDSOVafpma6+sQUJQTHAlJdrYeN4FnhJhXf5vd?=
 =?us-ascii?Q?V4V6reYDtwuV9niphH9MKEkDE8hDyJCUnCLtFK0nQLMXlEZ0ovNu63KgKz6M?=
 =?us-ascii?Q?BW6unUQxHpx3xKDi13A84v0dLolLUOo6t90KGgvUGzoG/cTUR6Bqtx+qD8RG?=
 =?us-ascii?Q?1CaJd+0eYHzOnaSskY2tAofmxCjHqUKJmqsWTME8wUG+biRqgBXF/2/J/o6O?=
 =?us-ascii?Q?qPJZMS1xloRyK/qY2kqonHUTlna13O0vYnPI46Hi22LaBYZW9dtXZWCzxiVp?=
 =?us-ascii?Q?bkSBwcoKGj2+CIi7HTmNcjHQce56ZoWn/w+Tmrc6NyDZkDysZPNrxaGPhHvU?=
 =?us-ascii?Q?l/5rUs3hZZinrmP2UIu1znwXq+Zk7y205VMEdq0dTGEM02bPrpxyJwPcaLT4?=
 =?us-ascii?Q?ppoa6VHkIbOvacZTp/jvrs6kPWVh4HnrypAZbyU+b/D2YGzovVkCqiHPQbgQ?=
 =?us-ascii?Q?y0GAGkmFDKnJzGpAf3S5XbowBCmKU7AMyD1aqkTq6CqpEMalnlVtg5wzA2a2?=
X-MS-Exchange-AntiSpam-MessageData-1: qaFzJD9TAmMV8w==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5c6b763-4c35-4ceb-cbdd-08df52200050
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:02:30.9569 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zwUi1OAZRfkEwWohEeoXLMFozushxH7yvmsa9aXynHWyKKLQj6JlpTm7YPUOU4VP6gsOQBXKYCnT6Lne4HT4kR75c5WGemLyDFXvKgzp2OepZ462/Nejy1j0U+2BI8V2ZJJykh6V2EM9iTAhyLHNBA==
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

Describe the two boot flows, the memory layout, how to build U-Boot for
the cv64a6 and cv32a6 configurations and how to prepare the SD card.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>
---

Notes:
    Changes in v4:
    - Rebase on u-boot/next
    - Building section: add the command that builds the 32-bit OpenSBI
      fw_dynamic.bin for the cv32a6 SPL variant, with the ISA string of the
      core, and refer to it in the payload variant (Raymond)
    - Add Raymond's Reviewed-by
    
    Changes in v3:
    - Booting section: replace the example log by one captured on the board,
      which boots Linux through standard boot and extlinux instead of
      stopping at the U-Boot prompt, and document that OpenSBI does not
      print its banner by default
    
    Changes in v2:
    - None

 doc/board/index.rst                     |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst | 193 ++++++++++++++++++++++++
 doc/board/openhwgroup/index.rst         |   9 ++
 3 files changed, 203 insertions(+)
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst

diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..e307ce53a64 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -45,6 +45,7 @@ Board-specific doc
    motorola/index
    nvidia/index
    nxp/index
+   openhwgroup/index
    openpiton/index
    ouya/index
    pegatron/index
diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgroup/cva6_genesys2.rst
new file mode 100644
index 00000000000..33e3c2e484e
--- /dev/null
+++ b/doc/board/openhwgroup/cva6_genesys2.rst
@@ -0,0 +1,193 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+CVA6 APU on Digilent Genesys 2
+==============================
+
+CVA6 is an application class RISC-V core maintained by the OpenHW Group. The
+CVA6 APU is the FPGA SoC built around it in the CVA6 repository
+(https://github.com/openhwgroup/cva6, ``corev_apu/fpga``). It targets the
+Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a Xilinx
+SPI controller connected to the SD card slot, a Xilinx GPIO block driving the
+LEDs and a lowRISC Ethernet controller.
+
+Two configurations of the core are supported:
+
+* ``cv64a6``: 64-bit core, ``rv64imafdc``, Sv39 MMU, 1 GiB of DDR3
+* ``cv32a6``: 32-bit core, ``rv32ima``, Sv32 MMU, 128 MiB of DDR3
+
+Boot flow
+---------
+
+The boot ROM of the CVA6 APU parses the GPT of the SD card, copies the first
+partition to DRAM at 0x80000000 and jumps to it. Two boot flows are
+supported from there, selected by the defconfig.
+
+With the ``*_spl_defconfig`` variants, the first partition holds the U-Boot
+SPL::
+
+    Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI (fw_dynamic) -> U-Boot (S-mode) -> Linux
+
+The SPL loads ``u-boot.itb`` from the FAT file system on the second partition
+of the SD card. This FIT image is generated by binman and contains OpenSBI
+``fw_dynamic``, U-Boot proper and the device tree. The SPL runs OpenSBI,
+which in turn starts U-Boot proper in S-mode with the device tree taken
+from the FIT.
+
+Memory layout::
+
+    0x80000000  U-Boot SPL
+    0x80100000  OpenSBI fw_dynamic
+    0x80400000  U-Boot proper
+    0x81000000  SPL BSS and malloc pool
+
+With the plain ``*_defconfig`` variants, the first partition holds OpenSBI
+``fw_payload`` with U-Boot proper embedded as its payload::
+
+    Boot ROM -> OpenSBI (fw_payload) -> U-Boot (S-mode) -> Linux
+
+U-Boot is then entered at 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and
+uses the device tree handed over by OpenSBI, which is the one the boot ROM
+provides.
+
+Building
+--------
+
+SPL variant
+~~~~~~~~~~~
+
+Build OpenSBI for the generic platform first and point ``OPENSBI`` at the
+resulting ``fw_dynamic.bin``:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot for the 64-bit core:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+For the 32-bit core, build a 32-bit OpenSBI. The cv32a6 implements neither
+the C nor the F and D extensions, which the default ``PLATFORM_RISCV_ISA`` of
+OpenSBI enables, so set it to match the core:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv32-linux-gnu- PLATFORM=generic \
+        PLATFORM_RISCV_XLEN=32 PLATFORM_RISCV_ISA=rv32ima_zicsr_zifencei
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot:
+
+.. code-block:: bash
+
+    make openhwgroup_cv32a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv32-linux-gnu-
+
+This produces ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
+
+OpenSBI payload variant
+~~~~~~~~~~~~~~~~~~~~~~~
+
+Build U-Boot proper alone:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+or ``openhwgroup_cv32a6_genesys2_defconfig`` with a 32-bit toolchain. Then
+build OpenSBI ``fw_payload`` with ``u-boot.bin`` as the payload:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic \
+        FW_PAYLOAD_PATH=<u-boot>/u-boot.bin
+
+For the 32-bit core, use the 32-bit toolchain and add the
+``PLATFORM_RISCV_XLEN`` and ``PLATFORM_RISCV_ISA`` settings given above.
+
+The default payload offsets (0x200000 for RV64, 0x400000 for RV32) match
+``CONFIG_TEXT_BASE`` of the two defconfigs. The resulting
+``fw_payload.bin`` is written to the first partition instead of the SPL.
+
+Flashing
+--------
+
+Create a GPT partition table on the SD card with:
+
+1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
+   OpenSBI ``fw_payload.bin`` with the U-Boot payload
+2. a FAT partition holding ``u-boot.itb`` (SPL variant only), the kernel
+   image, the device tree and an ``extlinux/extlinux.conf`` for the standard
+   boot flow
+3. the root file system
+
+For example:
+
+.. code-block:: bash
+
+    sgdisk --clear \
+        --new=1:2048:4095 --change-name=1:spl \
+        --new=2:4096:69631 --typecode=2:0700 --change-name=2:boot \
+        --new=3:69632:0 --typecode=3:8300 --change-name=3:rootfs \
+        /dev/sdX
+    dd if=spl/u-boot-spl.bin of=/dev/sdX1
+    mkfs.vfat /dev/sdX2
+    mount /dev/sdX2 /mnt
+    cp u-boot.itb Image cv64a6-genesys2.dtb /mnt
+    mkdir -p /mnt/extlinux
+
+With the following ``/mnt/extlinux/extlinux.conf``::
+
+    label linux
+        kernel /Image
+        fdt /cv64a6-genesys2.dtb
+        append root=/dev/mmcblk0p3 rootwait console=ttyS0,115200
+
+Booting
+-------
+
+Connect to the Genesys 2 UART at 115200 baud and power on the board. The SPL
+loads ``u-boot.itb`` and runs OpenSBI, which does not print its banner
+unless ``CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS`` is changed. U-Boot proper then
+runs the default boot command, ``bootflow scan``: standard boot finds
+``extlinux/extlinux.conf`` on the FAT partition and boots Linux::
+
+    U-Boot SPL 2026.10 (Nov 29 2026 - 01:00:51 +0100)
+    Trying to boot from MMC1
+
+
+    U-Boot 2026.10 (Nov 29 2026 - 01:00:51 +0100)
+
+    CPU:   openhwgroup,cv64a6
+    Model: OpenHW Group CVA6 cv64a6 on Digilent Genesys 2
+    DRAM:  1 GiB
+    Core:  19 devices, 13 uclasses, devicetree: separate
+    MMC:   spi@20000000:mmc@0: 0
+    Loading Environment from nowhere... OK
+    In:    serial@10000000
+    Out:   serial@10000000
+    Err:   serial@10000000
+    Net:   No ethernet found.
+    Hit any key to stop autoboot: 0
+    Cannot persist EFI variables without system partition
+    ** Booting bootflow '<NULL>' with efi_mgr
+    Loading Boot0000 'mmc 0' failed
+    EFI boot manager: Cannot load any image
+    Boot failed (err=-14)
+    ** Booting bootflow 'mmc@0.bootdev.part_2' with extlinux
+    1:      linux
+    Retrieving file: /Image
+    ...
+    Starting kernel ...
+
+The EFI boot manager is tried first and fails, which is expected as the SD
+card holds no EFI application. The kernel image is then read over SPI, which
+takes some time during which nothing is printed.
diff --git a/doc/board/openhwgroup/index.rst b/doc/board/openhwgroup/index.rst
new file mode 100644
index 00000000000..fe70360e1df
--- /dev/null
+++ b/doc/board/openhwgroup/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+OpenHW Group
+============
+
+.. toctree::
+   :maxdepth: 2
+
+   cva6_genesys2
-- 
2.43.0

