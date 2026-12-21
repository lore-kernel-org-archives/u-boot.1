Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F5E606A332
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pbUtp7nQ;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=OxAXTQi3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BFE1C60690;
	Mon, 21 Dec 2026 02:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EbKYm7ZsKMMx; Mon, 21 Dec 2026 02:41:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4309D60683
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820899;
	b=r78PLWvsMKWxrMEoAHxTE9p8tVFWy4/dNhNGNxnxW4782AO3ZYMZUd9f7U24ca4cedK6
	 Kfj4KppWN/jt+hg7/hYn4y+Ls1k3mMhCcswUucvdsJPEJJQupphkM2h2mBEBO74d84+CR
	 ZMstqN8Kj3EQu1SEXQhxrz+6KXZw1YItYs9RI1hWUUlQDFfgPWFf0s6A8BpxR3ZWTnvTr
	 +hO5Sdt3HUf2nA7gNAdHtPPwofVIHBj6RAREB+1DwieAbqCR/QoJFGWRUZFrHBB8Ty8c0
	 2WJgd9JBb+4BUzMfX4YbRnZxQI3m0RmDCRZPybEcisS/5S/Fk4KhgupDoJMXnFO4fnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820899;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Wen2nt0bzgLgzL4jbSBZhSNgeB8YDTr6R64VwYUdjj8=;
	b=js/MC9Is7zC15a56f4AvWmUFRQ312qxa0OCx6BsvAVd/td15FVHXSebzFVIF6tpVsXy8
	 riGO5jwCF8SwbB7GWNVcmBfPb9aqn9K5NxFDTGuOCZ9aaVbXGSeOj+f31aHiARysMHRLG
	 3r6NlRirUyV/UyGUKYAoGuJmqTRo+6RK91Q/B4vhNSKBsoN9d4MtlKV36/6RmFRXS4CZY
	 rMKQCH8P0gkuQc74UyVgrFP0YRL+TpfCD2+k7V8mjhPSYyxu5/JcmY65WcbdH48YL/rA/
	 KgWi+S61UNbbFRyNebUebaW1dYj5VjFLUW3XAjFUA4N9a7sjiDwNyFwETRHwWt6BnOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820899;
	bh=Wen2nt0bzgLgzL4jbSBZhSNgeB8YDTr6R64VwYUdjj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pbUtp7nQSAeAKAFMGegKC10Jg5+UflvG9wG0t5lrYYgu4e6rUJuYIXJn63L0GmGB2
	 cBR8AfcVhjkC+SBJA4udsDJN8+ciW7PSshxRS4UJ5kZ86yPIH4bR5NxcxxDnZ0CZL6
	 AVWRSCx7wVtQoJ1285RlnmBKyygIB12s5CuwEWw0udiQThftapIWRe47I0lpHFsT/N
	 hE3OcdRcOuEoDC1SUmPVVbep/ADjDtMY86nZ6av8LdOGBmqtpfbIjL/VvwogASKzN/
	 kYWMFNycZIjslG4t+CCSQ4KiRcs4NlKc+WDpxB/B9A8AJY8lZhl5m37HNkfy7Zqn6r
	 aCbtMyaYN5zBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4309D60683;
	Mon, 21 Dec 2026 02:41:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 332D6EC9
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 18A784006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TtglAQ-eH_8J for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EE8EF40074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=OxAXTQi3
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EE8EF40074
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wen2nt0bzgLgzL4jbSBZhSNgeB8YDTr6R64VwYUdjj8=;
 b=OxAXTQi3bjk1y4LKdHDp+RbOaLWh9INCITcE2xguGK3d7zfpp61Ay0aMMOEoRkYCXK+N7ZxB/HR+rreJOP6gQI7T3Yd1G9SV1t9gd1HGiCSHj+GdkFaKaBcDzyggLgW6BW8LyJ+jAc/tOZd1BBsSEirYgx+W6rTspMtCne9NyHlF1/gCJ/k8tcjrVvrux1h5LEyYibTULFVbb8Yw43mVzeN142WFNiYeO1jhdyc5xl70bvo0UWFtHF04JrX9CA+CrUTszWdUXnmF7PcHXucMAUGsTGyLGA/Vmjk6qlkZI6JdGgTeujTkSwj/UZVnVDli9dvgehOfhPZNpyyIovyuag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by MI9PR08MB051927.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:24 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:24 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 2/7] lwip: apps: fs: replace fs_ function name prefix with
 lwip_fs_ prefix to avoid conflicts with u-boot fs code
Date: Mon, 21 Dec 2026 05:40:48 +0300
Message-ID: <20261221024114.1233525-3-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|MI9PR08MB051927:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc5d940d-bd34-4b49-a6b2-f9ae27af38b6
request-id: 000578fa-9abe-4940-fc62-08df5f0be77d
X-MS-Office365-Filtering-Correlation-Id: 000578fa-9abe-4940-fc62-08df5f0be77d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|52116014|376014|366016|1800799024|261021123027099003|261021133027099003|261021121427099003|261021130227099003|261021135927099003|261009223027099003|10067099003|3023799007|261026135527099003|261026121527099003|261026130827099003|261022113327099003|261022105027099003|261022115727099003|261022075727099003|261026140227099003|261102123227099003|261028144727099003|11063799006|56012099006|6133799003|38350700014|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: tbXXR19rnmxXuOSmDvl7exIwzqE0kWfh2jEft0xBGwcpevhPKWc5y08I8fXMUkFSCZX3+3i9/ae1hsG1jp7+HgCpA5id3BN/5cdy9TA/h+/rfcoAvK/Zbsx8zleSyPitDlQzkSpYK6la4NSDJGXUoEHP1DKjU0wxDqSCLMJ6935JTE4wyqy496f5fGxRYzd1Q925sIOFMGpRFXaQiQDF9miVwA3bkmAMTJgvjmaEz+e75yJbslGoKEx0wQLbQk+SJP5kpwiOdjmMXqbGP2SN+htTgl4LhIDjEaE1aFHIiw6AgCt34RY7iqZ98Pw9y2ZBUyUpgeVtT/lqswKkxn3ShqjJhrDfSDXpTmG7WVYz25KUsicV5ksAsWFeR8td9wp4gcssH1z/kivgGZRlPZaLOY6JI9GVu6/YDclZjQSkRM5h46iyBqhAaQROSAfpAbWE0PQJyYFmQiQM2ibuOxxwLHXVkyUs50MJL3fg5dZdGYvs1PRpqF2ErC+NadBKA//LojDtnIABQspCqbEytHiZK4S4uYi4iqeW52QURHcN+fZy5Ggv50KmyjV7eOElyyMUw2i6CB1r4zJofDUo/9imOQtkbq/ciOXjk+UFefLZThg8iOtGHIi3PtvA7kEU26F1P/2td40y/wBnrwQ8C4zfk9TShO8ZGgx/GGyMadX/z55ce80ikYVhK+HMrE4B3V8VJTnur5DmYmMr8uPYoPZBRAMezH4/alxL1ObLxoXT++U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(52116014)(376014)(366016)(1800799024)(261021123027099003)(261021133027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261009223027099003)(10067099003)(3023799007)(261026135527099003)(261026121527099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022115727099003)(261022075727099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(6133799003)(38350700014)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3htxV8BBHwBe56NIKdquNKLrVVvjIIh5P/TeTrmK1ce5Xj8fOIz+o1v+ZyPu?=
 =?us-ascii?Q?ANhD+qgIwS+sJO+MpQyEP+mFnoYf3saQ9WBosY9vU4rOJHwhcb8kkieMn7pA?=
 =?us-ascii?Q?Xo8zDEyGdxnvSlUKfW2s8wqJI/CfTqpY+cfiw+H5S+G7svaHh7Jufq0+sKCm?=
 =?us-ascii?Q?dxTqUYZExenc/n/LyXg4pJNA8xRZKRxIcEyY1Z2q81daIQQ+yTjNwNkSm8My?=
 =?us-ascii?Q?3pRCZ3ve9HMXj1xcnJKNSUbqV0QFZzvwtk9TQZbgxNYb/VxWHsS/HDAXhjRM?=
 =?us-ascii?Q?N6yhijM7/0UkiBkd9y2ZAMUAYpiwuatbWoKkmmyJHL6x/ntWrU2y4I6EeHZ+?=
 =?us-ascii?Q?g5wNlkxtazYqScPofFsQPhRC3p5n3uKMRSCBhlBFlyBqEK6wfr15R9XWYN+b?=
 =?us-ascii?Q?gJbpnGtblH6j4CkJRJxIgmALea6+BS148A6RleLOvjtbbTExqmSbYlSTK1lC?=
 =?us-ascii?Q?q4y7W3aDl8Md2sJOnxKylNKRmgsepgqqIddTYrLFS3UhxKVMQEq0fSc8kFpC?=
 =?us-ascii?Q?oZHpWv2SnfW9AEw8L9xS+wwf0N3w7EGMiuyVWwbJV4rr4mdNKT42WLdHnHsR?=
 =?us-ascii?Q?mAnL5W1oFKoNd6yTShMMkjoHMvmzDEtLRQzUKxRdxim3uw9SUKlZ3Dy/WNJg?=
 =?us-ascii?Q?cavS/uckqFDdfE5HhB4XVjocBEPJSDvbH39tQeDerd7g8xDxRp2MHlByFA8L?=
 =?us-ascii?Q?kcGTaVap1JzsNOnHYkWA3L4rsEBkFDHrHP/Hnsd0rwNF16o+D6XhkzXneLyk?=
 =?us-ascii?Q?Vm2r/4QRIXaHVKQSINxsoLZZB9fZK8UynbizUHTzvuBAz9O91qNx1uokIDrU?=
 =?us-ascii?Q?BqUKVLuveQtzoU5wN3MOHaL57N4nuXdeNxMDVXvw1o5CzyVMAifsCLSK/FbR?=
 =?us-ascii?Q?j1eGCkV8np8LpaTH8lk1OLNsMMEQYc2z+xnPlnAGQvNmMHefXhFNHmBJb+g8?=
 =?us-ascii?Q?n3z+7Cck4RTOH+kMuWrPzaGPo+GB7OfRRtoCBpMS+r1FXgOxR0m5E2q4Z7Uz?=
 =?us-ascii?Q?Y4XkERwwbPJYWnKZQm1m0SgrzOTI9e77vOttLvL3/bi34vH8pBCbMlYlNUyn?=
 =?us-ascii?Q?QjjVOKvqJ2dGsPrNDEhV3b3FqyWHvVxcO7GGgghGqrbDBnLtilqF/GCm1twC?=
 =?us-ascii?Q?CeW4vk8VJAJBHXWyZqANz0XJPrXtUXbmGwlXnDB1TsmEcWRcJkvYZ8g+drgB?=
 =?us-ascii?Q?7WqMmVpQxTTRWC7yrRkfOU+ZIOSOhF8g4RO01ENEKBNSd/4TPMw9Mwhe2oxL?=
 =?us-ascii?Q?BXUvO0xsRbIP9ZxX5tGuH8GnmYK8P8k6vyDWRQRx0qqJ6sZIhboaVHQwfk9O?=
 =?us-ascii?Q?XnIWQ9V7TJw8VgREvmWXoHV5TWqKz4H3maGSPdYuAK11TjPgUgszhk1NPqMF?=
 =?us-ascii?Q?tg8T85NMg8rylEaOKs56SI2xa1QTQhz9+yF06Ke6yAfmU4jPXJpy8tWDBVW1?=
 =?us-ascii?Q?Y7NtYOcc1YNCBuoRTFFKADR6mp51zsB9SeOlVR04npvpkSO5/VHrap/lnk2q?=
 =?us-ascii?Q?JR0VM3zCpN/czWZzuHetAeqp3IzgfB5KlQz1xonM0d53Qc2J81Hy+OUSnMe9?=
 =?us-ascii?Q?cfthI+1JMQ5ba4nw5SXLRL8WuRT8cZWS06EHzsKeT2h2hEPrLEca/ySIoWVr?=
 =?us-ascii?Q?mE7xjsxWusv4mdZkyobSVfsN/1MrcYMliXmPdhK8CdGKJE/hd7TS+beUNAko?=
 =?us-ascii?Q?GJrqXKFZPTRkbRV92ie9VHQESBABN1rkLCY5mOzcXyznFQw/xF80ixP8A4m/?=
 =?us-ascii?Q?ZYQSDCq7GClMms3gQsw14BAYbxQMOIA=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 000578fa-9abe-4940-fc62-08df5f0be77d
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:24.4692 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OsctZfhbwbB7bO0Ec85FdUFPSRA32PXDFW4hTFTujElKo6xLblTBpjDftkq4dmvgrL5WvChnMTb/8UpV8qZ8ZrHD7jCb+mKfw8dIEMKeumc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB051927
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lwip httpd server can't be built because of fs_close() function is
already defined in fs/fs.c.

Lets rename all lwip's fs_* functions to lwip_fs_* to avoid this and
future conflicts.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 lib/lwip/lwip/src/apps/http/fs.c              | 28 ++++++++--------
 lib/lwip/lwip/src/apps/http/httpd.c           | 32 +++++++++----------
 lib/lwip/lwip/src/include/lwip/apps/fs.h      | 28 ++++++++--------
 lib/lwip/lwip/src/include/lwip/apps/httpd.h   |  2 +-
 .../lwip/src/include/lwip/apps/httpd_opts.h   | 20 ++++++------
 5 files changed, 55 insertions(+), 55 deletions(-)

diff --git a/lib/lwip/lwip/src/apps/http/fs.c b/lib/lwip/lwip/src/apps/http/fs.c
index e12e314e200..e36d3951d78 100644
--- a/lib/lwip/lwip/src/apps/http/fs.c
+++ b/lib/lwip/lwip/src/apps/http/fs.c
@@ -40,7 +40,7 @@
 
 /*-----------------------------------------------------------------------------------*/
 err_t
-fs_open(struct fs_file *file, const char *name)
+lwip_fs_open(struct fs_file *file, const char *name)
 {
   const struct fsdata_file *f;
 
@@ -49,7 +49,7 @@ fs_open(struct fs_file *file, const char *name)
   }
 
 #if LWIP_HTTPD_CUSTOM_FILES
-  if (fs_open_custom(file, name)) {
+  if (lwip_fs_open_custom(file, name)) {
     file->flags |= FS_FILE_FLAGS_CUSTOM;
     return ERR_OK;
   }
@@ -69,7 +69,7 @@ fs_open(struct fs_file *file, const char *name)
       file->pextension = NULL;
 #endif /* LWIP_HTTPD_FILE_EXTENSION */
 #if LWIP_HTTPD_FILE_STATE
-      file->state = fs_state_init(file, name);
+      file->state = lwip_fs_state_init(file, name);
 #endif /* #if LWIP_HTTPD_FILE_STATE */
       return ERR_OK;
     }
@@ -80,15 +80,15 @@ fs_open(struct fs_file *file, const char *name)
 
 /*-----------------------------------------------------------------------------------*/
 void
-fs_close(struct fs_file *file)
+lwip_fs_close(struct fs_file *file)
 {
 #if LWIP_HTTPD_CUSTOM_FILES
   if ((file->flags & FS_FILE_FLAGS_CUSTOM) != 0) {
-    fs_close_custom(file);
+    lwip_fs_close_custom(file);
   }
 #endif /* LWIP_HTTPD_CUSTOM_FILES */
 #if LWIP_HTTPD_FILE_STATE
-  fs_state_free(file, file->state);
+  lwip_fs_state_free(file, file->state);
 #endif /* #if LWIP_HTTPD_FILE_STATE */
   LWIP_UNUSED_ARG(file);
 }
@@ -96,10 +96,10 @@ fs_close(struct fs_file *file)
 #if LWIP_HTTPD_DYNAMIC_FILE_READ
 #if LWIP_HTTPD_FS_ASYNC_READ
 int
-fs_read_async(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg)
+lwip_fs_read_async(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg)
 #else /* LWIP_HTTPD_FS_ASYNC_READ */
 int
-fs_read(struct fs_file *file, char *buffer, int count)
+lwip_fs_read(struct fs_file *file, char *buffer, int count)
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
 {
   int read;
@@ -113,9 +113,9 @@ fs_read(struct fs_file *file, char *buffer, int count)
 #if LWIP_HTTPD_CUSTOM_FILES
   if ((file->flags & FS_FILE_FLAGS_CUSTOM) != 0) {
 #if LWIP_HTTPD_FS_ASYNC_READ
-    return fs_read_async_custom(file, buffer, count, callback_fn, callback_arg);
+    return lwip_fs_read_async_custom(file, buffer, count, callback_fn, callback_arg);
 #else /* LWIP_HTTPD_FS_ASYNC_READ */
-    return fs_read_custom(file, buffer, count);
+    return lwip_fs_read_custom(file, buffer, count);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
   }
 #endif /* LWIP_HTTPD_CUSTOM_FILES */
@@ -134,13 +134,13 @@ fs_read(struct fs_file *file, char *buffer, int count)
 /*-----------------------------------------------------------------------------------*/
 #if LWIP_HTTPD_FS_ASYNC_READ
 int
-fs_is_file_ready(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg)
+lwip_fs_is_file_ready(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg)
 {
   if (file != NULL) {
 #if LWIP_HTTPD_FS_ASYNC_READ
 #if LWIP_HTTPD_CUSTOM_FILES
-    if (!fs_canread_custom(file)) {
-      if (fs_wait_read_custom(file, callback_fn, callback_arg)) {
+    if (!lwip_fs_canread_custom(file)) {
+      if (lwip_fs_wait_read_custom(file, callback_fn, callback_arg)) {
         return 0;
       }
     }
@@ -155,7 +155,7 @@ fs_is_file_ready(struct fs_file *file, fs_wait_cb callback_fn, void *callback_ar
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
 /*-----------------------------------------------------------------------------------*/
 int
-fs_bytes_left(struct fs_file *file)
+lwip_fs_bytes_left(struct fs_file *file)
 {
   return file->len - file->index;
 }
diff --git a/lib/lwip/lwip/src/apps/http/httpd.c b/lib/lwip/lwip/src/apps/http/httpd.c
index 3e9d2348ea9..e05019b477f 100644
--- a/lib/lwip/lwip/src/apps/http/httpd.c
+++ b/lib/lwip/lwip/src/apps/http/httpd.c
@@ -510,7 +510,7 @@ http_state_eof(struct http_state *hs)
     LWIP_DEBUGF(HTTPD_DEBUG_TIMING, ("httpd: needed %"U32_F" ms to send file of %d bytes -> %"U32_F" bytes/sec\n",
                                      ms_needed, hs->handle->len, ((((u32_t)hs->handle->len) * 10) / needed)));
 #endif /* LWIP_HTTPD_TIMING */
-    fs_close(hs->handle);
+    lwip_fs_close(hs->handle);
     hs->handle = NULL;
   }
 #if LWIP_HTTPD_DYNAMIC_FILE_READ
@@ -1120,7 +1120,7 @@ http_check_eof(struct altcp_pcb *pcb, struct http_state *hs)
     http_eof(pcb, hs);
     return 0;
   }
-  bytes_left = fs_bytes_left(hs->handle);
+  bytes_left = lwip_fs_bytes_left(hs->handle);
   if (bytes_left <= 0) {
     /* We reached the end of the file so this request is done. */
     LWIP_DEBUGF(HTTPD_DEBUG, ("End of file.\n"));
@@ -1165,9 +1165,9 @@ http_check_eof(struct altcp_pcb *pcb, struct http_state *hs)
   LWIP_DEBUGF(HTTPD_DEBUG, ("Trying to read %d bytes.\n", count));
 
 #if LWIP_HTTPD_FS_ASYNC_READ
-  count = fs_read_async(hs->handle, hs->buf, count, http_continue, hs);
+  count = lwip_fs_read_async(hs->handle, hs->buf, count, http_continue, hs);
 #else /* LWIP_HTTPD_FS_ASYNC_READ */
-  count = fs_read(hs->handle, hs->buf, count);
+  count = lwip_fs_read(hs->handle, hs->buf, count);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
   if (count < 0) {
     if (count == FS_READ_DELAYED) {
@@ -1607,7 +1607,7 @@ http_send(struct altcp_pcb *pcb, struct http_state *hs)
 #if LWIP_HTTPD_FS_ASYNC_READ
   /* Check if we are allowed to read from this file.
      (e.g. SSI might want to delay sending until data is available) */
-  if (!fs_is_file_ready(hs->handle, http_continue, hs)) {
+  if (!lwip_fs_is_file_ready(hs->handle, http_continue, hs)) {
     return 0;
   }
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
@@ -1649,7 +1649,7 @@ http_send(struct altcp_pcb *pcb, struct http_state *hs)
     data_to_send = http_send_data_nonssi(pcb, hs);
   }
 
-  if ((hs->left == 0) && (fs_bytes_left(hs->handle) <= 0)) {
+  if ((hs->left == 0) && (lwip_fs_bytes_left(hs->handle) <= 0)) {
     /* We reached the end of the file so this request is done.
      * This adds the FIN flag right into the last data segment. */
     LWIP_DEBUGF(HTTPD_DEBUG, ("End of file.\n"));
@@ -1683,11 +1683,11 @@ http_find_error_file(struct http_state *hs, u16_t error_nr)
     uri2 = "/400.htm";
     uri3 = "/400.shtml";
   }
-  if (fs_open(&hs->file_handle, uri1) == ERR_OK) {
+  if (lwip_fs_open(&hs->file_handle, uri1) == ERR_OK) {
     uri = uri1;
-  } else if (fs_open(&hs->file_handle, uri2) == ERR_OK) {
+  } else if (lwip_fs_open(&hs->file_handle, uri2) == ERR_OK) {
     uri = uri2;
-  } else if (fs_open(&hs->file_handle, uri3) == ERR_OK) {
+  } else if (lwip_fs_open(&hs->file_handle, uri3) == ERR_OK) {
     uri = uri3;
   } else {
     LWIP_DEBUGF(HTTPD_DEBUG, ("Error page for error %"U16_F" not found\n",
@@ -1713,15 +1713,15 @@ http_get_404_file(struct http_state *hs, const char **uri)
   err_t err;
 
   *uri = "/404.html";
-  err = fs_open(&hs->file_handle, *uri);
+  err = lwip_fs_open(&hs->file_handle, *uri);
   if (err != ERR_OK) {
     /* 404.html doesn't exist. Try 404.htm instead. */
     *uri = "/404.htm";
-    err = fs_open(&hs->file_handle, *uri);
+    err = lwip_fs_open(&hs->file_handle, *uri);
     if (err != ERR_OK) {
       /* 404.htm doesn't exist either. Try 404.shtml instead. */
       *uri = "/404.shtml";
-      err = fs_open(&hs->file_handle, *uri);
+      err = lwip_fs_open(&hs->file_handle, *uri);
       if (err != ERR_OK) {
         /* 404.htm doesn't exist either. Indicate to the caller that it should
          * send back a default 404 page.
@@ -1956,7 +1956,7 @@ void httpd_post_data_recved(void *connection, u16_t recved_len)
 
 #if LWIP_HTTPD_FS_ASYNC_READ
 /** Try to send more data if file has been blocked before
- * This is a callback function passed to fs_read_async().
+ * This is a callback function passed to lwip_fs_read_async().
  */
 static void
 http_continue(void *connection)
@@ -2259,7 +2259,7 @@ http_find_file(struct http_state *hs, const char *uri, int is_09)
         file_name = httpd_default_filenames[loop].name;
       }
       LWIP_DEBUGF(HTTPD_DEBUG | LWIP_DBG_TRACE, ("Looking for %s...\n", file_name));
-      err = fs_open(&hs->file_handle, file_name);
+      err = lwip_fs_open(&hs->file_handle, file_name);
       if (err == ERR_OK) {
         uri = file_name;
         file = &hs->file_handle;
@@ -2302,7 +2302,7 @@ http_find_file(struct http_state *hs, const char *uri, int is_09)
 
     LWIP_DEBUGF(HTTPD_DEBUG | LWIP_DBG_TRACE, ("Opening %s\n", uri));
 
-    err = fs_open(&hs->file_handle, uri);
+    err = lwip_fs_open(&hs->file_handle, uri);
     if (err == ERR_OK) {
       file = &hs->file_handle;
     } else {
@@ -2394,7 +2394,7 @@ http_init_file(struct http_state *hs, struct fs_file *file, int is_09, const cha
     LWIP_ASSERT("File length must be positive!", (file->len >= 0));
 #if LWIP_HTTPD_CUSTOM_FILES
     if (((file->flags & FS_FILE_FLAGS_CUSTOM) != 0) && (file->data == NULL)) {
-      /* custom file, need to read data first (via fs_read_custom) */
+      /* custom file, need to read data first (via lwip_fs_read_custom) */
       hs->left = 0;
     } else
 #endif /* LWIP_HTTPD_CUSTOM_FILES */
diff --git a/lib/lwip/lwip/src/include/lwip/apps/fs.h b/lib/lwip/lwip/src/include/lwip/apps/fs.h
index 82b219a9706..0aeb1641d27 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/fs.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/fs.h
@@ -86,25 +86,25 @@ struct fs_file {
 typedef void (*fs_wait_cb)(void *arg);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
 
-err_t fs_open(struct fs_file *file, const char *name);
-void fs_close(struct fs_file *file);
+err_t lwip_fs_open(struct fs_file *file, const char *name);
+void lwip_fs_close(struct fs_file *file);
 #if LWIP_HTTPD_DYNAMIC_FILE_READ
 #if LWIP_HTTPD_FS_ASYNC_READ
-int fs_read_async(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg);
+int lwip_fs_read_async(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg);
 #else /* LWIP_HTTPD_FS_ASYNC_READ */
-int fs_read(struct fs_file *file, char *buffer, int count);
+int lwip_fs_read(struct fs_file *file, char *buffer, int count);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
 #endif /* LWIP_HTTPD_DYNAMIC_FILE_READ */
 #if LWIP_HTTPD_FS_ASYNC_READ
-int fs_is_file_ready(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg);
+int lwip_fs_is_file_ready(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
-int fs_bytes_left(struct fs_file *file);
+int lwip_fs_bytes_left(struct fs_file *file);
 
 #if LWIP_HTTPD_FILE_STATE
 /** This user-defined function is called when a file is opened. */
-void *fs_state_init(struct fs_file *file, const char *name);
+void *lwip_fs_state_init(struct fs_file *file, const char *name);
 /** This user-defined function is called when a file is closed. */
-void fs_state_free(struct fs_file *file, void *state);
+void lwip_fs_state_free(struct fs_file *file, void *state);
 #endif /* #if LWIP_HTTPD_FILE_STATE */
 
 struct fsdata_file {
@@ -121,14 +121,14 @@ struct fsdata_file {
 
 #if LWIP_HTTPD_CUSTOM_FILES
 /* Prototypes required to implement custom files as fs addon */
-int fs_open_custom(struct fs_file *file, const char *name);
-void fs_close_custom(struct fs_file *file);
+int lwip_fs_open_custom(struct fs_file *file, const char *name);
+void lwip_fs_close_custom(struct fs_file *file);
 #if LWIP_HTTPD_FS_ASYNC_READ
-u8_t fs_canread_custom(struct fs_file *file);
-u8_t fs_wait_read_custom(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg);
-int fs_read_async_custom(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg);
+u8_t lwip_fs_canread_custom(struct fs_file *file);
+u8_t lwip_fs_wait_read_custom(struct fs_file *file, fs_wait_cb callback_fn, void *callback_arg);
+int lwip_fs_read_async_custom(struct fs_file *file, char *buffer, int count, fs_wait_cb callback_fn, void *callback_arg);
 #else /* LWIP_HTTPD_FS_ASYNC_READ */
-int fs_read_custom(struct fs_file *file, char *buffer, int count);
+int lwip_fs_read_custom(struct fs_file *file, char *buffer, int count);
 #endif /* LWIP_HTTPD_FS_ASYNC_READ */
 #endif /* LWIP_HTTPD_CUSTOM_FILES */
 
diff --git a/lib/lwip/lwip/src/include/lwip/apps/httpd.h b/lib/lwip/lwip/src/include/lwip/apps/httpd.h
index 1ecdd743c2d..dc91dec369b 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/httpd.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/httpd.h
@@ -109,7 +109,7 @@ struct fs_file;
 /** Define this generic CGI handler in your application.
  * It is called once for every URI with parameters.
  * The parameters can be stored to the object passed as connection_state, which
- * is allocated to file->state via fs_state_init() from fs_open() or fs_open_custom().
+ * is allocated to file->state via lwip_fs_state_init() from lwip_fs_open() or lwip_fs_open_custom().
  * Content creation via SSI or complete dynamic files can retrieve the CGI params from there.
  */
 extern void httpd_cgi_handler(struct fs_file *file, const char* uri, int iNumParams,
diff --git a/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h b/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
index 2b66e671129..6bc06017246 100644
--- a/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
+++ b/lib/lwip/lwip/src/include/lwip/apps/httpd_opts.h
@@ -54,9 +54,9 @@
  *
  * This old style CGI support works by registering an array of URLs and
  * associated CGI handler functions (@ref http_set_cgi_handlers).
- * This list is scanned just before fs_open is called from request handling.
+ * This list is scanned just before lwip_fs_open is called from request handling.
  * The handler can return a new URL that is used internally by the httpd to
- * load the returned page (passed to fs_open).
+ * load the returned page (passed to lwip_fs_open).
  *
  * Use this CGI type e.g. to execute specific actions and return a page that
  * does not depend on the CGI parameters.
@@ -68,7 +68,7 @@
 /** Set this to 1 to support CGI (new style).
  *
  * This new style CGI support works by calling a global function
- * (@ref tCGIHandler) for all URLs that are found. fs_open is called first
+ * (@ref tCGIHandler) for all URLs that are found. lwip_fs_open is called first
  * and the URL can not be written by the CGI handler. Instead, this handler gets
  * passed the http file state, an object where it can store information derived
  * from the CGI URL or parameters. This file state is later passed to SSI, so
@@ -350,19 +350,19 @@
 /*------------------- FS OPTIONS -------------------*/
 
 /** Set this to 1 and provide the functions:
- * - "int fs_open_custom(struct fs_file *file, const char *name)"
+ * - "int lwip_fs_open_custom(struct fs_file *file, const char *name)"
  *    Called first for every opened file to allow opening files
  *    that are not included in fsdata(_custom).c
- * - "void fs_close_custom(struct fs_file *file)"
- *    Called to free resources allocated by fs_open_custom().
+ * - "void lwip_fs_close_custom(struct fs_file *file)"
+ *    Called to free resources allocated by lwip_fs_open_custom().
  */
 #if !defined LWIP_HTTPD_CUSTOM_FILES || defined __DOXYGEN__
 #define LWIP_HTTPD_CUSTOM_FILES       0
 #endif
 
-/** Set this to 1 to support fs_read() to dynamically read file data.
+/** Set this to 1 to support lwip_fs_read() to dynamically read file data.
  * Without this (default=off), only one-block files are supported,
- * and the contents must be ready after fs_open().
+ * and the contents must be ready after lwip_fs_open().
  */
 #if !defined LWIP_HTTPD_DYNAMIC_FILE_READ || defined __DOXYGEN__
 #define LWIP_HTTPD_DYNAMIC_FILE_READ  0
@@ -375,7 +375,7 @@
 #define LWIP_HTTPD_FILE_STATE         0
 #endif
 
-/** Set this to 1 to add the pextension field to the fs_file structure.
+/** Set this to 1 to add the pextension field to the lwip_fs_file structure.
  * This is included here to retain compatibility with legacy code that
  * relies on the presence of the pextension field.
  * New code should use LWIP_HTTPD_FILE_STATE instead.
@@ -393,7 +393,7 @@
 #endif
 
 /** LWIP_HTTPD_FS_ASYNC_READ==1: support asynchronous read operations
- * (fs_read_async returns FS_READ_DELAYED and calls a callback when finished).
+ * (lwip_fs_read_async returns FS_READ_DELAYED and calls a callback when finished).
  */
 #if !defined LWIP_HTTPD_FS_ASYNC_READ || defined __DOXYGEN__
 #define LWIP_HTTPD_FS_ASYNC_READ      0
-- 
2.53.0

