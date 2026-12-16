Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8613606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 10:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SOwA/Wet;
	dkim=pass (1024-bit key, unprotected) header.d=prevas.dk header.i=@prevas.dk header.a=rsa-sha256 header.s=selector1 header.b=jdWnFzhj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA1B440F06;
	Wed, 16 Dec 2026 10:19:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PdgjUj-YaKfi; Wed, 16 Dec 2026 10:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0526140D4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416373;
	b=GdXbNoaRNbTRvnNwpr/gQbTqXHKyn3fRuzCAJtcdIeJ/r4QFr1KSQEoqjFXauHHp3EJy
	 BYQNWTqn5XxUPTUYRQdHSPq7QPpJlLoYAtoN4ISE7OJS3ZHOyu/ZH8SS2w5ldAgeQGIU5
	 nWnYzq7Ou1E4uROTZVrGsY8r6QcE8x81y+n9fE/r0jkH5iqW4d4zh57o/tdebDBRK05Kw
	 I/sVCZy7UIbnq62v7GCgEp5b2j8//ev5JmVpjqu+3lx5MbirJbcbJv4+T0j0UAd2XI1fp
	 ExO1ZZbkXVtq9cCvv6JPYohLr8yRPI30kIuDs+dZJm//lbycKF4ihbhFW/7xgZDlTmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:In-Reply-To:
	 Organization:References:Date:Message-ID:User-Agent:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=n6eJBRICEJ2dNbYe1q+aOHL3tTD9AMAZgidqdnx+E/8=;
	b=oH9aTwXFcyc9MclapECMengSrpyCMoZUyrTzrcpVbKq5wZ/Gm/qi9rraWKl9f8mG+CGV
	 Rd9J7lJcBWQb+jl1XZEf8bsDUpTd4WD/wLipfuEpsJoN6hWskfZzRx31GD54Fme5lqANJ
	 /2b2TRju4X7+S4jrclE0XgisUzitld/mRkAFuznXNmfkLbcPGhmNqGHP/Fv7ygqy40WqV
	 eKFtiI+widhmtzz4usxd+zRGKkRpjwNyOIc9ZPbcXv/Majv9cMhVFHg02vpj4IkSU06rP
	 Mj4kRuRbZz8dL8r1S09nCC+sBidr8M80vbl38e5bGT9y0SdzPx+NBCYrN9eTGuIU2mA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797416373;
	bh=n6eJBRICEJ2dNbYe1q+aOHL3tTD9AMAZgidqdnx+E/8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SOwA/WetTjgGkqm83IFkZYVyMmc4S/5zeAvhcyvXbe3LGO7WhNuZ1wIyFVqZyr81P
	 iRJy9WS8+wmj6ZcbiCUR0crqz/CpQ0Tl+QGO/RRnuVYHFli0YL2498ZZCv2c0KQcnw
	 xXwnIPqiTn/CIa/4rymYOUlDFpBbynp6aBHpQbG8e9nruc9oyuSTs6cx5/rztA8CzM
	 dOoXdJ3BBc5OGwRtHVV9P+44VUT7D/cpjX9g4O8xQMGwv7p4NgXX6a9CgUxBRloQSv
	 wwMpYuacx5W7gpMos5f6f9eCi6IEFy3FB10gav2/8PTLBxokyr1yE4XHn/uwb+T6hz
	 d+/QfubPAkPeg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0526140D4C;
	Wed, 16 Dec 2026 10:19:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E9D6111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:19:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 752A560DE0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:19:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56uKT-rF53B9 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:19:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 65D4D60A8D
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=rasmus.villemoes@prevas.dk; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=prevas.dk
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=prevas.dk header.i=@prevas.dk header.a=rsa-sha256
 header.s=selector1 header.b=jdWnFzhj
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 65D4D60A8D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prevas.dk; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n6eJBRICEJ2dNbYe1q+aOHL3tTD9AMAZgidqdnx+E/8=;
 b=jdWnFzhjQ4CPg/XEG1+eOBcblb43OiU3Qt/l6GL+Z1pLNMH+o9yThwIOEj4DRVfx2uhcXyo7KkM+VblhMEn2qMG5sWrAcxY6GZZmfRMfH11+NOOTNOgNVnSJNzt0mKXlP6dOksrUKQt+HUmawwMS3jmzwqS5BdlH2/3gpEI9akI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=prevas.dk;
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:681::18)
 by VI0PR10MB8834.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Wed, 16 Dec 2026 10:19:19 +0000
Received: from AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8]) by AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::ebc6:4e0d:5d6b:95d8%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 10:19:18 +0000
From: Rasmus Villemoes <ravi@prevas.dk>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org,  Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v1 0/3] slre: keep the compiler within the code array
In-Reply-To: <20261214105815.720604-1-aristo.chen@canonical.com>
Organization: Prevas
References: <20261214105815.720604-1-aristo.chen@canonical.com>
Date: Wed, 16 Dec 2026 11:19:16 +0100
Message-ID: <87y09pbk9n.fsf@prevas.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
Content-Type: text/plain
X-ClientProxiedBy: GV2PEPF000480F0.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::431) To AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:681::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS5PR10MB8243:EE_|VI0PR10MB8834:EE_
X-MS-PublicTrafficType: Email
client-request-id: ca4861bd-9b93-409d-8688-4487d220171d
request-id: a679a1b8-3cb1-4682-f06c-08df5b5e0b2e
X-MS-Office365-Filtering-Correlation-Id: a679a1b8-3cb1-4682-f06c-08df5b5e0b2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261021135927099003|261028144727099003|261021121427099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: +ryAZXdlgu+2f8pmsMlqNlLtTpxl9t7jRrtec4hLRYwprN9RadkaMOZGHbBVL1QzoALIwbILBQMw9+kumWbM6c4XgzqYzv9BWCghMTQ4VussneU2EVwiENzUHhhub/g4m58xnFv4W+XbJjWG7TwH3QHfyfgPl4qr090PSD42y+5W/NOCxq3lEw+OuYYTIthCKeslwSLRZhRadqROZdVC0RFJvrwKlt2Fs08PW+b5d0Dpujaq9H8eMK6Yadwo1dqcukwEqElm//s3rPjtU2ztPlztMIMjQRrWqabfD76mkb4J5PkUBUEKeNeMdwjd1kxdRJChu7UC3daFQzQ40JlX0es+rxsu0vOykMOdpRPdi/ouExKSLKF4C4DSXfrDnvzvDYV8QxgkouF+ki+Ocr/cc1pF5EWch6EG2WdXYjmEz12LQ6Ikl40wx/S5K8p2UsS4kVsINBgWWhsn/au2/K56zmh0QW9i9P2/g2ZFMhwL7fay3ANbyToh4l/dCZ1tK+XCNQBw3eU+v8gxepxBekJuw6RQGmIIuVMIMdw4jKA582YaNk8Jb/DM6e5fCRlWz81hMUxZzYzIdnIN6SyR+BzWUVrboxArkmNYBzih7mpmej9y5quFn1Xi05RWxipIFje10azUnUTjr6rfZCg/+RqIXO3wrZEuRlaNS3X9M4inchY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261028144727099003)(261021121427099003)(10067099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Tt0/SjkV7wnwqTi/TSJd0Gzret+ro9k1EuIbefR9nVYnvW4mTMoWfrEv3QOP?=
 =?us-ascii?Q?ddsY20vrlSNUDyUkhTw9Z2M0s9/PdbZP61GomsJBjMDV3OgR+9vRS+nEizeg?=
 =?us-ascii?Q?C4UzOn6OEzWMd0llbDB4snUlBgrw4I5vTe5mWZpvG2CX384m9J5/b9oU0h/Y?=
 =?us-ascii?Q?gugPoa1CNbM/nY7JBuWOPc2PpWr2NBJyHrF0HPLCNcDxtOz3Yf1W1KtdorlQ?=
 =?us-ascii?Q?rfPxqlGNOFd7pYLk4rVzunLguiM5EpLOX/3+AwVZgrZRhVMyCxjqA9dm0/AS?=
 =?us-ascii?Q?PWlFGunrmkhkc5ttSxVMIEVXK2wFFCNZkwXAWDKVfRkkd2YCam1G0kgA6Ayf?=
 =?us-ascii?Q?QOqELqWRafvG2iciyaNqFxVAmIvZgLv8x/he1C9kA6c0OvOrXWEmdhaokmBb?=
 =?us-ascii?Q?CPgeidfOQtk4Xy11ayqqhC00jmJPzo6stcEU9Qnk1wOWq3yB0zcJyJt7BcMt?=
 =?us-ascii?Q?59xG/ClBcLOkxEkY/NDMDjoThRrSGjJNYRAm7yORYLQ081+u7XU6BnJYg9TD?=
 =?us-ascii?Q?jWA55rgILHXdYWFVSik+vMm4yasUrdMxzkLNnNRNGluPYePwKeDRhbIOrnMT?=
 =?us-ascii?Q?wqDCnWryeiSnxNSucRD/dGRQVb3v4E6u9BECQ6A1LLpte/nqodd1XKR91Ceu?=
 =?us-ascii?Q?4kiqUa8YO+l0cVB0Bwxuf9brn+nuRdi3Us8Y9JvFZ7geIMBg5v96CtubPFsj?=
 =?us-ascii?Q?BI46IRdny5rFg3jgAeMGDTYOfVWtCbxrTyHlKyAnW/H3IxqbJK4JYPcrDZVh?=
 =?us-ascii?Q?/WTZEr2kxWzHTGYJvP24XLlYul4BOaLk6JXBtzfDY5UT5NL+Ic+Xgaugg9vc?=
 =?us-ascii?Q?sfSvcCCvzJU+336VNOpVlweM7ec4CcF1MqN/jFS0VkdrYAdIrNLeZ4idIBQH?=
 =?us-ascii?Q?wydvr/CirBl5p5NKz9u+++GdxYOEEc46wakdGEJQsmGZGrApjt0pdOs39WMp?=
 =?us-ascii?Q?vtFQ9yPCIoPcElnZ6pe5ZoIDskbOk/+4eO/LFAjqL+vIwt8Pt5mi1LjYEw/l?=
 =?us-ascii?Q?HWUS6863bX3OXRiZ4qUVMhupsW20phLmqdopxFcggCqHFZM6iMq52p9qgyC+?=
 =?us-ascii?Q?WQZ+s6lVoT11VSKQwOrGk1Ej2jWkEO3Q2pDz4wmCKvhv2NxkoRrp14FGH2lu?=
 =?us-ascii?Q?G0kT65lIZ2d7hQD80sqihk53RHP5RAl1KOy+kQlZhXZJiXczX5BBm+IC8PPd?=
 =?us-ascii?Q?ewX53s4PbGeVYvHj+r/fM4gChUF0UtNFQAQTElVL1yRDPEYmmrPeVozQYh95?=
 =?us-ascii?Q?keHtAgRI2q1IJ1nrXR4u8rPNVivX0yCyEq0fd49YiAk7oZBMtwNOGbF0yxYc?=
 =?us-ascii?Q?O3/TkND168jg6q9aZ++lcYiU64TMneSo8F2xsZmlh5VyoRYb03VMKY3n+hRN?=
 =?us-ascii?Q?SW+Mq4bVClqLhCwlY+skW7lJaMdUsnrzA+gdrgUYBxiG8UGzKOMuGDLdAFYL?=
 =?us-ascii?Q?WBYgJo25UiNr2nYV09oaJPaN9XiUnjoHeHtyT7fLI5YlbofQSlNGMoynO6CF?=
 =?us-ascii?Q?dHKU7mtF9WiGxfiD3E85eWRYhgUOOHVmpqjuH5qneqn4QPQ9ZdWE3AARrBDM?=
 =?us-ascii?Q?zAjanFJA2kByRI6UgLWOIh5ddDkqwiF/2MtzUifuk3VKlMSTl8c4FKlkyeTN?=
 =?us-ascii?Q?lHsUJPq3ogSSE2yJNO7y1CFCAbfPN1Om3r4sM5k/Sejd6E25jWlREUaeRBJR?=
 =?us-ascii?Q?7wvYeAbxEP8iflNWl8bQjmODwKKLPk55vfBK8gMZdcllKW0s3HJU/ROTjO6n?=
 =?us-ascii?Q?CycTilfK/ypLmmSDJfv1yLoxlpvDAtM=3D?=
X-OriginatorOrg: prevas.dk
X-MS-Exchange-CrossTenant-Network-Message-Id: a679a1b8-3cb1-4682-f06c-08df5b5e0b2e
X-MS-Exchange-CrossTenant-AuthSource: AS5PR10MB8243.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:19:18.4307 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d350cf71-778d-4780-88f5-071a4cb1ed61
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9daMLXt44psduMkOkYPz7zjXWtOdH8PIzAANMxq/i5cEaP8XWUBkB4elzATQA+ExoiV4qJATo6xr6BiRaKy0+FK7+EuBfZuKj9LjamqUyl8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8834
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13 2026, Aristo Chen <aristo.chen@canonical.com> wrote:

> The regex compiler in lib/slre.c writes the compiled regex to code[],
> an array of 256 bytes in struct slre. emit() sets an error when the
> array is full, but the compiler goes on after such an error, and two
> places in it can read or write past the end of code[].


Thanks for finding and fixing this. I quickly skimmed the patches and
they look good.

> The series does not make the compiler stop at the first error,

I do wonder if we shouldn't do that. Since ->str_err is sticky, we know
we will eventually fail, so why not stop as soon as the loop detects
that is set? Something as simple as

diff --git a/lib/slre.c b/lib/slre.c
index 117815a6d60..e0a58ab3473 100644
--- a/lib/slre.c
+++ b/lib/slre.c
@@ -428,7 +428,7 @@ slre_compile(struct slre *r, const char *re)
        emit(r, OPEN);  /* This will capture what matches full RE */
        emit(r, 0);
 
-       while (*re != '\0')
+       while (r->err_str != NULL && *re != '\0')
                compile(r, &re);
 
        if (r->code[2] == BRANCH)

might be worthwhile to avoid at least some cases of the guts of
compile() ending up operating on a weird state. Or perhaps we should
spell it

diff --git a/lib/slre.c b/lib/slre.c
index 117815a6d60..e84db6640d4 100644
--- a/lib/slre.c
+++ b/lib/slre.c
@@ -428,8 +428,11 @@ slre_compile(struct slre *r, const char *re)
        emit(r, OPEN);  /* This will capture what matches full RE */
        emit(r, 0);
 
-       while (*re != '\0')
+       while (*re != '\0') {
                compile(r, &re);
+               if (r->err_str != NULL)
+                       goto out;
+       }
 
        if (r->code[2] == BRANCH)
                fixup_branch(r, 4);
@@ -438,6 +441,7 @@ slre_compile(struct slre *r, const char *re)
        emit(r, 0);
        emit(r, END);
 
+out:
        return (r->err_str == NULL ? 1 : 0);
 }

We still need your patches that detect these extra error conditions, of
course.

Rasmus
