Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A627606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jyi0k/pX;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qHt0p1la
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F4B660FD8;
	Thu, 17 Dec 2026 18:58:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KdRrvDjmOgTp; Thu, 17 Dec 2026 18:58:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5243260FE0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533895;
	b=M0vz+1bC9mOtDG3i8LuM2Z7E7a/zttNzlsym6MG5web3difwT0AzkEUQz2PuZ3G9l8qU
	 y2BRyIhCWW2P2tDTLw0Fqg6P4rT+ot0PrB1hUYt3vP+gCrUzfjuXT7wcXPfDFXFqfxRvn
	 Pi5VUtpKSJo8kbwksWiF0YV7t9sdSdnQ8bL13rKJWYpiwPoFAdgiW7aieF1yvBNye5lcj
	 r6qF/+U+BV6XD2Ila9q5nW8GjgDu1n4l3pvJWBQhaVn8qdMRDKdcxeH38cfhyNBPyVocM
	 YU6jmmqwkvxaGCEPdNeQTgLFpHNtjdqmDKKLdTga5s7DpgRs10KDrwSVyAgGNyixJ1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533895;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G0rAgi6kA+zlwtrYIeLssjvhqdvr4g0MEKzo5ChY2R0=;
	b=OeORV4tZ4r2boWvTp50gG25sxEdjPIgShs25o8OtL6PjlDLX6VkIe8OHsf/qr7QyN5ao
	 uKR+RTYf/IS0JXvwhSPbfssjQ6y4G7DSSGEQiZPTh3oU2nFenlJhP64CHi/zK8J5r4Ot9
	 2hhtF7Srnb46z93Gm6Oh8d5jzZlgJT8KS+2vIvRsrkeXOBI/iX9VlA/u4UDRSyhJp0Om2
	 uxoyIQjTdVxy8y99BNbjgZl8TQu5guFjTknDMaS5bw0O34gwx+3up3m1wh0+9IB2Wzyrw
	 w4cwVb1IJ5F6oaVZnXCHsXbR1E0Y4trn9m8upj/kHltRnxukAsXRSxvWHPu5RkJ5XyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533895;
	bh=G0rAgi6kA+zlwtrYIeLssjvhqdvr4g0MEKzo5ChY2R0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jyi0k/pXWxScgn/uYP0Zk4ZM6ukRGhphygT5agbU3AkjLal6uENjxGf8oYmaR+EVk
	 Ir0GgYGsycrr+ngc6dOU/eChlcK4XqiyBijA5pcqp2fDvQMBFHDf1YnWfd82fWL6z0
	 GeqJ/HjAGxvStff8JeTa/kbwZjVN1FehRsYX9NAHhQAoikiRFtL8R/AJ+b7W5B7/ZQ
	 +aHsWQ7a/AWqI2r0M/gFUufFgl275XVE95uaHiuCahPkhXMnszH9ddBA9d+Zku1yfk
	 lWfyPVObuK0EOYllBU1ovkvdwCT0K+AmoMTShE6RciN6vCfIveqR7DiQS63ObwK/cJ
	 2FP+qSVwDq2Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5243260FE0;
	Thu, 17 Dec 2026 18:58:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 93BBC2B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 85D9D8223B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufvz4qiIVzsJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C224C8223A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d101::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d101::;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=qHt0p1la
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azolkn190110000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d101::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C224C8223A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G0rAgi6kA+zlwtrYIeLssjvhqdvr4g0MEKzo5ChY2R0=;
 b=qHt0p1la6Afu6o9SBoo0sHSBGfmCD+9n/vTLbj/xTahb5qalSwa5TBWsGJ83XsVqOpKAWKozLq45PD6ZzHuoOi4fPQygkjzrG3GersQqcxzMP1h8aVTC2Nr2/gPcBhaH1/klGCknVVMvuPxv49BGq9cXPB7iWTazRIAMxaLRD6YcGhWG4ZKOIcB5dRI+k1MHE9uY93u8pi7euaka2EGU8SnYgtMjHc7qRYB8GmbyhDG+ubZWDPVhhyXz/LhHtK+ehAPhhAPcq44wKFuEZB+LDnoHK+1kxAMqTsDvsdrQUKcNKRTN3hkOHUrs8kWfQ7aqACMezn0Oi2QDe4mh8boRIg==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:05 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:05 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 2/5] usb: tcpm: fusb302: Service RX by FIFO status
Date: Thu, 17 Dec 2026 13:57:55 -0500
Message-ID: <BL0PR07MB4132E9E10BEF2EB797AE968AFB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-3-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: da17ef6c-3622-46b8-9681-08df5c6faeb4
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|25010399006|51005399006|12121999013|6090799003|25031999004|260925184616899003|19110799012|15080799012|23021999003|5072599009|8060799015|12091999003|40105399003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?ZjFLVS9zZmxkV2VNVDJheElaVnc1QU95Ykk3TVIrSHJHeFlRN2htZ3REc3ha?=
 =?utf-8?B?a0RVb2cvZzJGWDFqdjNqcWZyZktqSDhaT2JEQWIvYzZnZ29WcE5kQkE0TUwr?=
 =?utf-8?B?WjRlcXYrbDZGNEFwZ0MwN2ZIdmJSOHU3YkpwQmNRQkhIRUg2MWJzOUlFYTg2?=
 =?utf-8?B?dFZPRHdzdi9PSFZFV1ZVajdSUGt1QXpMK0hmU1JnWVRyVVlsbC96eUlNSDFE?=
 =?utf-8?B?cHdyby9aNDlGZ2J2K3ZFblB0aFVCeGREQkx5d1RRZll6ekdMVHlaaFNxOFFK?=
 =?utf-8?B?ZDNTeHZJSDlwcTFPdEdZSkhXdjdQWE05cGQwanp0OHRzc2JkYndUMXE1OW9h?=
 =?utf-8?B?MVQwZGtNR2ZkTUw3dDV3dVdJNk14dWMxVTV4UXFCbWRxVEltdldNd3pvanB1?=
 =?utf-8?B?R21ySVRkM1lydFgyRm1ISVhmU0YyTEljbzJYUEtEMXdoa09QL01wTDZvSlpS?=
 =?utf-8?B?N2paWkNQZXM0YXJWZy9qSnlZeXRueEQ3Skw0OXVFUXdaeHBFZ1Z0alRxeWhw?=
 =?utf-8?B?Z1E3OHh6TmlBQ2Z6ZDJmeWZoU0dxOUYxMDZURnAyeEc1YkJNWXBSNUFsbE5y?=
 =?utf-8?B?WUhZWDdlV0d2VmpqL0IzK2dWU3d1ajNwVVNuK2IzUkt4REtvZXU3dW5GTDNh?=
 =?utf-8?B?dSt4WjZJbEtIcEpSQWQvWUJ2cFVNVmJDR3ZhYzB3cjJsem9XamY2Q3FOU2pi?=
 =?utf-8?B?b2FCangwc0VGUFZNaFFRQk9Ebld6TytmOGxGaE9BbEJxRHR6bjFsRmh3RWdh?=
 =?utf-8?B?OVM0VGlPUlpXbzl0U3FKejF6Y1ZmVzAvNFNSbUhsYVRjams1Rk1VbVl4bGQ5?=
 =?utf-8?B?OWQ2NmpUV3g5ZjZ2RXRvYWxQMjlTQWEwVzh6ajdDSlUvRTRuZVNtVWhtQklJ?=
 =?utf-8?B?MkVvd2Uvb0xVODAyTVZSTENsV1FnWFgya3NPVWp1SXlxK1h0SHNoaG1MNHVn?=
 =?utf-8?B?RXZiZFNxRm9hRGUzREpaTWFTRXRJVGlKUmhyd2VaZlZQVFRaUkZVaktuTk5P?=
 =?utf-8?B?OVhJUTd4Y2FlMmNqbTVvbkFKbnpSMkkzY3JldFVGdllNT2VQS2JtUWkxMVhr?=
 =?utf-8?B?a1Z0Q3lwT0pVWGMwUnZCcGVGL2c1R3JHM01LTUtLQzdhK1ZlRmFtRHBvZlBL?=
 =?utf-8?B?OHFyc0tlMStVUjE2blhwTzB1ZHlWRUg4bXRXWWFjeFZBNER0RVRKWXcrWVpV?=
 =?utf-8?B?RWFkRHVwVFlDbW5iYzVWSE5GU1dhZy9oMXgvRjFRWElmQ053ZnJtUTNwbytL?=
 =?utf-8?B?RG5ZVUw1NXljcnl6R0EvbGx5NDVMMFdJM1VkQzE2azhyaE1DZVp6eStPNis4?=
 =?utf-8?B?SUhDZnBlRE01czcxbFhuclhFYWttaFMxc08zSWhxU0hOOU5COVo0algvZ2xk?=
 =?utf-8?B?WGFrUEpRN21LdWtXczUwcGJVTnNhVENVelVXYnB6RFRuazZPSlhKSExhMTNX?=
 =?utf-8?B?dG9lR2tNMEt4ZEd6SDB1UmF2akxsL2lRa1Q1c2hRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L2lnZWgzT0oyRnJNclpETmFHWGxmVnUwdXpEZC9WRytFRUNiWm1EWm5jRVBK?=
 =?utf-8?B?RlRzV1lpVW1abkVsM3ltWUErMzh3bXc4T0tYWmxlVHBIV3VIaldubCs5OUtZ?=
 =?utf-8?B?ZUd3Q3VBaDFTcUJnUGZlYWtyMUFsdGZvRjFPaHdsVE1PYUd2Rm00ckorZFdo?=
 =?utf-8?B?TDQxT0RaODhHbUNjOXJXUGtkd3dTSUY2YnVwNDBpK0VuTmxudlFzRXdUWFA5?=
 =?utf-8?B?YlFtYXVYT2ltem90bHNHcmJITDRQZzNCcnIzUFkxT1ljZTl4RVQ5QitTS25o?=
 =?utf-8?B?TUx4T0R3aVFvTG9FR2d6b2lRRWZSUTVCSzN2cTg0M2Mrd1hUcjVUbGNnMzNz?=
 =?utf-8?B?WHBQM0tidlhOeEI0SE12Q1RzbFZ6ZU40eHJMZm4vZFF4N3oyYjNYbjd5aFVY?=
 =?utf-8?B?UXN6RVhmVTVnN3NoTDJjNm1za1h0R1VqV1g4cnEwQ0N5UmV1dHJXZGIzNFh3?=
 =?utf-8?B?bWJ6a04ydVBKV2hYa3M2MmF3YzRub3I4eUF5Zm11cXFYQ1N3ckNCUlNabXhn?=
 =?utf-8?B?RUtuTWRWcTJIRDgrWXFQRFVqUWVsSFMySkRhMnlmek5VQkxiS2RlSDc0WnpJ?=
 =?utf-8?B?cGZZbURxYXJ5N2JFMmV3bW9DOFA0UkRRc1E4a0EyRzZ3ZnpFMHVVZVk2T0Rm?=
 =?utf-8?B?bytrdmp6dm52d3ViU015OTYyS3YvWmhqVVg0VlN6aWxrRUZ2TkpLUXU5dHpv?=
 =?utf-8?B?QXNZK1BCNDdXT29pOTFxczBxb1hsZWNWQkdQUW1VYTR6RVhUNjJDTDFuOFc4?=
 =?utf-8?B?Z0VJOTJMdjg3SFd1b1YzUVVPOTBnNkUyTktIbmI1WE5MbloremNxdmZIaVZS?=
 =?utf-8?B?OURzQ0lIRXNxSWYxbFRQK3BhZzZ0NzNUZU1xU2RlMFgxdWZCZEFKYnp1MjYz?=
 =?utf-8?B?a2VOZUxaSyt6aFM3c2RCNHdiemk0TzFQZXlKdHNSWVpHM0YyUFE1UzZQU2F2?=
 =?utf-8?B?K21NL3BMY3p6NVZueHBWMFVCc3ZnS3dLQUZQS0o5c21IUDkzaUQwcG9BNmNa?=
 =?utf-8?B?ZWl0eU5hZGI3YUs0Qk9veWlnY2IybWpyRm41cU5RcDVid0ZJa1pISjlLM1Qw?=
 =?utf-8?B?U0JRNVRsQmowdDYvaXUzMTQxRmt5WEUvSmc2dEhlVzYyZE5QVnNuVjk2dmFp?=
 =?utf-8?B?eTJUNGZWWGlrakVTdGFPT0N0ZWpsdFY3ZVFtWG9KUEpmZGszL09FY0x1VTNU?=
 =?utf-8?B?NXdTSkdaelo0TGxReks4ZmJKSFVzZGRJUVlQMVNvL1phVWVwUE5Nc1V0MGJa?=
 =?utf-8?B?VVpTRzhNZGo3VEJIZ2w5UExJZXFSYWlnYVlObUt5R05STTdGNlhvZ01kcDJl?=
 =?utf-8?B?MmVpb3pIVTNzeC85VmdFY2tNRHI5STFwWFBGMVpQTm8yK21DcjFRdFFBVks5?=
 =?utf-8?B?UkI3Vzd2RWdxOGlBdENzM0k4Mm5TUlpBL3F6WnRMVVJIT2VNeTZRbTJTR3M5?=
 =?utf-8?B?SDl3N2Q1U1k5OXhxMDg3TkYvOXBGdHFpZGJpZDFzWm9Jd283Yzg5ZzM5SU1O?=
 =?utf-8?B?SGVUdUtEMjVQZGc4RW5waXYraWdlcnI3eWtTYzNGS3hjNmg2bnRNYldmTzA1?=
 =?utf-8?B?VVRQSURTVGJtNStwbHB1NnFoUUxXZzRYbWcrZzNhTDhNeTRiYXVHWnJSZEJi?=
 =?utf-8?B?SDQ0clFuVm5MMTBiNDVkOFgvNEc3WCt1dWIxanV5TUx0dUlzUlBycXUxbTRw?=
 =?utf-8?B?bVh6bm1vQnhXMWs2SEltcXZoeW5wSGZJb21zRVI0b21kUG1nRlczb3NPdnBE?=
 =?utf-8?B?b2dMOCsvdi9XTzU0aFcrU2lRSEJTS3hKb3k0eWJPdTd1YXBybzdRcnBCVWlt?=
 =?utf-8?B?QXRHQTJuZVgrSnhVTzN2UWwrWTlrV0g3MHA1YnZLZk1zVnpVb1FhVkFVbUFi?=
 =?utf-8?Q?nm6GFpzZCM6gc?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: da17ef6c-3622-46b8-9681-08df5c6faeb4
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:05.6580 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX_SUCCESS and GCRCSENT are latched bits, not packet counts. A
GoodCRC, Accept and Source_Capabilities can arrive before one poll.
Reading twice strands the offer. Conversely, a late interrupt can
cause a read from an empty FIFO.

Check RX_EMPTY on each poll while reception is enabled. Process one
frame at a time so a synchronous transmit can return on GoodCRC
before TCPM processes the response. Recheck on subsequent polls
even without a new interrupt, and do not read after a received Hard
Reset. As a nonempty FIFO alone does not imply a complete frame,
defer while CC is active.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Changes in v2: None.

 drivers/usb/tcpm/fusb302.c |   38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/tcpm/fusb302.c b/drivers/usb/tcpm/fusb302.c
index c0f143f8..6632895a 100644
--- a/drivers/usb/tcpm/fusb302.c
+++ b/drivers/usb/tcpm/fusb302.c
@@ -1166,6 +1166,7 @@ static void fusb302_interrupt_handle(struct udevice *dev)
 	u8 interrupta;
 	u8 interruptb;
 	u8 status0;
+	u8 status1;
 	bool vbus_present;
 	bool comp_result;
 	bool intr_togdone;
@@ -1256,15 +1257,6 @@ static void fusb302_interrupt_handle(struct udevice *dev)
 		tcpm_pd_transmit_complete(dev, TCPC_TX_SUCCESS);
 	}
 
-	if (interrupta & FUSB_REG_INTERRUPTA_TX_SUCCESS) {
-		dev_dbg(dev, "IRQ: PD tx success\n");
-		ret = fusb302_pd_read_message(dev, &pd_msg);
-		if (ret) {
-			dev_err(dev, "cannot read in PD message, ret=%d\n", ret);
-			return;
-		}
-	}
-
 	if (interrupta & FUSB_REG_INTERRUPTA_HARDRESET) {
 		dev_dbg(dev, "IRQ: PD received hardreset\n");
 		ret = fusb302_pd_reset(dev);
@@ -1273,16 +1265,28 @@ static void fusb302_interrupt_handle(struct udevice *dev)
 			return;
 		}
 		tcpm_pd_hard_reset(dev);
+		return;
 	}
 
-	if (interruptb & FUSB_REG_INTERRUPTB_GCRCSENT) {
-		dev_dbg(dev, "IRQ: PD sent good CRC\n");
-		ret = fusb302_pd_read_message(dev, &pd_msg);
-		if (ret) {
-			dev_err(dev, "cannot read in PD message, ret=%d\n", ret);
-			return;
-		}
-	}
+	if (!chip->pd_rx_enabled || (interrupta & FUSB_REG_INTERRUPTA_HARDSENT))
+		return;
+
+	/*
+	 * TX_SUCCESS and GCRCSENT can coalesce. Check the FIFO on every
+	 * poll, then check for activity in case a frame is still arriving.
+	 * Consume one frame per poll: TCPM can poll recursively while
+	 * transmitting and must see GoodCRC before handling the response.
+	 */
+	ret = fusb302_i2c_read(dev, FUSB_REG_STATUS1, &status1);
+	if (ret || (status1 & FUSB_REG_STATUS1_RX_EMPTY))
+		return;
+	ret = fusb302_i2c_read(dev, FUSB_REG_STATUS0, &status0);
+	if (ret || (status0 & FUSB_REG_STATUS0_ACTIVITY))
+		return;
+
+	ret = fusb302_pd_read_message(dev, &pd_msg);
+	if (ret)
+		dev_err(dev, "cannot read in PD message, ret=%d\n", ret);
 }
 
 static void fusb302_poll_event(struct udevice *dev)

-- 
2.56.1

