Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BBC606A68B
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l7WIWQEd;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=oETr/Tjm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=oETr/Tjm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9CFD402BE;
	Thu, 31 Dec 2026 09:38:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sqtbsUpoqYwX; Thu, 31 Dec 2026 09:38:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 374B0402E9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798709898;
	b=m3INED/uI7tpfMcug88w4Tiiv6CrXFn3gYnJRXLaOq1sbrm3kapaMaYyFVQB+2yWbsNv
	 gQyVaI8R8ewjk1QMY/eo7p7b62B5d1qTAQGZiiKjUHuIiaU3KJXoeRGwBIXcXB9+UvF5z
	 /KmrGPOAIynohzJUEzJ3rF1WLgmY223IVT1+0nU1w/lqJCkNBM8FwyMZYvxQaX4WFYkGC
	 EQXtHuyCjfmYsTaxC1pKfkLV8BXtN0MRUwIjOUZyUF3S+ThNGN4G597Zt0bUbUD56FMM+
	 lgEJbelBdhFAoZs89zmWlMloZuOVCtx1eUMwRjRfU5RJEN0vFI6K1Eseg4leSG2hkAQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798709898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:DKIM-Signature:Authentication-Results-Original:
	 Received:Received:Message-ID:Date:User-Agent:From:Subject:To:Cc:
	 References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 NoDisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NRY9kA/COnAqNggYk8TBHiZD6o3Mfe4Xs+SOqE/voVg=;
	b=dufjWPIyjFtPexI87YiGkUaTPDu5s9H5m4Twr2ikMi/LPGcndMc1KoGuzT5HZAG+nudV
	 M5nPFJBj6oYXA+3mVz59HhIL+wc7xkMI6wq6XLiOhhFG3z0GCxwLF0J5f26+RAkXx/dB3
	 plrHmZG2qyc71Sak2LnxgCoxZotLB1l0Q/WZVCfHzN7hQ/w7jnYLt1IhbJZ7wPfny6Lfw
	 1fnBAUIQVSHM6Yao333t7n7ZpjzdM/t5VSuiojGHVaoX6AHoWVTwoaLm/TIURK4SzmJvU
	 o0wNq1yy6qkXBXYgh/wxJoHo2fp5Pb0k9SgqYgyHxv+uBkdf1a6Hm4wG3hefdRR8Zcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798709898;
	bh=NRY9kA/COnAqNggYk8TBHiZD6o3Mfe4Xs+SOqE/voVg=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l7WIWQEdkdMxlHizGwF6377osP5tVMJvR8jvDYFr0api9jz/BzMabVpjMhM+raUKw
	 8xBIhJZnql2nGDrA9eJndOiBEis1xrafvnKxokopCZxrsVE8r7vGDo88l0fPx//Ofw
	 S30ISLsIUD0JlPSOqZ6AKuk6BJwPFRstq2UgZtL5pPLdcgOrWBiyuNg4iy/5fEPByF
	 4Uy/QWK/gVG9Ro6DnbXIyC+87RO66CI7DmMQsiJdQ33Jnq9M3wrKX07dKfJ38R3rJ+
	 uNKfwIMrkpalM9TBE5xNC0J2paBLk9Yx1DepXDggVUSNZkKlHSGWkGcCKymgKYKZ4I
	 LA+P56N+5yKXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 374B0402E9;
	Thu, 31 Dec 2026 09:38:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EA683F3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 04EF960668
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IC7g82H0BwsD for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:38:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DBAE56061F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=2
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=jerome.forissier@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=oETr/Tjm; 
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=selector1 header.b=oETr/Tjm
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DBAE56061F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRY9kA/COnAqNggYk8TBHiZD6o3Mfe4Xs+SOqE/voVg=;
 b=oETr/Tjm9+WFHJqUF4MTBcmR6ivE8YnwoqJFQAUnIENz6dDjdwayMTeyuFReMkEyr73WEHCpb1ODjOr9R3KIG3tePX9vd0s9M3m0Zu0/EHs94mUGB0mF0dLbEA4Gbuw/QiAWEfqGP5NsESLrPLG/yNdl7lKb7BaWjyU8I552EwE=
Received: from AS4P192CA0028.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5e1::13)
 by AS4PR08MB7901.eurprd08.prod.outlook.com (2603:10a6:20b:51c::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 09:38:06 +0000
Received: from AMS1EPF0000009E.eurprd02.prod.outlook.com
 (2603:10a6:20b:5e1:cafe::14) by AS4P192CA0028.outlook.office365.com
 (2603:10a6:20b:5e1::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 09:38:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF0000009E.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9
 via Frontend Transport; Thu, 31 Dec 2026 09:38:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRY9kA/COnAqNggYk8TBHiZD6o3Mfe4Xs+SOqE/voVg=;
 b=oETr/Tjm9+WFHJqUF4MTBcmR6ivE8YnwoqJFQAUnIENz6dDjdwayMTeyuFReMkEyr73WEHCpb1ODjOr9R3KIG3tePX9vd0s9M3m0Zu0/EHs94mUGB0mF0dLbEA4Gbuw/QiAWEfqGP5NsESLrPLG/yNdl7lKb7BaWjyU8I552EwE=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16) by AM8PR08MB5713.eurprd08.prod.outlook.com with HTTP
 via P2P; Thu, 31 Dec 2026 09:37:30 +0000
Received: from AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3]) by AM0PR08MB11733.eurprd08.prod.outlook.com
 ([fe80::29d7:e9ba:ff69:a0c3%3]) with mapi id 15.21.0755.011; Thu, 31 Dec 2026
 09:37:30 +0000
Message-ID: <e94ef31a-3eac-46f3-88d5-b8d5d9d0e1ae@arm.com>
Date: Thu, 31 Dec 2026 10:37:29 +0100
User-Agent: Mozilla Thunderbird
From: Jerome Forissier <jerome.forissier@arm.com>
Subject: Re: [PATCH 1/3] net: nfs: Reorder nfs_pkt_recv()
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org,
 Andrew Goodbody <andrew.goodbody@linaro.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, Tom Rini <trini@konsulko.com>,
 nd@arm.com
References: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
Content-Language: en-US
In-Reply-To: <20261121170127.942522-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0063.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::18) To AM0PR08MB11733.eurprd08.prod.outlook.com
 (2603:10a6:20b:740::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR08MB11733:EE_|AM8PR08MB5713:EE_|AMS1EPF0000009E:EE_|AS4PR08MB7901:EE_
client-request-id: 880bf74c-669f-4ae2-87e1-864e25d1f076
request-id: f13fc79e-37fd-4ced-6e9c-08df6721b065
X-MS-Office365-Filtering-Correlation-Id: 47d0ad38-c853-4c45-5067-08df6721c5ae
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|56012099006|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: 1IW+3wgMcq541LJjAkQw4kwNG8bNeCQM36EnsK0Q1RUSUwNbf2veClTyuyPAiM6bzW4c63FpHZ84uBXjxyOumQ1qpDpxOhxA/mnxOQr8giftVeP+v44LeYfwIuAkHbybQPOcztDLMNnK6jiu/BEjS3J+aGK7ytcX5ekCtUuL+Ffg8Dq9fS+nIPs0XUgezKe63S/zFVT+bHx5giZybJMmH919XZXkGOUdL+GpeAVdxrL22u7yDkK+5jdFSX8K5ySiIIL17j3cUu9p2WfaQxE6F6+yI8WFgmhat7F6XIy6nbOlp1MfRAY23Bd93Q3tpyHxNQxd4FSmYNiPVGVw0CcFWVLyswBE9H3uxyShaBLftWWTGlP+BYCXZuwUxkVAkB+q2kn1LUzw/uY96SAlLOFSzaprwIu+oeAAU3nWLcsAVkJilkrfLK/Bl11SYS82Q54bYuCsMnX+hVZs0VVHGQgIG6ZG25tkPZ5YZNV6PphuzroTnZeuxPIoolE4XRU5U8Hmypt6r37P9LY0ogqEPtTWSn0oDf72MF/8TNNjWdNMzofce+sizY8uzuxM6Ekm+QAuHzY15EflBxRfFSqdjseHZuvitMsuLHSB7o6UMlFWWJya7mdvdcp5pWdkgPSXxKxE8Ud2zh2vS592W0TXOP3ZgdPLIS0Ux9t5VcdrRLTpL4A=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: O7kgyxm3tWZNtBCNBDVU0eMYv40YJp6pmmb9nGpQm9xBusnRC5q7FVeWzvEA6LPTDEgD7asfpvTfoyXpOIod7nj7kdQ0Ch4M+oF/2RjhRVjVpoJJl91WwIlEsbIjwSXZbug+KoJ7kZ74VS6BByIgXor/XOq9nD5Xk+1PrSGgmAgxyLlaL6Chh593IvdycP2CHjcXY9HySNrYCoZS4jT50cBGPE5ReQslrcUSZsHr/tX3OZlEIfjH8YTPG6qtCtSrXqD1uek/f9JNLO2BCULDvrEO4JJ6jtW42qiHiML+zXMczTP47B6anLBVOW/qJOzNk69UTtYBu81LlXg+vBbLkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5713
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: f13fc79e-37fd-4ced-6e9c-08df6721b065
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|23010399003|35042699022|376014|14060799003|82310400026|261223233116899003|18002099003|22082099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 2g1SjWitzkMgWVo2EvaOCID3Mrva6FOWvNRXyGfMrmXJHYznHWA1VewyXicoHJBAW/f2NxnFsNxG/790Ezb9KFTPYH6TaeGCAHkpeYBRkMFkDjrYGKCdHLwFfslzLKd1E7AEbSZNJK7vnQhllIiRAbJznw4n1ubMlyQBV1K7/0N7O2cmipyIGtZRnXW73HNMVg9G2KJkL1yhJWSq+20h/4nAONc39O2JYsu++9AVZJfszRbvnMb7/7040a7qHcS6BM9sTJ4JECfcOpP8VPiO7nYTrE38qmxWG4Lhadko1g/jGM8fHCtRYjMRYoT484339Acgrys/skU4vulPFQ9Az3aMLhga7kFNAeO9JFrf3EIW2d6WnBENQxmyAAO1mwK0BMOL4LhOyDYwJYG2TCT1Qd39p0MOusGgd3IeHyAEj3JiPv8zPdUjolrglrhW68FlvoxWU15VUVhougxZl7hzsBQIxBoPez0J7i9ZxzZNfs0+WVofjkz74Oy+DWAm2mBEJteuSudNgFcWSzIEfTHV1hy3HFlqtNnVzM8gmZMO1AvoXcZH1yG2yajCarjgOp2aSjOaWQOymgEjKJ/r04+loE8tDBvTCWwrr6DPHm9BqfJ8bdUBb190E01cCcQFLjjGI7P6/2S0rQU/wwdnTAr3TiKV+74yuB6ZAnqV9iM9or4DuhGDhuXtFxn+BKIQvlZ7a5QCd8lrLPucES4OmsfG8g==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(23010399003)(35042699022)(376014)(14060799003)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: i/KIqNSEhcUcFNGAWT95LMd1h7mXcjfHpxkM9BxcdP8wJSRCrC/ov5dZ19+TI+JdYOIZrbWMjD+fnMSqq47mSGItw4+hW6VsmlgArvQZm/jHkeHV74Q2Otxh1/sXuQgliee0MjovjsOSIStnQbM+eRm40bYBR++C62QAsldTOaym17mxktxagXPwbGwmlk2sntw1ROFWn6okzsqO5VYkC3Zz66tM7hQWbBgKAW3e/FVBuja9VpTUn83JAyuzUeRDQjA5hoi5RttNmWSBO003z6cDn1DnRXLA0cT6ZCMPonSOf9BloxISXQaUzQTzANGy687Ox0Rt3lJmJ+rCmjCZHHhMCEJlH+g42ld0H2PkkihZqIjCeZVg8srN24v2YYVnVTfxIy/c1zbBrOB2QBCVgxxjjFnClR5a8vqtFhrpzmeOc4qjIuzn10xGz/qNJxUm
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:38:05.7137 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47d0ad38-c853-4c45-5067-08df6721c5ae
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7901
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On Sat, 21 Nov 2026 at 18:01, Marek Vasut wrote:
> Slightly change the formatting of nfs_pkt_recv() in preparation
> for removal of nfs_send() call from this function. No functional
> change.

Reviewed-by: Jerome Forissier <jerome.forissier@arm.com>

Thanks,
-- 
Jerome
