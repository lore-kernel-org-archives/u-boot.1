Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086D2606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=T/pPxCkS;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=XqJuiDe/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5490410A5;
	Thu, 17 Dec 2026 13:32:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9pxPBzKRvyOn; Thu, 17 Dec 2026 13:32:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 73846410E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514365;
	b=CE9SzPNv3OFou0JzpPMllRJZd4LCd5vhMPMAQmbMpdYiZb48rsjeeq3rUorqZ60kNwbL
	 ZpacYqQ7ifX6ppF/OOboqZW+hoUpSueXogHAFw4EtDfV67vyGx6i8YpqjWRq8hcSV286R
	 Rg1C7RV7+I7glgU8L8fAwDdC/XXHf+kz7mRiN9htl1a0deCfCrexsRu04vXeTqhzzLuF/
	 Al4pE8ocXV3d+4IL62QVp4TZTk1LL9sJ/sv/PzGyh5rDHtPP/52yl9xO3JhWw5VpqD2EM
	 5dJgNPeK7Yn9oQesr5JwQyKOxrpPTmhY5f8m/PlDUld8cy9TvlTzUzb+M974pwS8UWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lkAyYpogMctohAWBVXBJJP4ZaYjtFgMYKuNAt3h9q94=;
	b=p40UPQdbb5Da6eGn30RCcn/DIqqspAVCuatQMSd3Jg7ySFzGGEMrqYgtHwq6QyuyIHyB
	 ujD9vCx/H7yXxg8F0l+hpQHlornJ5s4/twdclNjn1ROzYr7DiwvuUIW0B/RN3QG4+aHib
	 lVM5qJRI8iFNxPYag36WkzYPA1x/tlVokYEgClzcy2d5wX+Hhtp2OQlp9o/YihVen2lx1
	 fh+/xV2KCyx3WExBSIm5a4JHh7zQV/ibQeKfifBBu3nuH1q8MAaQG/huep/lldh/o27V9
	 S0XF2WUgCTBwiLJrfk5BhKPgvF7XIhS7+A0a8r3XWsjJ9VkhgxHTo1q21WlLDS+Gmow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514365;
	bh=lkAyYpogMctohAWBVXBJJP4ZaYjtFgMYKuNAt3h9q94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T/pPxCkScY7fHHHDqfENy5rkJ/klf10NGmlYp7HGvaLEtywywLkRhzC865LkQ2hq8
	 /Y6FnYZjnJPfODTGVcQcHEtQnlY31UVn/R7YQGDCR90ucTpeEq6jmS6ctcTvjigUnZ
	 oIHvYGaLfAebomk+pMigtjlc3PKk2+KEUviEjbz1n1nByta38I66GP27BGdrRFfCbt
	 yflLZcrVyHapQmaEZE2fe1PA1euu8O+aB6gvsekIsgfmsAA5lhoAT7uZTrXqkoXv5B
	 D0PC3tzmU+V8tBmw4dRT0v/VQrFyscu4kYwFToT1aTL2++atc10POnBXpty3i/Ra8Q
	 NOnoGkP8YSWuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 73846410E1;
	Thu, 17 Dec 2026 13:32:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ADF2F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C99081F2C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tI4gl3yRzHwT for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:50:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9213381E82
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d002::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d002::;
 helo=mw6pr02cu001.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=XqJuiDe/
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azolkn190120000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d002::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9213381E82
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lkAyYpogMctohAWBVXBJJP4ZaYjtFgMYKuNAt3h9q94=;
 b=XqJuiDe/0F5meqdTQ8UH3vBsbsRCJ7EZVven4bkmL5S6ut6clKpb3BM/ocCuAtqpnuLdRSPtaxbeUNKYjaPi/Xz8se5cc2RqBz0kFUtWstRwGWmfCaWskEfSV/9mP9cyKC9Wy0MUbB7EcnyF40XSWZ+tfEoP8HvEgJ+hJ2agSP7ojLW2t57/OO3rNAKwRF+LE58nennG7GM5z8/ta6OtCeCYlKQ1378K+wLGnwsA9a3ywi1XmsxkwVWRMrPXCpvRUZJEWMnTkl/EVaFr6URFp1lTejmMCGtcwdo0NBjWXaJZxBJBdb4OnyXoScKCAVgg0VFwt5Q8VmDte+nIacChHA==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by BL4PR07MB10449.namprd07.prod.outlook.com (2603:10b6:208:4e4::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:50:45 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 03:50:45 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Andres Cera <Andres.cera@hotmail.com>
Subject: [PATCH 2/3] usb: tcpm: fusb302: Service RX by FIFO status
Date: Wed, 16 Dec 2026 22:50:36 -0500
Message-ID: <BL0PR07MB4132985EE7D5DB9EF9C55C74FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: QR2P297CA0003.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:6a::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217035037.2148466-3-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|BL4PR07MB10449:EE_
X-MS-Office365-Filtering-Correlation-Id: 69757656-efa6-4440-64f1-08df5bf0ed89
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|8060799015|25010399006|260925184616899003|19110799012|51005399006|5072599009|12121999013|23021999003|15080799012|25031999004|6090799003|12091999003|40105399003|56899033|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?QnhZWFI4d0QyM2gxTzdmV2poZy9UUk1UL3JkNzF5WGZEQUdZS3JLSEw1czEr?=
 =?utf-8?B?RnZtTC9LbHJWeG0yZ1pYanFKaTZDRktVQ3FrWjJkaVJJZnpreTFweGRDelNr?=
 =?utf-8?B?TmF5cFRLclpqWjFFVHhCSEpGbWoyNWN2WVlhRlY2ZWNpeC9HZk4zQWVVdzJX?=
 =?utf-8?B?dzYrTDVmYWdlL21kdzdrLzFOeDhiOE80Y1lZYXNCMUN4VGlyTUNodnpPZUlr?=
 =?utf-8?B?TEJPVlkyWEFsWGtkZERDdEVNeFhvMmFRS1JTeXhjbW9Kc1BzV2JHMW1oRUFm?=
 =?utf-8?B?KytxZGV3UDJ6ell3bGFoa21pR3RXTGdnMk40b0FiVGVoTGVOZVZXTm9Zcm05?=
 =?utf-8?B?eU56dmZMTGxDVy91ZkxFQjBibVgrbzh2WDFBVi9RR1h2cjU0NFExSGZ5TDZr?=
 =?utf-8?B?RDhYZEhYY0ZUUXh3R3E1Ym80U3E5V0h3Ly9idS9aOG45OUh6Ym8weTBuMHJr?=
 =?utf-8?B?VTlzVzJvWWJqZzVWd0dOMkEvY1Z1WUcyR0ZIV1R6V1Z4NkdESG1jWW5aenBp?=
 =?utf-8?B?QkN0RzBUYnRmcUdUTDZPa2ZwVndERDJHbDRtWTJSSFJTaTdKaEg0cXA3SmhJ?=
 =?utf-8?B?Z3FQaGltREhmb0tMckpXeW1MOFp4eC9yOXhRSy9KSkF2M3JWdDdiRTVjMHlC?=
 =?utf-8?B?ZGM5RjZJSkhkdXBlWmk4Y3N6RVkvVmJndi9leFF1c090VWRjVm8rTDJLejNV?=
 =?utf-8?B?ZVoyTnhrR1FzWUUzRHhrUnhGQU9LQWxZQVdsZUdkcm1oVmpJeU82SkxRQ09s?=
 =?utf-8?B?eldOai9YWlRURDUyWDJNYnI1VnNCckNQS214OFBRQ1F4d2g5dGlRTE9sanhr?=
 =?utf-8?B?d21UWm5wUWZQbXdZSEtwSXRGZ21YT0pzbmw1N3phZXY0TmE0SFppK1BRcWhT?=
 =?utf-8?B?d2s2dVNxY2ljOG9hNS9NY214cDhmQTVaaTJzSDJhRm5lSFVZb0xCTHhWNGhl?=
 =?utf-8?B?cmhUczRmOXd1OFpFSHBWdTZEL1dhT3ViL3VMd2NSNHVvclErRi9LZjk1OTRI?=
 =?utf-8?B?TDdKT1FCQVZ1cUk0NUswNU9BZmpSaVd1K2dLd2JRTGEwZkEvTVk1OWNxNDkr?=
 =?utf-8?B?bFh2MXYySzdiQWZIQWcyNGlTK05LRkFZdE84NUY4OHJXb1JuU09KbkRoaHVr?=
 =?utf-8?B?SUo5VFFKdTRRQUJsZ3ByRFpHVFQrdmNLaTkzL1lKaVB5SkdXbnNCZzY3OXVQ?=
 =?utf-8?B?TXpLSFpqVGx4SXFydTR4Nk1Ya28xMll4OWQxY2pxd2FScHJOMWdsOXF6eDFG?=
 =?utf-8?B?cTVBOHpDcmw5ck16emM0V3BReXlUV1RHTEJTTlh6b2VnT0RoY2g2NE9vN1Na?=
 =?utf-8?B?WVFNNmlqQTIxM0tBYjAwNE1yOERKYTlDeGNFS01GRm1TQlAxUFpidUFESmVF?=
 =?utf-8?B?TkZiRFJFcUhSNitHdG1aejcwaElTL3hscmtzRitwa0hjWWI0S3d2SzBxS2JW?=
 =?utf-8?B?WExHcHA1bHVLYVV5UlI0SnJuRUNEbUZVK2pjUlcvMTYvTmc5M3pyV2dZQzdI?=
 =?utf-8?Q?c5a5VOJ7JAi+q1sqTV2UaErUMKq?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V21iUnd4dUFqaGgvYUN6MXNleDhiYVhZRmVGTGIzWE1rdkUySWlOdjFaL3Ir?=
 =?utf-8?B?NkV1L2hVUm9PTi9IT2lTVk1jYXJOWkhwbGJlRlYvUGt3VFU0dVR1Lzl0TkhS?=
 =?utf-8?B?cXM3UXhML3lQRE1iZVFkNkF2NnhWbVFlT3BPbVNmOHUxc1pMZlBHUEt2TTBo?=
 =?utf-8?B?MnlzaW5PTGZnbXFOOFR0SGlrSTNld2FNbWtqMjUzNVRHb01oVWUyVE5EdkJM?=
 =?utf-8?B?VkFmVlZiak43RE94SHVZS0JHNmtoenpwWlVSQlh3QWpXWjVGM2ZTWXVuN3pq?=
 =?utf-8?B?L2U4Tk9xaDFIa1YyWTY4Z29Rc2taZ2pMTllRcnVFTWIzTFFKU3Y5cjQ3OXVr?=
 =?utf-8?B?VHY1Wm9qSEZZT0NJWWdaNVdZMDYzT1hpYjJUUVNoOEpONW56cXM2enZPdklP?=
 =?utf-8?B?b3pNWGhpVE1pQmRoQXlEVjBFY2pCZmMzRTFkdEtRQVgvSld2ZHVPRU9vakh4?=
 =?utf-8?B?RGlBOEJzTmx1cFhyWmQ3azJuTWVPTCtrVk9oWlgrV2p3MlJnSC8rMGZBYlhT?=
 =?utf-8?B?TTV4RTY2UkUzY3phRHNCZWtCVDUxUklVYm5kZ3gxUlZTdm0rb3FkTXcyL1k0?=
 =?utf-8?B?QUNLbm9ub2RyWDhxQzBCeTJSUlBDMjdGaW9CYmtBcFN2M2hvQytFbWRobHF6?=
 =?utf-8?B?Rk1oRWJCUkY4RENvZC9SNHpaNEJlVVZPUzN4aUpyVlhmcENWcVZMaGdURUc2?=
 =?utf-8?B?cnNsa1lwcHpmMUpCdStyQkxiQWhUa1N2cEFkQ0IyOWJEN0JNa3NQalU0bnA4?=
 =?utf-8?B?T2gramJaODQ2NHJnS2tMMXZIekw4VUNxOEtyRldnaVVnNGw2Q0hnWlFFZXNX?=
 =?utf-8?B?bzBtbEFyV2RXTzlNZjFWYmpXV3AydmdYektSMGkvVDBWekxrVm9XUWwrcEJU?=
 =?utf-8?B?aEFtSEs0RXRhWFVzUXZFWGVpaDYwMENFRHp1TWRTd2dTcWhuKzJHSFEyajQ2?=
 =?utf-8?B?bTdkMFoydlhDSi8wWlV1d3dnWmpYL2hRanpRZHo4YUxTSHVoZG1DTW54REov?=
 =?utf-8?B?V0h2SEI5SVhhUGZjVkEvUm41SEJBREx4NThJQ3IwRHEvYkVKMkJOQkxiOENZ?=
 =?utf-8?B?MlNTdnZmWnV1WjJKbUhnd0wybDY3Q052UUNyKzUrdGx3NytkYWpRRStPNTQ0?=
 =?utf-8?B?MDY3bEJqa3VqK1VmMXFMZ3QzZ0kvYmc1NEM1ejZNOXFCZ1ZuM0xTZm1KNXE0?=
 =?utf-8?B?M0ZsVGdTbzhTcnh6aExha3VBNnhKdkxXbm1ZbjlicXNzd1I1V0FIR2xjRlZt?=
 =?utf-8?B?MEFRWUFmRWx1MzR2QmltNkpNdjBFbzgwdFlCcHNwYTU2SHZoaXduangxbHVT?=
 =?utf-8?B?eFJaVFlBVERuMlA3Vlc0OVNpQ0Uzbmlod2hDTG1rSUVCU2ZBT1pqTWFxamdp?=
 =?utf-8?B?dE1BNFVuTmJjVk03eS9sWUEzVDcrUzRwbHNpWkJrL09hS2w5elViMXdXRmxv?=
 =?utf-8?B?Qm16NmxHTXFqOFYxaklVWnJ0QVFJN1czcFFHSXhROHBNc250eitoem44bkI0?=
 =?utf-8?B?NFgrV3ZlUjZwU2RRU3l0ZHVqK1VmNlliVlByZitRT29lS09iRHVEZkFnMjVq?=
 =?utf-8?B?NzdTQ1dOQXdWODVTQVkwSmFJd0tadlAwNGdFYjZCdzVEZjhjOHdmVFVqdEZW?=
 =?utf-8?B?TEFCbUpSN3NqSDdzd1ZMMnVzazArM090K3RkMVlHT2hIdlhhdGo1ZHBHaXp0?=
 =?utf-8?B?enF5MzFzVE5RSTB6YnVuM0dmeElpOWNLT0ZDSFNjWlZxQmZOMTBPL0NIckhP?=
 =?utf-8?B?c1hwODdXbm5UOXlTREF6aE1xZlNrNnZRem5LZGYzTjZrVGtGeFo3dlZ5MW52?=
 =?utf-8?B?b1B1QlJGVlR3T2JCTFdKNWZKc0o2UUIyWnVnL09kNEthREk0OXJGNmk0WC83?=
 =?utf-8?Q?zwC7rrbA4mEaC?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 69757656-efa6-4440-64f1-08df5bf0ed89
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:50:44.9913 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR07MB10449
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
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
 drivers/usb/tcpm/fusb302.c | 38 +++++++++++++++++++++-----------------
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

