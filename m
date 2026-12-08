Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40446606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=km5iIa7b;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IESS/Oul
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6A6E406FE;
	Tue,  8 Dec 2026 04:35:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I3YO-VXTNKOK; Tue,  8 Dec 2026 04:35:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD70740619
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704556;
	b=ZBWTaV/rRT3rSdMeSBh/H8cFpFYFV4oiif55BuZR9klkieLNMaBSy2DPB+0rRBAeoNwt
	 QalbixWX6sLRWaTrsyyH3oekyAJ+Ypqd3w33jWtvYwPLCQO2X5sPwjzzwrOtBA4n8ZPMc
	 0ByokePZUqk60UlbtjTLfudClLegGc3vOBUwtbafXD6jIkyKngVHeVqAjIUU1zqCfj1lt
	 hja45YrRQCRnssz2g1KdEHaGmignh0EKBp6ZVYdbmJKIuYBmp2L/Vxmu40lczuXEqu5p9
	 LgYegMqz75eNxVerMxv2xFXqcoNeKeXEeoISZ5Bfe8bYBRU5eKUIY7H5okBbIaqnpyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704556;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JJb4pAJ2wFoTqhBSmZy5lr8Z6LfdVQL2SNgSO5chPcc=;
	b=ewS+8ZLxwQmNvANwKhP4RLdDwCLGL/SCP++K3+K1rfrbxUPPK83KU1liE1CKvDLRQ8d3
	 3PTkvY80t9T9TAXg82CcSvDHOKKwldrh0FochqVsfy2fWYN5nVMDNkd5lTjTfyUuvD1hL
	 CdHSLyLUs+4HnYq1ipq3bre+BymYJ5/i0j65gJavdPTtSKfX3zeqfQEkcT6npWvliv7Vu
	 r3s8506PNE/NmmL60nd/rayZgE2dg29RC1rk+JHBpRlw+0n4TNttQjKLPs0Y9s2QBQtPB
	 qSvib2llXA6BOTsBvn0I6PMgA3/SZXaUO6t7BuGzqPutu+M+aMxaU0IyMPZQf53aZxQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704556;
	bh=JJb4pAJ2wFoTqhBSmZy5lr8Z6LfdVQL2SNgSO5chPcc=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=km5iIa7b3w/cKOsJlhbKCL8vNpncRva2RgHxIHapn+autQPKJl7G4bvcKFgNiKsu1
	 Q7+CXlF0QZ+o+gM4iBTI6MvvwPSGoSeT8f7S9EvdL0HBcoIuksNZdFt4MDge8Rt7dl
	 RPZWdPK8a0QBIwZzavKIZISVzikKpxZ9cWYN84LVXbe4St9jS5K28924ATNPxzvRNw
	 zIBGcAqZAKmqdrntlFBnzycASnHxYiUZoI2Ykl1UUE9QW4RNBNy+gpCgTJqOJUuL5v
	 WHMWG7atWPrWmmPuTNMBQQp/nM+R/3XngMWNsU5OC+w6bRb8iVvFnYeQbLDwL3zjEX
	 39a4550Nb2xhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD70740619;
	Tue,  8 Dec 2026 04:35:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 946EB109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7F5ED60762
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGsUHqIQ4WgG for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:52:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A83C060600
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d406::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d406::;
 helo=os0p286cu011.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=IESS/Oul
Received: from OS0P286CU011.outbound.protection.outlook.com
 (mail-japanwestazolkn190100000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d406::])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A83C060600
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JJb4pAJ2wFoTqhBSmZy5lr8Z6LfdVQL2SNgSO5chPcc=;
 b=IESS/OulUgeKn3BZCWMQVIXPPZH0iOjwByn2bfjKcgGkPtndypA6650Lt8XaFPAKp6zLciqJeOHyYvQhshdElSB9wYV5YNWRj6fkF6ZGTzL6D1OwM4XvHmflPp8Ey/+1gVZ/cElJ+8l5vVzpGbVy5dePGArMsd3J4Yk90GS0wXc2YjLDLAkdQQYq7Cad+5rJ5oW6MSntexRype4X6ZrZcbuL3GxIPtMB9q6fwq/dW3ZiVkvZ+sm6mVrJd77mZJ6w2V0i4FXFBkDx1A5GWbEgBpiFVp6wCuteL+Yqza0B+H4gLnbGUtnsMfiEx1hvtmZNmH+utq0g5jheDM2OnGDLwg==
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com (2603:1096:405:2bb::8)
 by TY5PR01MB18594.jpnprd01.prod.outlook.com (2603:1096:405:3e4::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:52:39 +0000
Received: from TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39]) by TY4PR01MB15777.jpnprd01.prod.outlook.com
 ([fe80::b66b:6b47:9347:7b39%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:52:39 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH 0/4] rockchip: rk3308: USB Maskrom, clock,
 and global reset fixes
Date: Tue,  8 Dec 2026 03:52:16 +0000
Message-ID: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0003.apcprd01.prod.exchangelabs.com
 (2603:1096:4:191::16) To TY4PR01MB15777.jpnprd01.prod.outlook.com
 (2603:1096:405:2bb::8)
X-Microsoft-Original-Message-ID: <20261208035220.476628-1-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY4PR01MB15777:EE_|TY5PR01MB18594:EE_
X-MS-Office365-Filtering-Correlation-Id: 5161f98f-08c0-482a-9f09-08df54deb388
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|37011999003|24021099003|15080799012|19110799012|8060799015|260925184616899003|25010399006|22141099003|4140399003|5072599009|21061999006|39105399006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?O9tgvG+3wlL90h0/bUv7SravM3lnLPDpUrCtq39BIsVJW9iazI7QEPxyUnzE?=
 =?us-ascii?Q?Eaq+Bbqn3lrV1pPYSfqACJAiRC+oYmgm9W4PUMipheZgU60ArT2vk0aJJ7Ur?=
 =?us-ascii?Q?iD+hl3MSFoegXnZfn5/4BOgyGsae7UsOsSc+pnUeJ/7qc5X/YkR+JXW05DKf?=
 =?us-ascii?Q?Vlz1USdz7XabgH3IxAgwtSe0tHZLnfy5AvQhBdBsCpvXdJOFW55FCcAEaaz1?=
 =?us-ascii?Q?kf/w597ZhWHv6RCfsX6wqlb8e8Wj/HazPegA5LdaMpADP8dnLWjTX4u0IW9J?=
 =?us-ascii?Q?P5vkMSsiAcB+oDerYieSqWvwOFfN0tqlNkHfLb/NnoQHCsCOvZ00BOh8Pt/N?=
 =?us-ascii?Q?c3mwJ7n/Z1YFBaXIvzW75BuKJ6OBvLWnOO0NanqwGHntkL3vMCv/4Htok+ww?=
 =?us-ascii?Q?bh2qOKrXk+suYJC+8cbwT7T2EefOsrGYXpi4gyHZ1ZAaKhK+xl0cGkwMoM1T?=
 =?us-ascii?Q?MFj4YLekIIaT9W0QeyCNl/lVH1J6xHnT1byNLqCFMlq4C0//aRFnaYyVgFy3?=
 =?us-ascii?Q?tYSokBmUq+/hGJom2Nrc36JQHXHXd/KwkQEpPF5tH2+qUTx+Ryj9O4ete3XF?=
 =?us-ascii?Q?lfJVwQtm+R92ey3mZxDlnJ9WdXrk0ekGNvRHeb1epmDVeezKfoVhgkD1bJI3?=
 =?us-ascii?Q?ks0f4O5oJCuTrt3AiqMaiJbtxqg3tB3LS+SAqy1EWR3KTyQ7HbE8y0K7Th9o?=
 =?us-ascii?Q?IqecJ0eq+Rto26+RFpksHJx9j7069Zs9/7uB3P7522sr9AZvPCwQCB4y7whg?=
 =?us-ascii?Q?TPPYTliBc+RrtnoJps57jw1GollceltyJmD0eM7TvihMVaaO5bwvwRZlxBEI?=
 =?us-ascii?Q?FxpaURGt5e81amCzweCxSEjyJy/CrXukfeax4DnAIvD/zlRL25oaaVJIvnM5?=
 =?us-ascii?Q?7qX5BubuNIXLP25OQm3EsgwK2FmTCLGjt3/auHuzv8QCvQ/JM3ufasg2OInK?=
 =?us-ascii?Q?JnrdyKWRBXcCDFPMj/FAxiHhXkCf+DLZmznzEG+QaN9kqSonjxIt4Z3ICyVY?=
 =?us-ascii?Q?yTIHtHyHMvHqWkbuv6QW2V1831NIvwehf1e/Qq/f54cyYMy8uvHhkyIhSOJX?=
 =?us-ascii?Q?u7ORQH7L?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KavCCkYl26L/wcpSCidXp0BFhIJO5sFsHGe4yG+TbGrB/YClFrJwq2bDV+oo?=
 =?us-ascii?Q?eQr94Ed84kCz1PQjGaT/quDZHUhudcYm4Ah9tT8KRvmPwLd42NKnzgO3S49+?=
 =?us-ascii?Q?1MJLXWEyZum2fkj2y9lmpnYQ+5HVymEtVMVaWE9bCxCxR6nhrxFq+YezhcMc?=
 =?us-ascii?Q?EEQm31Bvtlmv/DjZYGTmIfQlGZDRbworJ2nFZowm8jvze/EbTlQsAxHQkhXa?=
 =?us-ascii?Q?vLgFNSKg73pf142Lbh1Ua7NSv5YMZjQH+lf9YNdH9kS9qAIlWtRnCrS//OcT?=
 =?us-ascii?Q?rlCkk+Hlh/XFCpot50oQf+84mmEfTKuazhCrblllr3uRtyBEGHRvOSZz1YCK?=
 =?us-ascii?Q?W6W8F1MigjKp6XvnNoHTHilPT6fLLORohfsbrodB/KoI7fzX1XYGuFDkYGw/?=
 =?us-ascii?Q?PI2m4GzIrZN1wWC3DdV50/okZTff2qpQn+IyCTG7Xo5ogL3xsuy7Gk1Ka1PI?=
 =?us-ascii?Q?eZmVc9Q/Ak/CRUVTDU1ETTDVuqHiaxG+YwqbNa28fG4bR7ymD2QgOs0bEUi2?=
 =?us-ascii?Q?ADhp7OcZL1T19X28tg6YJeN+GrLXHu9Gr7apQgVMaIjBjgiKRXemZFUVkt1m?=
 =?us-ascii?Q?LaLYOQjTnOfOV4vPuuReEgudNrvONOwnXU7tQrV3gUSrskWaIToFgeaxX0ov?=
 =?us-ascii?Q?pv+6GZrGcFYQ0l82ICycqilmBWJoXTknZL/+5AUUACCa947/SG+uPqN+o4Bp?=
 =?us-ascii?Q?AiqjTyOvqFnS6vF/B6NZhhqqJXPFfQGoQ92/shPUN0lVZ08AgO26xM3pD+X/?=
 =?us-ascii?Q?VWHyozTokZv7AwobNrRxx3MqCz9GOSxG4Tl2otGpRRYTn2bUexDWWE1z8sjm?=
 =?us-ascii?Q?hql2aLWgudZdolYWqU21dsrqwNcnealAI1D3cI7njzysk2QpSaawsE//sy/x?=
 =?us-ascii?Q?dSLSOnrye0mqwSDUTBbQx+C/hwtd0oPP/L1IgbwwoWOx125g1gDRGTD5bjoF?=
 =?us-ascii?Q?6E7DRVco9fowLGfMTGTaddlTwsnMbrQX6h1Hr+NzmU1xFBU8WB+2U4NvS6KB?=
 =?us-ascii?Q?FrrYdiGEWPfDZEr7Ziax0UaC4kIlSPNrNYmXJEpzHxpa80FUJ0NmMuk03yRA?=
 =?us-ascii?Q?vctmXWnGCnnFmadn3OrVbj342MyXXP+aufrqKmh/n2IZvIZXWSCbcRQ4l0fC?=
 =?us-ascii?Q?VtnFDm48OzjdaAgot4EJwE32j0bdWzo2OjAKgAFn6/Nc/zAwK3fLzeMhdBM6?=
 =?us-ascii?Q?tpQPwFbtlKC57u9YvrnJfSFi04jpsc882L9Bpj9yquVVyJNSUsnZJz/msSxX?=
 =?us-ascii?Q?EqeVjO7ky4YnpuIV7x9Csabwdw7F4gvAfusKUBEDXTJxuAti26nubAp97iQM?=
 =?us-ascii?Q?wu/o+VBrE9eUxPohyUVl1sR9VYW2VD1JrRPnpVv9bWHGC0fXKG9hrqWQ1uS5?=
 =?us-ascii?Q?JoIVyouv8QoaogfL1mJgf8c2fmi8yHi4fYTRFHMmGjH4+OyLzmkcQfJSLzxk?=
 =?us-ascii?Q?S/Iuw3Mruug=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5161f98f-08c0-482a-9f09-08df54deb388
X-MS-Exchange-CrossTenant-AuthSource: TY4PR01MB15777.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:52:38.7145 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18594
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four issues encountered while bringing up mainline
U-Boot SPL and U-Boot proper on RK3308B hardware (including booting
mainline SPL directly over USB Maskrom 0x0472):

1. clk: rockchip: rk3308: Fix a copy-paste bug in rk3308_vop_get_clk()
   where DCLK_VOP_PLL_SEL_VPLL1 reads priv->vpll0_hz instead of
   priv->vpll1_hz.
2. rockchip: bootrom: Skip bouncing back to BootROM download mode when
   BOOT_BROM_DOWNLOAD is left set after warm-resetting into Maskrom and
   the current stage was already loaded over USB.
3. rockchip: rk3308: Configure CRU_GLB_RST_CON so both WDT and TSADC
   trigger a first global reset, matching PX30 and vendor init.
4. rockchip: rk3308: Retire the active DWC2 USB OTG interrupt (INTID 98)
   and clear GIC-400 active/pending/enable state before leaving SPL when
   entered from RK3308 BootROM USB Maskrom (0x0472), preventing Linux
   secondary CPU, TSADC, and FIQ debugger hangs after BL31 handoff.

Tested on RK3308B hardware booting mainline SPL over USB Maskrom
(0x0472) into BL31 and Linux 6.12 (all 4 CPU cores, TSADC, and
fiq-debugger operating normally).  Also passed the full U-Boot Azure
Pipelines CI world build and test suite (93/93 checks).

zjm54321 (4):
  clk: rockchip: rk3308: Fix VPLL1 parent rate in rk3308_vop_get_clk()
  rockchip: bootrom: Do not re-enter download mode when booted from USB
  rockchip: rk3308: Configure WDT and TSADC to trigger first global
    reset
  rockchip: rk3308: Retire active BootROM USB IRQ before leaving SPL

 arch/arm/mach-rockchip/bootrom.c       | 14 +++++++-
 arch/arm/mach-rockchip/rk3308/rk3308.c | 46 ++++++++++++++++++++++++++
 arch/arm/mach-rockchip/spl.c           |  6 ++++
 drivers/clk/rockchip/clk_rk3308.c      |  2 +-
 4 files changed, 66 insertions(+), 2 deletions(-)

-- 
2.56.1

