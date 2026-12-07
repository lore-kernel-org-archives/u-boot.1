Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F31606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 09:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uj/1zFYC;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mc5dn9B4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=i8xPThro
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E91F080E4C;
	Mon,  7 Dec 2026 09:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWDc3uDKT60y; Mon,  7 Dec 2026 09:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D4E4480E70
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796635422;
	b=a75T9i4fg4Ix7Wip4ODNJcfSGrb3O7dlyv3kMLNeHldIv0SipY9+uyenaG7/J3asAndW
	 G2urjDCujYDupyEz1R9D4fWetqQLHEfRsub9o0HSY4stwdM5wyXoA/F8Mh4XjUpHvwKCz
	 gPquiciWT/F3HbsMP0SEeNHAj9hFrqTNeKLaOOvfjsb2WbkZ5b6UpE6KjfAPwIj3YNxym
	 dOS9m9xac4/VFtL9Ws5TjcRHRk29u+hI3E6Ygmcs29UOCVKawlUwZ+tBHVWtl6TdL6RwR
	 e2MNGMMK2ae7gEAgFBi0eNucpOCPk2EgpUlHXbefqhTBi6/U2Ix4Nr4oMwLA5ZBvvMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1Sdq/hEWV9E4TEGJJM8RBr95HKF1HsagkLJR0ay3vus=;
	b=gZEt/+ji3Xw+T1rP+9lln+u5GZW8ybkQaQyIBwNmnGpwros7PNSvy1Zpsd4W7/ac3F5a
	 P1uzfDRAHQldDhoAEraUPa0BZMbrxN5KifdqU1EwOPwMEZiuHSK6p9z3ErYgNlvZ+pNnl
	 ATfWopyKftZPb7Udn4jliDEnDwY3czLbcXmohXo9SjbDz9Fz7Gs+E7zYpF2vt8b18VenT
	 ozO8kySPm7L8kL5FnQML2rUiF369Xjvs8qAkR+lWBemHPJbDK3Ija/iSZ59s+VfO/7XYT
	 5bbXP5qtjjmBdBf7l18Fv8ajfCIcjVRH3QFfS/fIFDDe0bfx6WGBQ1/ggBU5YjYSX4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796635422;
	bh=1Sdq/hEWV9E4TEGJJM8RBr95HKF1HsagkLJR0ay3vus=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uj/1zFYCTWraXD9uGRsHRPTYJGrCzgKUjzfUS98W8undictTZ4kXeLOh72qQutibQ
	 owtm1z0KAfVBEHXe2fNPJFeNhrJS20QA7ts+zBXFCYEg1igmZKDDO3cMZ540dIXuxf
	 yXNHFVVKmfyO9YnZIhX5EtuRrkHvh+bMuQZZoW3xGAzkFkPqUCNpPNyYd0nvOn6Fwo
	 ljWW+wXrqqF78R5UKEOnikgqtBgHK/a8uLu+LsxbvG21OxvvTNRlaN0N0v8XYNcqrm
	 uQk5GKPXDtWRpk4NH70wbNZUVyV7/RvVbfu/6SYRTFFMUhMIvUm1e3ej4T5xAXfpEK
	 2h3sq7SfpZMyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4E4480E70;
	Mon,  7 Dec 2026 09:23:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 577E825C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:23:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 48C9D60613
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:23:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id siuMKxxm_rP9 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 09:23:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 409AD605DB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=mc5dn9B4; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=i8xPThro
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 409AD605DB
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 09:23:37 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B76kUTm3080959; Mon, 7 Dec 2026 03:23:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=1Sdq/hEWV9E4TEGJJM8RBr95HKF1HsagkLJR0ay3v
 us=; b=mc5dn9B4ujc8rjUK6RyxOy9CXlCMyzZbAGXxYP23fKr1wdHAT/ToEJT39
 WacK9HUPs7DdmsnhrWOs/UmPSN9e3LjFNMB+aU0ITqDqNmqG0JmA8vWwBSCMqqCs
 VnkJ0lCp+9vhBj4N1RaQO91NRG6h60/OchLy7+yL8Kgt6o2vZpPG9unPioh6kpNS
 AIskYEWOS/UGUhszlpFj+fdt++2uU2CQtY43WWcaMEtxldfccrqFHkgeSCear2/K
 qTu2FEhiOBw3H/LzBgz090/JUtF3+midlbGuqJxH8kUcdAZiHDsSCVfsM8P+1/Jl
 jT9RITY+If+DlDQnRwgDcNksYBkmw==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012019.outbound.protection.outlook.com
 [40.107.200.19])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jd2mtckpx-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 03:23:35 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Sdq/hEWV9E4TEGJJM8RBr95HKF1HsagkLJR0ay3vus=;
 b=i8xPThroI/iireCdbI3a48WGeBS0GcqPfPLyx0uwM+LDSigjb2mdHz568b3pn1NQxoXQcgQ2l0hHhvK9JJfIx0ZLpQiQ1R29jLxZqJZR186FtACxYf2U8L6M4DLMKzXWKgz8iIeOc855f7v4QHt9IqSlxNAcPR2XrraNF5i7RdM=
Received: from CH3PR10MB6715.namprd10.prod.outlook.com (2603:10b6:610:148::21)
 by BLAPR10MB4850.namprd10.prod.outlook.com (2603:10b6:208:324::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:22:57 +0000
Received: from CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc]) by CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc%6]) with mapi id 15.21.0688.010; Mon, 7 Dec 2026
 09:22:56 +0000
From: "Garg, Aksh" <a-garg7@ti.com>
To: "Kumar, Udit" <u-kumar1@ti.com>, "trini@konsulko.com" <trini@konsulko.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Topic: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Index: AQHdg94X1IkCNp2qy02vQsAeEbrIs7dOH3QAgALsNACAAChZAIAAHVYA
Date: Mon, 7 Dec 2026 09:22:56 +0000
Message-ID: <dc7cd234-e8db-4d72-9645-67bc70fa1a2d@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
 <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
 <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
In-Reply-To: <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6715:EE_|BLAPR10MB4850:EE_
x-ms-office365-filtering-correlation-id: a2cd8370-77b2-44c4-a412-08df5443add3
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261021121427099003|261009223027099003|4143699003|6133799003;
x-microsoft-antispam-message-info: Uu0NRdjUNCj3SWqLsKjrVfRt9sRJ8WnoZqJdci0kb4xYZjvqfPf++37efuVqSS3+1YZcwPrKy/lHzQL+nXaZi4GV/txzNRTrZtrQ9W/HweHsSGmQycxzEiyqUnHM/QvaEaTRdnkbnhcp71vxF3pF5zyFNHwmLHKrLfuI0IQqcG5pCQxzYBBueH6fjI6ma2cgHiegQ4CM5ny/HcZsUR0fZJR1ZuaPHRWxwYtilaquyh6JihaBQ2vrMrDsQJHdDq9fTiIs6AO6YqB0nWNGmcEojn/Qm8wOFidjTNjnz/Ksh80tIHHB9WH/iEmk9+wMEXZaSvNRQwtGrKq/qYrfitcgeDxJVyl+mfs+UknMS6n5pjXAYbACuEuAam8G6TjUxHQkcvOf3kagjdmoecz/shX1W8PzsUKUoutHYhtaFo9NThAmgN2sNjKS/FgccfU3GmSisIHk5kettGEhJOaOsDPOi4lCsuALXcfvJ3uJn+CG+XMFQsrIAFDc6TQ4eo9c+A9LVQ00qRG0O9CD/9Q3HWva6ZEcUQlc1RhAuaJJbzifHlXGwrvrHUd2fACQPgy+aGI8qWwlbdqUkNeVzm6HH/nlnu9KWyqY9FVqO4csB3aEjYpXWMYbGQSJpeQS4TWieShnv9D4RhdzVMrklzkZXyZpp5mUFlMCzCZ7W0+ELBylZOG/Vlvow9yP5+WAAOIe6Xwd
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6715.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MEIvbEhSRHVwSUpGcUNDbFJWWnQ3NXZna1NLd3BUZm4xTjF6TVlVWGNoSnc4?=
 =?utf-8?B?aDQvNGlmeTNzN2hIZUN1Y1VoWjEyUUtJZEJYNzU4dUZmRTVFQ015L0gvVGhR?=
 =?utf-8?B?SnRBdml4VG1zZjVDKzVXWTU3V2JtWnV0ejNjSTFyVmEwMHEvRlI1eFVKNFpO?=
 =?utf-8?B?Zk5FN3VCYlB3L0MzNnhBZVJzM0gzVnBHOTM3MmNpemI0aDhQZ3VUV1MzLzFM?=
 =?utf-8?B?OGVFV1AyQWZscE43aUdJOG1jR1psTEJvZEZDeENmTjc3aVZqZ3d0V0kwN1VP?=
 =?utf-8?B?WDRBWGdCaVZDWDZMbStCaWNsNW0xQU9hNGNPTFVCZFViL0NtdUQ1Smc3aFJp?=
 =?utf-8?B?OGF2K1JEbFk5UUJWVEcvcFNVaXJ1YTR5cXduc1UvUmlQQ3Bpa2FNdnNGdlRl?=
 =?utf-8?B?OUZNM29PUVRMSTNtaHF5cWpvZnpReTgxV3B2bDFsZlNtSDFxVXNFVDRBV0xi?=
 =?utf-8?B?N1VJcG14N0hhV0xhL29jbFlQRnFwVWppZ2l4eHc2MzdBbXBSZSsyMi9nbFQ4?=
 =?utf-8?B?NU1SbGhpVTV6UFVOazFHM0pIUkg5UjMvUmNZY1lObVo3V0ZkMGpaZTQ5Tmpa?=
 =?utf-8?B?d2gyOERRbGhWMHZ5YmRSRldoWmgzMFRQQ1AwcTkrdVN2bEgxTjhzYittNVho?=
 =?utf-8?B?MXQ5a1YzUnVLeGtaNG1CaG1aN1U3NWZad3htaGJRNmJJa2EvaVVuUVJ2VGhG?=
 =?utf-8?B?alJoNHhSK281VnF4c3hJcDlUbHNnaStYS2xHY3c0ZXhMbHN1R2Y1bFdsNm9r?=
 =?utf-8?B?Ny9VeTV5MDBHbDJmekprbDJaelh3VHBBT1h1aVFYbDFra3FHUGM1cmNjbjBi?=
 =?utf-8?B?ejdyMmo4SHNaVW9OenNKWmJqNFh4VXQ3TUN1bUwzYktYQWNBNmVSWWRjM2lH?=
 =?utf-8?B?dWpqekRhbmdqQW5pUmgvaGJZejZrZ1c1ejJ3NWJ1YjA5aTBvTFpMZXhucUV4?=
 =?utf-8?B?SU5rbEV6ai81YWgvVmdrWjg3eS8zS1lCc29DbVJvRmgvMXViZ2QwMHVmRUMw?=
 =?utf-8?B?QVdrc1I1R1NDdUkvU3h0VXdlMmJwYjFsSHJtUmVyNUFtc0hwV1NvZEdFV25G?=
 =?utf-8?B?OFVTRmwwbFdRODNHaEpldFpIYkk2dTRuYVpZaURUQ3g5dmVNbTdxYUxFYXdo?=
 =?utf-8?B?aXFOWjhPSHgrSXY4eHlaeVRUTEpjRFJKalpSWFQ4L0JlaUkvUjV6cXpvQnpP?=
 =?utf-8?B?L0Uva2ttdlF2S2R4ZXRzczNhVG5hUW05bk5kamE0MUdpb0RQUWYvT3MwdTMw?=
 =?utf-8?B?U3lkWEJJbC80R09tUmhJRVczc2ZUZEVLVUlRd3cyZUpXUno5STRZNjNZQnhY?=
 =?utf-8?B?K1VpZlhVVUI2V2VGd0FuejhQc0dOQjVGcHlQL1ZUU2tqckpHQ0tIVGMxb2Q0?=
 =?utf-8?B?eGtldUNHUjFxZTlpYUswa2xYQ0hneHdCMHdUMERmNWlYcWpsdVoxTklaRHYw?=
 =?utf-8?B?Kzc4UjJ4Zy9uR0ZiK0liZERkWFFCNitkT1F6OE9ibFlNSi9wYVJ2cm43VWE3?=
 =?utf-8?B?T3lmeGYvaDdrVkgrdWh3ZDVFLyt1ZHZzMTNURnAyRWZlUnFTMFgrUDVIQ0Jr?=
 =?utf-8?B?dFN4RXFMRXJNdUxRTHpQSGZnVk0zVld3RkUxQTM4R2FRNmVqSG5EcXROQ3pN?=
 =?utf-8?B?aTFMZm03QzQvV0drTXlEWXJyUGx6ZWpHZFM5WlhwYUxGVVVXNnlwY2JiL2Jz?=
 =?utf-8?B?UENLdW5CK2pmUW5KNkM3VXNGSlN5Ry9pNTAyZU9aS3JGQmtRTFdFYXJEeUly?=
 =?utf-8?B?Mkw5dTN0eWlXT09TYXd6TEMzWDlEb2x5SEtOSGx0TVlGdkZGL2JQSnZRUXZP?=
 =?utf-8?B?T3NQQ1JsYUMxSTJNeVE4UUVDV1NkaU1lcjRuNHpNYkowZUQ5Mzl3dStqbEgy?=
 =?utf-8?B?STJaSkozKzhteVV0TTMrQ25JSXIycmFMY2d0OGNxMi8wQ0FCR1R4MzJTRmVT?=
 =?utf-8?B?TGFITEM5NkhZV0lLV1IyWVVxT2wzRjVBbWh4OFRralVWOGpWaXV4LzVkS1o4?=
 =?utf-8?B?RGtrNTdkR1oyZDZpbGN0c1lxMnBMUnhUVXRUZUQ0Q3Y5eEtQaEwxa0pGem40?=
 =?utf-8?B?Wk1uYTFtaytsazVoRURwd1k0Vjg5UHhUTSs3cGNJenRLRTN0U3BaalJKWGN0?=
 =?utf-8?B?NW1md1ltczZ4cExSb2x5bG9WbFhlMjIxT2VnN3RFMVVzTGNlcEdPVGFXUVZp?=
 =?utf-8?B?RFhza2lCUUtiRW1TcXpkMjdKT3NLdjVuV0t4K2Rrd3ZnWHhqelpidzJPc0Zn?=
 =?utf-8?B?U0JPS1ZTelhWRzFHQ1JBT0M4aEVZSVNEUy9HaGg5bWJGajNGcW1UWXNIMm56?=
 =?utf-8?Q?mWLVLTR/V91mVUuq7R?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <64CFD4A1DE48814EB1E8D2C9C220DC0F@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QZ3fSh+3NQM1xSoZ5l79L1LNQ7lNCRYzuoT0+GYTT+FQqOeynNjNQQmn3KOfq9uyl4WeWK57mc0AcPwfOZdwsZ8nrYOmhWzcSqn/M7I/4iCEALUgoG0es1Sgnre9HhMrdd0uLoiNpt3vpAj0X2nCqgzVM4yNR24YiyK1H8FaXRVATCVp6LwD187GTI/wDRc0IpoS0gJNvK3M7v7ZENrS36wi51/A66KssiquSsN3lojurSRI4h5Vj7TZAN/xU9xFyyIj6n0tD3RtbX+QPcfFGc1pfqM3gTSFoa11486l0Yqfl4JiTIs7mZMbfF1g0Ah2iWuTPLwzOvOQRtpw7t2ItA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6715.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2cd8370-77b2-44c4-a412-08df5443add3
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 09:22:56.5326 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qwnyvNd4jUCxDIBRQ+cemaAURRSSBy/HbiMy9fCsBBmJptYhRagmtSK0Eh9NA3hJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR10MB4850
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyOAJiwezrhqo
 6f9BfAsLDoiF+sSUVCV1WrcjWK2tOib0PcN+KMR6DElmnuuIUrDTpOxO12z2gN1Oov/sCVLCKlV
 BULhdzh9DCI8g7rnh3fOp+UezBcmrMBcYkTlxli3fLdVw9mzwpsFYNiM1JjTHGGhrn4zdH6ywIi
 HeWnP9nQJ43lX1ob+sjP5DPpCWD4qHysciLEwHA5g7GN0HvE+JsvouI71c/d9s5xB3URaneVoUp
 GzyJB+/NbQPWlIjpLWa77A0ToNQb0aY91Y22at5wjsOgtmlUXIOYqa4EtNj8RNo9Du/Wx571fXt
 JrArd0X5iRsgvKLCucX/PmMf5ULTXmBwBgCAU3h4utdt6hTbeiaGm85wPc+RLnWyZVwh66gDznS
 lFRp6PMSX3cgdQ6t9J8CkspyRV3m26vyAboiODMxCdoZlQFziYNqq9kKzG4i4S3VCQrwvk1vbXZ
 4AsYgEtdZCmKn6KSZog==
X-Proofpoint-ORIG-GUID: PNlen9GwixVN9irBdAwNJYQCvmMr8g0m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX7ntZg3wpGp3w
 wrdJSt/xVPwerm+WstjLy+Q5oY0QkabnHBOXuMeIA9ZX7eUhZah+nJx3N7GNiptTHLLsO6tBs8g
 hM9smCd/lYcJqJt1wW3d0RTvyGiM2jc=
X-Authority-Analysis: v=2.4 cv=crQOAF4i c=1 sm=1 tr=0 ts=6b167b17 cx=c_pps
 a=jJxBgQE0Gv9vBhouG1T1Tg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=P-IC7800AAAA:8
 a=sozttTNsAAAA:8 a=aqPsEDH2o8RuchhqEvAA:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: PNlen9GwixVN9irBdAwNJYQCvmMr8g0m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 adultscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDcvMTIvMjYgMTM6MDcsIEt1bWFyLCBVZGl0IHdyb3RlOg0KPiANCj4gDQo+IE9uIDEyLzcv
MjAyNiAxMDo0MyBBTSwgR2FyZywgQWtzaCB3cm90ZToNCj4+IE9uIDA1LzEyLzI2IDE0OjA1LCBL
dW1hciwgVWRpdCB3cm90ZToNCj4+Pg0KPj4+DQo+Pj4gT24gMTIvNC8yMDI2IDQ6MjUgUE0sIEFr
c2ggR2FyZyB3cm90ZToNCj4+Pj4gVEkncyBKNzIxRSBFVk0gcmVxdWlyZXMgVS1Cb290IHRvIGNv
bmZpZ3VyZSB0aGUgQ2FkZW5jZSBTaWVycmEgUEhZDQo+Pj4+IHVuY29uZGl0aW9uYWxseSBhZnRl
ciBiaW5kaW5nLiBUaGlzIHByZXZlbnRzIGFueSBycHJvYyBmaXJtd2FyZSB0bw0KPj4+PiBjb25m
aWd1cmUgdGhlIFBIWSwgcHJldmVudGluZyBtdWx0aS1jb3JlIHJhY2UgY29uZGl0aW9ucy4NCj4+
Pj4NCj4+Pj4gRW5hYmxlIHRoZSBQSFlfQ0FERU5DRV9TSUVSUkFfQVVUT19QUk9CRSBjb25maWcg
Zm9yIHRoaXMgcHVycG9zZS4NCj4+Pj4NCj4+Pj4gU2lnbmVkLW9mZi1ieTogQWtzaCBHYXJnIDxh
LWdhcmc3QHRpLmNvbT4NCj4+Pj4gLS0tDQo+Pj4+ICAgIGNvbmZpZ3MvajcyMWVfZXZtX2E3Ml9k
ZWZjb25maWcgfCAxICsNCj4+Pj4gICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspDQo+
Pj4+DQo+Pj4+IGRpZmYgLS1naXQgYS9jb25maWdzL2o3MjFlX2V2bV9hNzJfZGVmY29uZmlnIGIv
Y29uZmlncy9qNzIxZV9ldm1fYTcyX2RlZmNvbmZpZw0KPj4+PiBpbmRleCBlZDk0ZmZmMDg4NTMu
LmUxYzIxODA2MjY2NiAxMDA2NDQNCj4+Pj4gLS0tIGEvY29uZmlncy9qNzIxZV9ldm1fYTcyX2Rl
ZmNvbmZpZw0KPj4+PiArKysgYi9jb25maWdzL2o3MjFlX2V2bV9hNzJfZGVmY29uZmlnDQo+Pj4+
IEBAIC0xNTUsNiArMTU1LDcgQEAgQ09ORklHX1RJX0FNNjVfQ1BTV19OVVNTPXkNCj4+Pj4gICAg
Q09ORklHX1BIWT15DQo+Pj4+ICAgIENPTkZJR19TUExfUEhZPXkNCj4+Pj4gICAgQ09ORklHX1BI
WV9DQURFTkNFX1NJRVJSQT15DQo+Pj4+ICtDT05GSUdfUEhZX0NBREVOQ0VfU0lFUlJBX0FVVE9f
UFJPQkU9eQ0KPj4+DQo+Pj4gRG8geW91IHRoaW5rIGFkZGluZyB0aGlzIGNvbmZpZyBpbiBSNSBz
dGFnZSB3aWxsIGJlIGJldHRlciBwbGFjZSB0bw0KPj4+IGNvbmZpZ3VyZSB0aGlzIHBoeS4NCj4+
PiBpbiBjYXNlIG9mIGZhbGNvbiBib290LCB0aGlzIHN0YWdlIG1pZ2h0IGJlIHNraXBwZWQNCj4+
DQo+PiBEdXJpbmcgZmFsY29uIGJvb3QsIHRoZSBycHJvYyBmaXJtd2FyZXMgYXJlIG5vdCBsb2Fk
ZWQgYnkgVS1Cb290LCBidXQgaXQNCj4+IHdvdWxkIGJlIHRoZSBycHJvYyBmcmFtZXdvcmsgb2Yg
TGludXggd2hpY2ggd291bGQgbG9hZCB0aGVzZSBmaXJtd2FyZXMNCj4+IGxhdGVyLiBJbiB0aGlz
IGNhc2UsIHdlIHdvbid0IGZhY2UgdGhlIGlzc3VlIG9mIG11bHRpcGxlIGNvcmVzIHRyeWluZyB0
bw0KPj4gY29uZmlndXJlIHRoZSBQSFkuDQo+Pg0KPiANCj4gDQo+IEluIG5vcm1hbCBib290DQo+
IFN0ZXAgMSkgTG9hZCBycHJvYyBmdyAocnByb2MgZncgY29uZmlndXJlcyBwaHkpDQo+IHN0ZXAg
MikgTGludXggY29tZXMgdXAsIHNpbmNlIHBoeSBpcyBhbHJlYWR5IGNvbmZpZ3VyZWQsIExpbnV4
IHNraXAgcGh5DQo+IGNvbmZpZ3VyYXRpb25zIFswXVsxXQ0KPiANCj4gV2l0aCB0aGlzIHBhdGNo
LCB5b3UgYXJlIGRvaW5nIHN0ZXAgMCksIHdoZXJlIEEgY29yZSBjb25maWd1cmUgdGhlIHBoeQ0K
PiBhbmQgbGF0ZXIgcnByb2MgYW5kIExpbnV4IHNraXAgcGh5IGNvbmZpZ3VyYXRpb24NCg0KRm9y
IExpbnV4IHRvIHJlYWQgdGhlIHJlZ21hcCB0byBjaGVjayBmb3IgYWxyZWFkeV9jb25maWd1cmVk
LCBpdCBoYXMgdG8NCnNlbmQgcG93ZXJfb24gcmVxdWVzdCBmb3IgdGhhdCBQSFkgaW5zdGFuY2Ug
dG8gRE0uIElmIHJwcm9jIGZpcm13YXJlDQoocnVubmluZyBvbiBSNSBjb3JlKSBjb25maWd1cmVk
IHRoZSBQSFkgaW5zdGFuY2UsIHRoaXMgcmVxdWVzdCBmcm9tDQpMaW51eCAocnVubmluZyBvbiBB
NzIgY29yZSkgd291bGQgYmUgcmVqZWN0ZWQgYnkgRE0gcmVzdWx0aW5nIGluIHRoZQ0KcHJvYmUg
dG8gYmUgZGVmZXJyZWQuIEhlbmNlLCBzdGVwIDAgYmVjb21lcyBhIG5lY2Vzc2FyeSBzdGVwIGhl
cmUuDQoNCj4gDQo+IFByb2JsZW0gaXMgc2FtZSBldmVuIHdpdGggZmFsY29uIGJvb3QuDQo+IEhv
dyB3aWxsIHlvdSBlbnN1cmUsIExpbnV4IHBoeSBzeXN0ZW0gY29tZXMgZmlyc3QgYmVmb3JlIHJw
cm9jIGxvYWRpbmcNCg0KQXMgSSBtZW50aW9uZWQgYmVmb3JlLCB3ZSBjYW5ub3QgY29uZmlndXJl
IHRoZSBQSFkgYXQgdGhlIFI1IHN0YWdlLCBhcw0Kd2Ugd291bGQgZW5kLXVwIGluIHRoZSBzYW1l
IGlzc3VlIGFzIG1lbnRpb25lZCBhYm92ZS4NCg0KVHlwaWNhbGx5LCB0aGUgcnByb2MgZmlybXdh
cmVzIGFyZSBsb2FkZWQgYnkgTGludXggYXQgdGhlIGxhdGVyIHN0YWdlLg0KSG93ZXZlciwgaWYg
d2UgZW5jb3VudGVyIHRoZSBycHJvYyBmaXJtd2FyZXMgdG8gYmUgbG9hZGVkIGV2ZW4gYmVmb3Jl
DQp0aGUgUEhZIGlzIGNvbmZpZ3VyZWQgYnkgTGludXggZHVyaW5nIGZhbGNvbiBtb2RlLCB3ZSBj
YW4gZWxpbWluYXRlIHRoaXMNCmlzc3VlIGJ5IG1ha2luZyB0aGUgUEhZIGFzIGJ1aWx0LWluIG1v
ZHVsZSwga2VlcGluZyB0aV9rM19yNV9yZW1vdGVwcm9jIA0KYXMgbG9hZGVkIG1vZHVsZSBpbiBM
aW51eCBmb3IgZmFsY29uIG1vZGUuDQoNCj4gID4gWzBdDQo+IGh0dHBzOi8vZWxpeGlyLmJvb3Rs
aW4uY29tL2xpbnV4L3Y3LjMuNC9zb3VyY2UvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5j
ZS10b3JyZW50LmMjTDI5NjgNCj4gWzFdDQo+IGh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xp
bnV4L3Y3LjMuNC9zb3VyY2UvZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50
LmMjTDE2MTINCj4gDQo+IA0KPj4gT3RoZXIgdGhhbiB0aGlzLCBpZiB3ZSBjb25maWd1cmUgUEhZ
IGZyb20gdGhlIFI1IHN0YWdlLCB3ZSBjcmVhdGUgdGhlDQo+PiBzYW1lIG11bHRpLWNvcmUgY29u
ZmxpY3QgcHJvYmxlbTogd2hlbiBMaW51eCBib290cyBsYXRlciBhbmQgdGhlIFBIWQ0KPj4gc3Vi
c3lzdGVtIChydW5uaW5nIG9uIEE3MikgYXR0ZW1wdHMgdG8gY29uZmlndXJlIHRoZSBzYW1lIFBI
WSBpbnN0YW5jZSwNCj4+IGl0IGdldHMgcmVqZWN0ZWQgYXMgbXVsdGlwbGUgY29yZXMgY2Fubm90
IGNvbmZpZ3VyZSB0aGUgc2FtZSBpbnN0YW5jZS4NCj4+IEhlbmNlLCB0aGUgQTcyIGNvcmUgKHdo
ZXJlIExpbnV4IHJ1bnMpIHNob3VsZCBiZSB0aGUgb25lIGNvbmZpZ3VyaW5nIHRoZQ0KPj4gUEhZ
Lg0KPj4NCj4+Pg0KPj4+PiAgICBDT05GSUdfUEhZX0o3MjFFX1dJWj15DQo+Pj4+ICAgIENPTkZJ
R19QSU5DVFJMPXkNCj4+Pj4gICAgIyBDT05GSUdfUElOQ1RSTF9HRU5FUklDIGlzIG5vdCBzZXQN
Cj4+Pg0KPj4NCj4gDQoNCg==
