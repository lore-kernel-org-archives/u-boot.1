Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55D4606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q1UONn0H;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=GNbP8w0D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31B560F91;
	Thu, 17 Dec 2026 18:58:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0E3H6bsbD0qY; Thu, 17 Dec 2026 18:58:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 84FD460FFC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533900;
	b=ZQsuJPSyN6+ZyHyyiFfcN4lWnJ0gru+H6XLIKVbH9ND5TamJLFSNeE1vJ1SWqOdFIDhK
	 IGqSsIVxyRijkwFk8edrJde6WAacLxB2KId4PmgFn95js8HazGMrL1RfEpDR1ssbKxanF
	 Z1vVARpmHT+nYQZTfhCNwV93/XFGVtWxSrfdabp0DPVqoVVpH4h/fQ0y6lCWIKhc6nmll
	 Z4lzFnmt9jWX4dlFke8isk4hn7rm9V09wD7403KwN+A3uR+fxELEuze5SfLiYqCAJtRXU
	 9NJ0BHxUemWrZBMiYieyUVy6H/W0HAmi/NUd5zNnTlAjN2DatfIbJQSnTgnaM0c2BkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533900;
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
	bh=6WM8hrrN6p+rETNsi+ulJuPMUczzAXlJnSbDTOhhRZQ=;
	b=nH0qvEnIBUSEQXUKSd159ExdzMZjhmaraYldOLgkq/9n2P0V0q/RGhagus+KcKJ11xXt
	 WNW4vmG3P98ifps65gXiODCPLWd3nhMEFung5TfXmPwdpmixJ/shUymMNHN+iKOOFAKMl
	 sAOQbBL9YC0v4GFVo4494OLku+KHIyq3w5d9y6kI/2AKnVzNE5eVOvS3+9iFrmgFbd8Ju
	 bYVbcYmtOQgUyVtLelYcpwKtSFXtzcwHpxlb6rbGrFYkmDUa/b5QLCgukbLROiLm78iao
	 meFjILvkFtoks/29qwqCyh7d1OngatAo3oA6VAHrLi553wD/HR3dV1OczPAna96pm6Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533900;
	bh=6WM8hrrN6p+rETNsi+ulJuPMUczzAXlJnSbDTOhhRZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q1UONn0HmrehhqVCC2/cWQY48rGbKxAPBriaho2X5C4zB0oAUruD+zVzqLT9y7k+6
	 qgCK4rrgArvVM3Zhe3Ub+jk1ejhX91nmkrJRidV+CDJNGv1XKT0W3ugABf+GCoWn2B
	 6Z4/EK/e4dVLoSc4MZ8XufjdEnTTWi1XNYa96H2zO+20Mfk+vG6XMPi4AOmoGGmCxt
	 IJAJXUoImrXG3jKEnqrUE9YHDqw17vKbeSmPR6NRK71xrKwPL5It0jqeDGPWtvzZ55
	 FnLostW1d4z4f5RdcIBXdT1LtC2QjYULF9CFDNQpePXyuMxJurBqkFuZQHDn2+Kvzx
	 2lYwYyPHXoSqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 84FD460FFC;
	Thu, 17 Dec 2026 18:58:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 89E06F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 701C9400B8
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M07F-Q5rfViM for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E0854008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d111::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d111::2;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=GNbP8w0D
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d111::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E0854008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6WM8hrrN6p+rETNsi+ulJuPMUczzAXlJnSbDTOhhRZQ=;
 b=GNbP8w0DBVglnzgHbuYhW40kixLWlRvYRA+h4Xnh2WKMGdLujgELiYfqBjQ6D9pbuX2QM4UTFMG25+FmdDI/INiJCzOLNT+dKejI+HicJA59K6y8HlCr/1+5qGcG98L6WhugzxIv4texpYVj2jpZhhK4hv5nlq3uH3TKOdAwJ0V+59F+F9rUwMY2zRnFyGyyfDPG/0VPaCVq58w6weGdA7cz8JYna/hGQRheTlK8Bf/ywgeqSfoHlojZeowwL5useiTCBB9D5qvl0OiUHD/IP3OCwV1vCkiZQ0DtlnaIr8TnlIEF+0mpVXScylg9a49sDPBdZqVzzvnXlugjs7pUTg==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:09 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:08 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 4/5] usb: tcpm: fusb302: Recheck the CC level after PD
 activity
Date: Thu, 17 Dec 2026 13:57:57 -0500
Message-ID: <BL0PR07MB41328625C0E318C9B4A922A8FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-5-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: b800a560-e97e-43d9-110b-08df5c6fb0a4
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|25010399006|51005399006|6090799003|25031999004|260925184616899003|19110799012|15080799012|23021999003|5072599009|8060799015|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?OCtQYWY4ZmMxZUx0ZmwvN2ZZMWVNZG9CM1EvSllsTExEdzcwRkszeTdFd2hK?=
 =?utf-8?B?Mi9uR28zL1hndHNEMU8zMi95TTJUQ0t5eldqNlZqckFVNmU4SmlnTUNKenZm?=
 =?utf-8?B?a3gxOVEzTW5LYVdNRjdzVkt5RTRjallla3RJSDNvRkRuTVZ4UkwvR2M3SVc2?=
 =?utf-8?B?OCswM1UyL0wveThwbzQ0aFkzOFBiek56bHlVa2NhUElSZHUwaEE2V2RyZGZx?=
 =?utf-8?B?b3Qvbk5kYmdaSkpzRERqcHNZN0R1QUlwZkhCaTNDWUR5d1EweE5LL2JacStu?=
 =?utf-8?B?YmEzNzFUZ2dHUnk4eE9RMXEwa1hKWStPK0lNd1NEM2Y4aGtWcFNyYUlpVXV6?=
 =?utf-8?B?VHM1UElFbXorcnFvTjJvRXdKRk45TndQSmk5a1I2c0FzcC9aUWJURlI2WjdI?=
 =?utf-8?B?Q01ZSWVlTHZsejFOR0xsSFh5N2tPRVB5bHdJQlNXSXRqazcvTXlubGcwajBO?=
 =?utf-8?B?SHZ6YnhQYkhMajBMeXB0Q3FLdWZoVFVSS2daSzM3MFQ3UERKUFZUMEJOK0Jr?=
 =?utf-8?B?SGJTM3NzbC9vc1Z5L2ZWYS9ueUsvS0hNamhPMnB3T2tSQ3BTRGVRbWV4WE9r?=
 =?utf-8?B?aDhBSUVnakFlQ2k4NWJMNDZpNmxrbmdZK3R2WG1RaC9lc1hMWXUzTHJ2R3NO?=
 =?utf-8?B?bFVZdmY3emJJRk1OOFVURnVNRmJVZGhoa1ZzR1M2eUpPZndSdk1aSFJBYmZs?=
 =?utf-8?B?NkdaMisxdFFDbkw1Vk8ybFE0aTk0ZGF3Qk5OMHRia1ZwbnVCb1dGOUlZZnI2?=
 =?utf-8?B?bEg1bVJhOVFTejhyb0IwZzlGSjFxYklSTnI1R05WM2VJc3BoWVRFV1N4c1Y2?=
 =?utf-8?B?Y1lFSEZoRnUxVTRwOE5TRTVmQjBxRlRrSFY5WkpyeFgzMkQ2TUlHaXJ5dXUr?=
 =?utf-8?B?eDFZT1o0cjFua3REb0IxNkE3SWd1cHdzbG42allhQnJENy9FTk1LZFlyNUpp?=
 =?utf-8?B?OWNQekJXVWdDaHV2c0UxSWd1aWZqdDNaUnE1elBvUHZOK25ueDFOTlhPYW5j?=
 =?utf-8?B?Vys5RWtmZVlGallDUTUvRFk4ejQ0dmlvTWFmbkNtT1RHRlN0TTBMYUtwRll2?=
 =?utf-8?B?bnZwVzZCTGtqenE1WlBjWDdrempQMVVvWlNUbTFqNWZidWZmZGdST2llMis1?=
 =?utf-8?B?Uy9KdmJQNnRHaUwrd21xaFh5dW1YaEN5ek5vdkVyV3BvNWhGSmIzam1vRnMx?=
 =?utf-8?B?K3FiaEV1czMzV1dYemQrb2VFSXRwd3NLMjhpU2RrOVozK1l5L1YrR3hHU216?=
 =?utf-8?B?SElORGtrcHNCZDl5NjJOdHF5OHRhendrSzE3SURGeGNUbDVPOFRibHlkdysx?=
 =?utf-8?B?WS9lS04zb09YaXR2cnlRYkYxM1llSGxCODFacjhSVWtBYURVNFhpTzBNV2wr?=
 =?utf-8?B?R2V4dzVLVmdhcnc9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eko0bGNwUitaMHpzRDVlcWRPaC9wTDFUQkF5NWtwWlRSdFN4MldJbzRCYzNt?=
 =?utf-8?B?cDkzZ0hMNjNjYlM1VGNaVFNXeU5iQVVYQ0dGZkk2VUhHMC8rRHRRZHFzZjZv?=
 =?utf-8?B?ZDZ1emZ2L0hCZUV1SW9oaUtrRnpNUmVONCtKVlhndFFkT1pQVmwwN0VINEFY?=
 =?utf-8?B?WE5ZbUt5eUgyVkx3WXJzcEdRSW1KdjFlUXRHRHVPY24xemJaM2RxRGJTQzRG?=
 =?utf-8?B?MjluMTlDVWtFRjBsMUdMWUFocjNpTHd0bUJjVzRjSkx3VVg4UnRLM1BKdThI?=
 =?utf-8?B?YjJkcnJSKzhHUklBNjAwQVc1a2JEc3JrL1hUUUp3TVNwUjdMVDQyK3hUVVN4?=
 =?utf-8?B?NW1aUW9SWUhQT1pDVUh1VFBwckNYSTF3RHF3Si8xaGtFdkxJNzE5KzRDdlF1?=
 =?utf-8?B?YmowU3VaR04vSHB2bENOdmsyQWpOV0IzUEw1UjRoWVBMMjlMMFpERkptYXNm?=
 =?utf-8?B?c2RmSU5ESExFUUtHMGFwdWdqd1JNYkU3TlFqQ3lTUXo5aVY3RG9Ub2N2ampI?=
 =?utf-8?B?M21Remh0V2hKRW1nMGZvSk9ra2o0R2JUZlpwWDBuWEM5ZUdac1huS1NKNU12?=
 =?utf-8?B?Q0pscW0yMERZV2U4SWFTd29zQmYzaWRNZGFDaVBLYTRUcDJpOEQvZWdFZ0t2?=
 =?utf-8?B?RlFqcVZnMDM0aUlnM3lJVHVPQVNOTENKejRlWm5JSWpiQndobEVVb3lCcFpp?=
 =?utf-8?B?OWtZWjI3b2FqT05OcUo0aUROaEh4N3lDdDdiWFJWV3UxV2xFVE1EVGZEVmRE?=
 =?utf-8?B?Z3IrTTI2cmxPQit0TDl2U1ozaGNJWVo1SEVWcFZXU3FTUFdaZlRZRzY0b1kx?=
 =?utf-8?B?RTdRZTBwRUtFRnp4cG9ZRjVnZW43eElpZytUaXhydVUxWmJibC9qUHE4U2xF?=
 =?utf-8?B?NmRtNGxGZTNVWUJXMnpJd0dKRGpRWjJ5UDFYMTJjbXZxMzgxTHB1ZjNuR2tP?=
 =?utf-8?B?S2djQ3ltRXROTE5HVXUxMFJkMFQycnRyVGxzaDdRUGZkZHVuQW52MTZoOHRn?=
 =?utf-8?B?cHpkdm44VTNudnlUZ1F5SFdYOHgyMUxva2RGSFBsUldHblJQMStXWDRob1B0?=
 =?utf-8?B?MmljSE03ZzYyRTVuRmUzUThXSWJVMFYwMGMzZmt5enZzc0JtNTVDMkg5WElz?=
 =?utf-8?B?QStwSmR3VGVHS2FYbFpJZWJhNzdsN3FoQXM2bGx0ZUtyN2lzSUd2ZHZhZE1q?=
 =?utf-8?B?cFVBL3hYK0p1dmtkRlRoZm9UNklRK3BRdDdwdjZ4cFdTRkFocWVTRW5VMmtj?=
 =?utf-8?B?QXczUzJSWVA2cnlvQXlPTHZBbjY0dWFadFJ4WmZEOWFNUkg0SjN2WHQwUmdN?=
 =?utf-8?B?RW81Y0M3aWNrOFZ5MHZXWC9JWndVVkR5bFJvQ1RQL3BDNUFtcUpqemxuRFB5?=
 =?utf-8?B?aDRqSi8wUE5sOXhJZlMveDNoRVFCR3BFOFdja2tKckpQL3hCSEpHcU84cFRU?=
 =?utf-8?B?K2I0M0pJTXIzNm9IMEltNlVmWHE4MkJoNVo1eUJ5ek40VkdmUlloNHk5VFdJ?=
 =?utf-8?B?WU9YVk9Rb1NKa3VlQXRsZHdKM3ZDRGE0ZU8ybE9pbys2Q0pURzl4NmFFMlRN?=
 =?utf-8?B?bkhzOG5MdFBaWXhnR1VURmY4SkdpRmRIV3hKNG1EM0c4T1IrcW5OUTRXM3Jw?=
 =?utf-8?B?eURVT041Zk16a1BQMWh2Um5yZXZjdWxKc3ZLdGVpclYzRy8xeDI4eWxKeWpj?=
 =?utf-8?B?bFRqR1NVejVKZEQ1WU1jblN0Q29ZenVheTB5R0NWTURHYTFBM1ZVUFkrNVJu?=
 =?utf-8?B?Rm9FQ1ZuVzJqdXNtL1NaZXpaWUs0eE0zNmJDOTI2dGV0SzRsd3VUV0dKMGFh?=
 =?utf-8?B?cnNadlQ5Z3pvL0kvcVMzeE55cWZhb3ZiSmxzdTNRSnl2NG1FdmZDTDl1NmhK?=
 =?utf-8?Q?FTNko3gW1wgvg?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: b800a560-e97e-43d9-110b-08df5c6fb0a4
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:08.8625 (UTC)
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

The FUSB302 can report an open CC pin while a PD message is on the
line. The BC_LVL handler logs that it will delay handling, but still
uses the sample and notifies TCPM of a disconnect.

On a ROCK 5B+ powered from the front port, I saw STATUS0 read 0xd0
while the sink was requesting power. TCPM went to SNK_UNATTACHED,
started discovery again and reached HARD_RESET_SEND. The cable had
not moved and VBUS was still present.

Keep the last CC state while ACTIVITY is set. Retry on subsequent
polls even if there is no new BC_LVL interrupt. This matters if the
cable really was removed and the level stays open. Clear the pending
sample on a quiet read or when restarting toggling.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Changes in v2: New patch.

Tested with a 243 us delay before the first poll after Request. The
control and recheck runs both saw the same eight STATUS0 samples,
including 0xd0 during Request. The control reached HARD_RESET_SEND;
the recheck kept the connection and negotiated 9 V. Both test builds
stopped short of transmitting a Hard Reset.

A host model also covered removal during activity with no further
BC_LVL interrupt. Ignoring the first sample without a retry missed
the removal. The pending recheck detected it.

 drivers/usb/tcpm/fusb302.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/tcpm/fusb302.c b/drivers/usb/tcpm/fusb302.c
index 6632895a..cfd89787 100644
--- a/drivers/usb/tcpm/fusb302.c
+++ b/drivers/usb/tcpm/fusb302.c
@@ -46,6 +46,7 @@ struct fusb302_chip {
 	enum src_current_status src_current_status;
 	bool intr_togdone;
 	bool intr_bc_lvl;
+	bool bc_pending;
 	bool intr_comp_chng;
 
 	/* port status */
@@ -301,6 +302,7 @@ static int fusb302_set_toggling(struct udevice *dev,
 	if (ret)
 		return ret;
 	chip->intr_bc_lvl = false;
+	chip->bc_pending = false;
 	chip->intr_comp_chng = false;
 	/* configure toggling mode: none/snk/src/drp */
 	switch (mode) {
@@ -775,8 +777,12 @@ static void fusb302_bc_lvl_handler(struct udevice *dev)
 		goto done;
 
 	dev_dbg(dev, "BC_LVL handler, status0 = 0x%02x\n", status0);
-	if (status0 & FUSB_REG_STATUS0_ACTIVITY)
-		dev_info(dev, "CC activities detected, delay handling\n");
+	if (status0 & FUSB_REG_STATUS0_ACTIVITY) {
+		/* The level is not valid while a message is on the line. */
+		chip->bc_pending = true;
+		goto done;
+	}
+	chip->bc_pending = false;
 	bc_lvl = status0 & FUSB_REG_STATUS0_BC_LVL_MASK;
 	cc_status = fusb302_bc_lvl_to_cc(bc_lvl);
 	if (chip->cc_polarity == TYPEC_POLARITY_CC1) {
@@ -1220,7 +1226,7 @@ static void fusb302_interrupt_handle(struct udevice *dev)
 		}
 	}
 
-	if ((interrupt & FUSB_REG_INTERRUPT_BC_LVL) && intr_bc_lvl) {
+	if (((interrupt & FUSB_REG_INTERRUPT_BC_LVL) || chip->bc_pending) && intr_bc_lvl) {
 		dev_dbg(dev, "IRQ: BC_LVL, handler pending\n");
 		fusb302_bc_lvl_handler(dev);
 	}

-- 
2.56.1

