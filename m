Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E7F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oBkP06Xl;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=lQR+FvvQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3445681F2D;
	Wed, 16 Dec 2026 14:01:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dRgMAo9W0Tls; Wed, 16 Dec 2026 14:01:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 84BFB81F3A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429705;
	b=Tni1fc1/BT/hofFp3bb4N6mK2jcr1RvsVNvlt8/Fk538T/vXVey35jnrW+gON8iRFJG0
	 ZlcJIn7shqEx9vZDkbCSJDxAfNuK/McAJOhZdVdx/c4n7KeaCDwvJHJKa5LS/FL/jFOto
	 AVDuM0c8pX3QG4AaGRDSJKCHo3JaS00oN3ar8ROy77pMQLKUdahKZxymLCLo3thVXgDS1
	 DezPge1P6dJPIgu2qDBVg2hjMBO8Jdsd43g3AQtriDvtj0xrP1YXrBOpKXSi3jlKvZTZt
	 7Iz2Da2gYeR3HFQPqf+iYqqkx3KJIWQxFscmeuhEXBNGDwBn0dc0D7TdwNBoKcFGlcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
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
	bh=iYGNaHydNy/Cu49fiR5goxD5kxR962EM4n7xj66C4T4=;
	b=IZz6dFeCDrdtq2TDAI5IlQ0Txm3JWNYXfj6acg7Noi5sMTVk/RbdGlfhuHFYNJpOvl7u
	 cHcSoTjP7C2ptRUf4+i5X5taLb8yuIsdcNjS709wWi8FeOAgbUjX0es3cyMnpV8i7re4J
	 65ohfHU9zDNeKzUCrpmcqhQ1CMsYJgFoDoYM1Mpn8XmGcEhwngdIE9fF85N567OEpjtEQ
	 zv/szIjSAUpeHBI0TGjrDhRuYJt6y3x7eutf2SK4/SrcOg9dqUzEqZxlAYGIRkkH5OpnF
	 //99jjXBMeWYGAIUVd22kcU/8Bd2Ztgb9AcMinEcMX5+Kz2P/waRhgpu/i8qo+N52jw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429705;
	bh=iYGNaHydNy/Cu49fiR5goxD5kxR962EM4n7xj66C4T4=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oBkP06XlWfAOqgsrxfBBAIAJnHbq+lJOFWJvxqLRODXDAu7UvUsGkj4Z/jytVcoxk
	 OlkW4nN/9lPl6NCYKGCCRWdU73YpLllsbPeYwqAPDuZ1ZgSVYejpcEF80sEI+ZVapT
	 z+6IaEF/xtXo9pZFZ2KNi+zitGRZYf4my01It9XdmEQEUwbyJ8E61Exk94NUuI2xWy
	 UGpYy6KOGM5ysT0AQdQVAiXfTY9B7oGfhj9JM1PreqfNMKVJuFEtC9wAsG972u4cqw
	 FZh9gtVYr1vIA+S1oeOC0tqW8RLIkowpScgzVoSEO1a9145Cd6B0Y3S7/R91DQnG7Y
	 g0WmISjik+FTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84BFB81F3A;
	Wed, 16 Dec 2026 14:01:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 756B91A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:01:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 66C3C400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:01:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b6QsbYC67WJq for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:01:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 989434008E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d406::;
 helo=os0p286cu011.outbound.protection.outlook.com;
 envelope-from=yangshiji66@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=lQR+FvvQ
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 989434008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iYGNaHydNy/Cu49fiR5goxD5kxR962EM4n7xj66C4T4=;
 b=lQR+FvvQZ8e77MoL1mId6e3hxWkWfxEbJMZR5TggJA40fFjfRosUSXeKm7Dx0k3Oa0UbLpCqOwaFdxJocE2Xd0hwTfvHZ+5KXtORmkTHz2r9e2tAduG5ioU1i/nuhaZ392C6E4Lni4qzHuYBWdsfcvSpboGC4XsPr+zKJpA1lefG2yDnYVfptIDvoyCcqNSOxutiZqH4FKAPnVG8sb1SY0fjDzioPEkWje9vewf/tVucJm2r973I5oXY4uGcsa/dSgrFLQ8MOzmcRUjLAxGRA6u7nvqJeVkFE9kvNvbgTP3BREvjsEKw4vjMvh/HRfuOJmDRE3J21aaQeGIfBbsS8A==
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14) by TYYPR01MB14246.jpnprd01.prod.outlook.com
 (2603:1096:405:1a6::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 14:01:38 +0000
Received: from OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2]) by OSCPR01MB15019.jpnprd01.prod.outlook.com
 ([fe80::d06:4844:6b2f:9fa2%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 14:01:38 +0000
From: Shiji Yang <yangshiji66@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Shiji Yang <yangshiji66@outlook.com>
Subject: [PATCH] Makefile: tune LZMA compression parameters for smaller binary
Date: Wed, 16 Dec 2026 22:01:00 +0800
Message-ID: <OSCPR01MB15019421E37D18660B75AE6F1BC5E2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0060.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::19) To OSCPR01MB15019.jpnprd01.prod.outlook.com
 (2603:1096:604:3ab::14)
X-Microsoft-Original-Message-ID: <20261216140100.2188-1-yangshiji66@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSCPR01MB15019:EE_|TYYPR01MB14246:EE_
X-MS-Office365-Filtering-Correlation-Id: d923436e-f1cc-45bd-5dd6-08df5b7d1a4f
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|15080799012|22091999003|10092599007|24121999003|51005399006|5072599009|5062599005|24021099003|4140399003|19110799012|8060799015|260925184616899003|25010399006|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?D7kra8ZaExw6fYdeYjs7OCcYg9a1ogLrymoi8CesT5sNCg5EFYoebM8bP7fg?=
 =?us-ascii?Q?32tOf6gUJfHM9hWckqZuBBJDTDBDkJg4vWol3cWtJvAV7lGCGEUkPFB8wXvD?=
 =?us-ascii?Q?cId5rC/QNkOkuiAtcIIOninFvxZmLOSQoNHUAYrqNSvuQqPnnltg7iCmaNVZ?=
 =?us-ascii?Q?hMdIA4kqzFFLPDtC6eabHTEuipbbs11RG5DN6q7vvKcpp5KbaSSPTxmaYWLo?=
 =?us-ascii?Q?yQQG1PmSdqLfKZaTCdinvkLjfDFUzGJYcZ3L+B9BDNNaY9zMG66zlZ1Ka+u0?=
 =?us-ascii?Q?w+ykwa/uuDMCuDYPWMZlIjiaZYuQh9ucLGqUFKOb5Fp4BR/2BVsop/yyGUfD?=
 =?us-ascii?Q?GL99GJR5hELKdgmZ/EvLuecakDNhGR78stRayJ4nYFgtR7kYouSOmMZjXe7E?=
 =?us-ascii?Q?xWw3vHF6sR1H6cwyX/vADVKQMro8Mj5F4QM4nMjlmerg8ErOW1PEc/3gqh2f?=
 =?us-ascii?Q?eCNl+ba6YC4GcnoEn9VRerNan5/x7nGIcH6ztYhv30LFC6rVg81/kgJW8NJk?=
 =?us-ascii?Q?WDzBG9zZ8N4asPcxQ2bsTn+h36Q2V2axeRbfOIEzrgEnHCEs8RXP31qOeZ90?=
 =?us-ascii?Q?wPw/kPOaTbVVPVltWlO/YrhIgPkOH0vQHAJJvlfJbQcVZjWnPhFQEuAjGnuD?=
 =?us-ascii?Q?2L8hXfMeYw39earuDojzlNu1Gj/Hxz10KhcNO5A3/aLP711lKdV5DuiOfiun?=
 =?us-ascii?Q?vZIvgrV79cHcIoh8BMS68PK2njPSqUiFB6J+vHj8CO4oz+g9jl98qfMve+0U?=
 =?us-ascii?Q?GFvCkCeBaycZ2YWEM1COmagvzygwYEi2X/ClsUGmJNuZCsdo5mNoLHWMmhOk?=
 =?us-ascii?Q?W/T+3h1JF4knhUAPktRhiV3Id/5cXPGGualx69TVBFhiBAO7fVH8o0cfgkry?=
 =?us-ascii?Q?uG7WvkNC3J4MNZmfSYmoe5ybE0SxRHXyFJByFqFltjzAAkWJjeMiOpPV8UaD?=
 =?us-ascii?Q?mkfsnadKGxaJhqk32dplRUyUXcW3sEE1e61+SOX6T4HVsP6dM23pTt3ycyft?=
 =?us-ascii?Q?EGllaeB9yciNoexFN4HiGksFz6ScLpxxORU6OShPctOlrMvCXTT6tlkbeMKD?=
 =?us-ascii?Q?damm97ujl8yV0IKnqOZMYzHZRyLQgg=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W62VBLbjj70TT0+uAA83qUvmEL2TXNkWFb/LAbR40wZU9nRkZtmiqXJYVUoi?=
 =?us-ascii?Q?jTZ0Zc7khvdYpBKHwnNeTVvaEvZF6rm8tcbssZ4R9PuUdsCVbt39A2IbXrlA?=
 =?us-ascii?Q?t1TGtv7CJ9tnSkGb5b3m8rwLogkgUT3qKj2jfGp5VhO5qwJN5Rmigj+13vGx?=
 =?us-ascii?Q?XfbcfF3M/d2xFzIKsrHTT+V0PZ8GzVMtGp628iGF9AZbVDQoFJt3x4pgdUEr?=
 =?us-ascii?Q?Td6Ky4CHRmmhGZyIN5ll5tpV9ULV3uGtVizdDz2k6pkIC5iBNCQ7hposikg0?=
 =?us-ascii?Q?f/s8W0COJBTIb0G0dJrYQKNHbHGenuJ8etH+4VMIPwqocd2sPbzbTGua19bT?=
 =?us-ascii?Q?i9wJMQgEnxcFewhAdT+JjqD/GaFqq/guOtWPpsA2FHv1DZTA2HeV5JvrK0iu?=
 =?us-ascii?Q?xwpmHE1exNgxRt2w103MdjDJkGjYpGRp1mMpgf6GBQcB8K1oQmgl8qK7Xxpn?=
 =?us-ascii?Q?pr9vAqRrZDMomMJP5JUHOVXh0bKUyTAuWQJHi7aWP3kDDS9cOBNGcotijdRq?=
 =?us-ascii?Q?xD2QWCeKtXjOEEQOVW+VsotoF3Kq/8vPUYwg/XFO0YpCig5RoR/54mfVbJC0?=
 =?us-ascii?Q?/gzYRqrqxD2JgthqaDt7BxCbBDRVFaWUGJ9JOZnTtsGh0pVs6kxgT7qaACUh?=
 =?us-ascii?Q?EmgukIoxQYE3PtpnmgmswIIpPNGOt5IUwXvHC9dT+mwEHzL/jEFVJQwv3EJQ?=
 =?us-ascii?Q?E6QtPA4MFgsKltXJJ1G94Wy2B/ra3+jzm5jmI8EQ80flUWgprA/0o5sFgi5k?=
 =?us-ascii?Q?+uT6O+Q8i9sLgwuYavO2oX3kZ9HqGwRWgTtUEcXK87a3LWyGHRgg3V9bjK4e?=
 =?us-ascii?Q?33puTp4+vLmLMnO2Hf20GLSTiNm77wSQclyzoCB64z+PYT3MM6+5N1VKcIFD?=
 =?us-ascii?Q?nlaPMoILFGyd4F0gGWKUk+d+ssi2ATLKCZYkoWbRgrEzDhiSA4Mx2tiSAgya?=
 =?us-ascii?Q?NkRO7fr7m+lhEwmrKdSfFO/hV5abuE7DpdN0kdmrcxK5hdjxFWl8/f94rqMz?=
 =?us-ascii?Q?VqTpFCpYLmBDgCy9LMbnaFuDLoQG3YWisSsd+5QcKKCWfDg6DyGHkvtjk4LI?=
 =?us-ascii?Q?nkDY1nx2vdlol3cW9ODGgkymg7BilUqCHpdiZ4f6YE+JE0TnUiaLfRV0UO7V?=
 =?us-ascii?Q?00OJ+1rWH27SunPFLqoGarrD6LGS6Eu8YUgm/KbVhvS4qaFjyaVUaKCHgqVH?=
 =?us-ascii?Q?W6y/7Tr3K34NCBZAuqEAVq2LW/KAN+HCEohIaa3c417/ADw+/SbZUg+nRqv9?=
 =?us-ascii?Q?MZeKdVLxXH2M8l36bAXAq2RKN9EIzMZeF/3GgMF5c4pr6/f+fXr6AGf7/E6F?=
 =?us-ascii?Q?2Z11SJJwoEY95wkNzO6eTCS1J8hE9xuZ6sKmeF2HfY2N/7weyDfewBh/mxwC?=
 =?us-ascii?Q?GILpOyBjbuCyekSZYEW7715yrTOH?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d923436e-f1cc-45bd-5dd6-08df5b7d1a4f
X-MS-Exchange-CrossTenant-AuthSource: OSCPR01MB15019.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:01:38.6394 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB14246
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

When xz-utils exists, use xz --format=lzma with lc=1,lp=2,pb=2. This
reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
(274128 --> 271138 bytes). Legacy LZMA utils lack support for these
options, keep the original lzma as fallback.

Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
---
 Makefile | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Makefile b/Makefile
index b7e0cf5dc12..2ba1a6cc719 100644
--- a/Makefile
+++ b/Makefile
@@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat = CAT     $@
 cmd_pad_cat = $(cmd_objcopy) && $(append) || { rm -f $@; false; }
 
 quiet_cmd_lzma = LZMA    $@
+ifeq ($(shell xz --version >/dev/null 2>&1 && echo yes || echo no),yes)
+cmd_lzma = xz --format=lzma -c -z -9 --lzma1=lc=1,lp=2,pb=2 $< > $@
+else
 cmd_lzma = lzma -c -z -k -9 $< > $@
+endif
 
 cfg: u-boot.cfg
 
-- 
2.53.0

