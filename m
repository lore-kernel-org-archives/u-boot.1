Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC683606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GGjFUrJN;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=d/z0HnC5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8DDDA80ADC;
	Mon, 21 Dec 2026 02:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ULd9SjFUKw2Z; Mon, 21 Dec 2026 02:41:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D33C480C25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820901;
	b=c088GGcppfiO7JTq2AX8FY/h2ReQ4UiKyb3XvJWreih8sxdt2mW58EtGSWbf/MKC1XnO
	 epgezpdr4iEuefxUte6HFQmXpUQKCg0TbQLDkigHUIhe8lDRcu5qfJZO1Sejr8VK37gZz
	 EUWRJOen19VXRkuxGshEsTjxyCgOQ53fkTLT9gpDIDqO7eWdMz/OJCTbxABn9bzmwY141
	 W5vJFOwXtsZxbGp3fh/fcMGyEGKyuYX7bXhLOq3E0Z5FQLCukcZ8Y+DyoRsgHXwJUDDSA
	 qIcZVSR8ic4HJt5/F/MiRqo653n0yhGSuohjgzqzt1rXjWQGdykEcMxB5Ji1IKZkIVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820901;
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
	bh=2/SkK0ey7q6Y7BS2toQxFCjOBgKaUXtmi4k0DboNMcc=;
	b=ckDd36+5CQueYXNwU8UcTT1ZwF5P6/Gn8qBLefoNTpiN6z7hz6eL5mt2kgHLRQWNVGSW
	 NLYl9BowF2VMUhmYLC96GgOEz5vniZvvuKMVtShK42nW34CdaTPAg9yQBq0n1XAULymCR
	 7AKtOcAWwHuh5/iOxa8ufuYJ5BfpdgsiPwO/bJtiR5BaxULjykurwjJ8ttNK5ya6tMw5i
	 VUDFH7sK7sj00fGIOruOXjCBTANrWhbPaFpFn0eXMkEtzy6sGc6gkSnAWuiofTyhl25ju
	 oLfpzohizNJOq2dWaKlG/DvSmAhaXd0uJDs9rSSO5VlgRobIZmVLxjPSU4dJFHU3Psw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820901;
	bh=2/SkK0ey7q6Y7BS2toQxFCjOBgKaUXtmi4k0DboNMcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GGjFUrJNYSvd17ZkaIthSvZCpi7GvQQu6q6bhUz5hrVNxbMQ7m3MagRNeOiJGqQB4
	 RTp7rbmJc6xnWOqjLOw5YyxgoxPmzLWauTB9VkUmwsdFifvR5ZCCESFHHEe3QyyNsX
	 kr8mQ6zZlfzTWbCwiqawYZXtsHAwGrhD1574T/8pI3PZlpAq6UrZkDMRf1x9jZ833L
	 p3W3MSt+sXqZaLHVH/3H5GZNqaFMffQbCBfj9fjZ7J9L/dG8riDlMUEufa97GDZQTv
	 eyuCmEBx9+GLPE7Y9Nwt3ivJEpZT11OMVRo2gVPggaoHVtB7oyrC/VYZH0hENlq2yn
	 E4ECTuks0RjYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D33C480C25;
	Mon, 21 Dec 2026 02:41:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A1A4E330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7BB0D405DC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fhUA-ESFmoZH for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C086405F0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=d/z0HnC5
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C086405F0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2/SkK0ey7q6Y7BS2toQxFCjOBgKaUXtmi4k0DboNMcc=;
 b=d/z0HnC51c0AkyWuo1TbOrKNuymvvg8vDdet9mosg2+OBqkgjzA2aS11J0E6A60BHz/H2r6rHL56E0bFXmgWwTrD5PUVoj3gYC4W/9n718fjJviWkL3qZm1MeTL+q6zAAIuOtx/9l0uHm8G/io/mWxOexr8HMbQFBZG++BuMZVqrxE7r3BkqSz0slS+rIqLd82Ab8BVIwT0CRVZZ1nk9mO/ZFHhw21ma2/yBybRN8OGqg60Rn8eHIBAPv0YFgy2v3KbQr6WRZ//3AdFNRcrUtK35XsdCs+ULLv6NIVroQGrd+TQfbO0blQy8hNq5Lgd60SKdRsD06cXgflmny8dXkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DB4PR08MB9239.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:27 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:27 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 5/7] lwip: apps: add support of httpd server
Date: Mon, 21 Dec 2026 05:40:51 +0300
Message-ID: <20261221024114.1233525-6-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DB4PR08MB9239:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5bb4ae73-1158-4be0-a2ab-5a40eb962eb0
request-id: 64ac9373-f08b-4f36-a8ab-08df5f0be97b
X-MS-Office365-Filtering-Correlation-Id: 64ac9373-f08b-4f36-a8ab-08df5f0be97b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|52116014|1800799024|23010399003|56012099006|11063799006|38350700014|18002099003|22082099003|10067099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: o2YnJnp/FEqwil02QGcJReCdPDsuvGbz7MNlnmpON+GYJk3G4Qs8PqzyTTmfn4mwHeSMIxGMkR6mKF3V3+CLorJypxEcUI4z8v/EVL1YP4MAQzP+iBgNyvl9tpN0Xge6OGtxvSTE5Y/RMVxTvnxNXJiV5QgwpYgnAKkdc1hitl1sP9wFc8pqrMVB0rYD47sgtQHtcwhd64zxii8wfFETJH3fqvRDupLB31PEAB7//S7JRgFv6xE4r42nfZB8BKG8bn3+3WsaXjFi7elYtwgvTT6XSlzjo5OQ7GVfj2gU3c4Q+8Un2GTrAa405oOZJBh5o+TTrDEKWULhNEXm2frukF6F9S9SAbu7f61sVZeyIIn1g72gJpYRMEzE96JN3+ixSA7ipyktodSEqKfc0KN72BiF+NcsSZA4Nowb1mjIY/doMhEpweHHbkeMAW+B04wMvoeX97MumrlUKeZLdQb+7OAeSTXuXR0yMIv8m7pR5qT5RVhgSLdAyZgvCxPHAgupBAzuJ9kDj1a0gapt+fPkHA4W7+DnjqNoGA39mJF0HRSyBkF0J5bNE0NSBVVel+q1oLuWUi+7JUVUrYeCnDE1YypKVl7S9GexCQ/r4ksGv4001YFlVwZqh6BBMOzAGzyJQG7GAAr4mUVKIQzoqEZ70Ux3zbgm1GlTOcBRIe79N7aEehkId2gos1JtpXN26Gt2kIQIO5kPhAhPjpRKPhxBbw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(52116014)(1800799024)(23010399003)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7TqzYvFPXelYgsEX5R1d+cpk2c/3PM7W6wQhr6i13fuZuh6xaovWCB434siU?=
 =?us-ascii?Q?hBlMaXGlWoVLiAblm75V1+VraD7LryNl+F6EmE7QLZ8a0aeHsaLO71YndT8d?=
 =?us-ascii?Q?EEkXAK3D089DTMuwe4XVVxGG9rvTzMIt9QTgETVQJul8oJexQWcLYbD59gwJ?=
 =?us-ascii?Q?diucIWGhuv07lFr0IY5PodiNOFYpIPjTGxPMsF6RwAFQ/7r1Wbz3CpP5itoC?=
 =?us-ascii?Q?HrmK63OF3u2DADe2VsD2YnYeNI93ioJwPtwg10eBDWvBMT6wqa24s1Af5V1Z?=
 =?us-ascii?Q?i+dnXJSFwIv51JHlUGcWnXHbuEm+wtAcXYIfirVYIhzSOjo/r/eEvCYGy2OX?=
 =?us-ascii?Q?uwCc3VzVjBU80TAFhNovF+UKQdwEwo6Hl1bp8fuuG6aWlakx2aiNmu5cpYfM?=
 =?us-ascii?Q?79DP0xKdZiTz/9UKjrRAAUk0UHG4HzkwcsngMeXo6dQukefewn8FZ8V9K5xA?=
 =?us-ascii?Q?uCjyEK3sQzE9J/tGpWUuy12oUi7ooBIci3bPe0RUYpVfM+9x1V3sMn/LEIJZ?=
 =?us-ascii?Q?I4Xq5jKmFh4/jmxJumpeDIdxwHFO7Cid1ObipRJy/dsZgAGed5o8kV8Ch1xP?=
 =?us-ascii?Q?2XOebo4Ci5KFxRASu09HDFJ3T+4zJUMDDzdF1Rt3TMB3uFUL8AZK3tu3zMAR?=
 =?us-ascii?Q?b93ipWicWR0Vkfz0XvCE6veo/0j5pZHV8gwFAzL5lI2hv2XDdZTKHxuRTc/0?=
 =?us-ascii?Q?06m1DoDSeaIprTu9nSzDYm/r1oOJbRvL8hbGSQ6m+zwIFYXe2CKOpRNFtWRT?=
 =?us-ascii?Q?Pu+Di8ny4VN8s6nwegS1P7L/PfcrcmegA5PmJ4TeFHzXK0QAYUxM5T6azENt?=
 =?us-ascii?Q?GBGNMgb4KkEIG9Te22KedY1dGQbiVA7/Q3eSNxffzo50KXq7a4EtEn/BfKvl?=
 =?us-ascii?Q?Y62ulT/5+/JLiIyXaDN/lT58WQ0eK/I8W004gmgLdtTPfm9KbPc9qXxl+Ywv?=
 =?us-ascii?Q?Uu7VDaLnAeYdWu0rOv+SBPIX47u8EyQLCVbvNv/epW0UC+ZGt0D1qqp6iTR7?=
 =?us-ascii?Q?hAJEIHoSwioiLlN37W6TNblz4VH29/LExUdE3g/bfSI5zEFv7XcMueZx3AB2?=
 =?us-ascii?Q?CHF/QYy1ig0rI7zxOHgU30ViH2XVCViRNe7Sy9YlMjlGFB/5+cRg2vfTigRO?=
 =?us-ascii?Q?HkHZmqjeaLSpuPRolmdG/LhCCYog7r9GkHGEsLfXea//69LxhC8vd09cTC1g?=
 =?us-ascii?Q?/1uwLmavwQfp4Ca+TQiBV2WS8nNAV/uVcVJUKsK8B99cx+7C+lFyng5UsRb8?=
 =?us-ascii?Q?zN49ZpEI5cj796WfsCxWsBmSbAt/qc6bWypvrh12uDKi6Qb1+GpLIgvrU06B?=
 =?us-ascii?Q?+d8iJvFiDX+n1a18Lo55kQMjyPHPW3lX+u7TjFPUa97aKlNSsLsoEMKSyE37?=
 =?us-ascii?Q?+PvVKvrnxP7w45tUENYFUmmzNW7yi4/wl8ly7XQMgOW+JNR1fPSqZJh/VThr?=
 =?us-ascii?Q?7BdAfkeSKSmDIR0mGtB4sdUBWKf/FqzGxlm4yv79AvZcC0lZFOzPxYJEF6cR?=
 =?us-ascii?Q?jd7aM9YC2gNNcv2V6zNZsP540Ec8O4VJcYOAvO5zjswcUImckFciPkjhlbtm?=
 =?us-ascii?Q?xJSnoWQXynls57wFmyYtiEopv1oP/e3OwL9rpW66Mr0sSHfU8NYhNDtREIvC?=
 =?us-ascii?Q?DQvWWljW8dOZ425tzwmB7mKFC05MlSETdchVuXoZQeIuxrFV1yVXk3YYdZG/?=
 =?us-ascii?Q?w3Tm+mUPQ5m00qeu1mdyAo6NCpsp1dLBQZvknJvEQPl4bLaP85tai7Cc9OBh?=
 =?us-ascii?Q?QHJ1etZgWndVg37GKC92EODlRX/LV5Y=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 64ac9373-f08b-4f36-a8ab-08df5f0be97b
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:27.7623 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qfpzQTDv5mW3LkCcy9Y4ciMMAV3YZV85L8M0avOoBBh4wf/U9JBNsOTS2BOmAOEJLqN/7QjPXoY8jaUfx0dYrUEPaX5Hpg2baSm70OVVxr8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4PR08MB9239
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

Enable support of lwip httpd server.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 lib/lwip/Makefile          |  3 +++
 lib/lwip/u-boot/lwipopts.h | 15 +++++++++++++++
 net/lwip/Kconfig           | 20 ++++++++++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/lib/lwip/Makefile b/lib/lwip/Makefile
index c3f0e916f66..bd1d21a2d12 100644
--- a/lib/lwip/Makefile
+++ b/lib/lwip/Makefile
@@ -13,6 +13,9 @@ obj-y += \
 	lwip/src/api/sockets.o \
 	lwip/src/api/tcpip.o \
 	lwip/src/apps/http/http_client.o \
+	lwip/src/apps/http/httpd.o \
+	lwip/src/apps/http/fs.o \
+	lwip/src/apps/http/fsdata.o \
 	lwip/src/apps/sntp/sntp.o \
 	lwip/src/apps/tftp/tftp.o \
 	lwip/src/core/altcp_alloc.o \
diff --git a/lib/lwip/u-boot/lwipopts.h b/lib/lwip/u-boot/lwipopts.h
index 91a18a049da..00a6f1f340f 100644
--- a/lib/lwip/u-boot/lwipopts.h
+++ b/lib/lwip/u-boot/lwipopts.h
@@ -238,6 +238,21 @@
 #define LWIP_TCP                        0
 #endif
 
+#if defined(CONFIG_LWIP_HTTPD)
+#if defined(CONFIG_LWIP_HTTPD_SUPPORT_EXTSTATUS)
+#define LWIP_HTTPD_SUPPORT_EXTSTATUS    1
+#endif
+#if defined(CONFIG_LWIP_HTTPD_SUPPORT_POST)
+#define LWIP_HTTPD_SUPPORT_POST         1
+#endif
+#if defined(CONFIG_LWIP_HTTPD_SSI)
+#define LWIP_HTTPD_SSI                  1
+#endif
+#if defined(CONFIG_LWIP_HTTPD_DYNAMIC_HEADERS)
+#define LWIP_HTTPD_DYNAMIC_HEADERS      1
+#endif
+#endif
+
 #define LWIP_LISTEN_BACKLOG             0
 
 #define PBUF_LINK_HLEN                  14
diff --git a/net/lwip/Kconfig b/net/lwip/Kconfig
index 3beaf48ff2a..146dab3cd86 100644
--- a/net/lwip/Kconfig
+++ b/net/lwip/Kconfig
@@ -84,4 +84,24 @@ config TFTPSERVERIP
 	string "Value of the default 'tftpserverip' value in the environment"
 	depends on USE_TFTPSERVERIP
 
+config LWIP_HTTPD
+	bool
+	depends on PROT_TCP_LWIP
+
+config LWIP_HTTPD_SUPPORT_EXTSTATUS
+	bool
+	depends on LWIP_HTTPD
+
+config LWIP_HTTPD_SUPPORT_POST
+	bool
+	depends on LWIP_HTTPD
+
+config LWIP_HTTPD_SSI
+	bool
+	depends on LWIP_HTTPD
+
+config LWIP_HTTPD_DYNAMIC_HEADERS
+	bool
+	depends on LWIP_HTTPD
+
 endif # NET_LWIP
-- 
2.53.0

