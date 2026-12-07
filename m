Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BE8606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 05:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HOrIVwxa;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WiLz9dm0;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nVCjQk75
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FE2840693;
	Mon,  7 Dec 2026 05:13:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WC9plSDBQpbj; Mon,  7 Dec 2026 05:13:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D394D40681
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796620422;
	b=fJ8qQyw6dSZwROg25oEocQHnbmY4gJWiJYD7eA0ssYWi2Q+aEXZREblguieqlnOV9eiX
	 mZKaWnZXDYGak7J4GwYtJRlJjN1iRZIxHRXrjB09RfASntiJLydP64/7BT/CaG+5IsNhX
	 737jj6lvNj3MkLNeutVAI9DM+SCvpreGSLhmD2EWY+q4wgPETRU+Peitc9/yhQzp17Td6
	 wUhPbilbpJQ+sJB/LyHtMo0GzzICo0u/R+W6Dm4xl7Dwu3MhOgfmg/8zbO6uaGzaZikSs
	 o3r4iDlIjTvc/iCOhfluNGVn5Jbo8nc1FKw3ym6h15Q0Nmgrft7HyrrpuN+aWr9M5gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796620422;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tDm8emtMecyMWaCfxRXIcld78ung9dE7cFgvbW9SzxI=;
	b=k/36cq9tL32CZK7zahrLYJhvtNdfp/dcLcO5upyhgg9zKOMK/S+O1tFINR6kpvUdTRpd
	 vOCEN1GzwCThNZqp4XMUiDC3PZl1nza2i9qMg7zk2iz8IT5z8/TQHS4wlRKVjaQctFA32
	 RcKzsR0khLck+9yHFQ/z8gEj9BGEE3Anx9mVZjZRK2cqXRo4eg1hY1m5HfcrY5nTn8p7x
	 AIvubV4m6hkSbwlzcw5S15E4nRG5+UlZL99EjuCwBTYRYn0E07XL1lVl0DRBzMFzhDTZJ
	 lpZlDC7mfSlsA65PQ/LFeg9gKCZJtZLHURC9Qwphptz4b7NmkgOqg1n/TTFX+9ijK4Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WiLz9dm0;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nVCjQk75;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796620422;
	bh=tDm8emtMecyMWaCfxRXIcld78ung9dE7cFgvbW9SzxI=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HOrIVwxapTdkxfjTqHG34G14TYCWeoB+/AULp9+lxJUdyOFiXvZ6g4BrcUo+SgbU0
	 dawk5BIYO9Sbc0tzITpWii/at2MtQYP7uUFRr6gqjF1Qh5TiddWTOxP/4rYCH6rTNn
	 0erup8MeYhf2O3PBS57xR/T3MlR0F8kdw//7+F2u+bkUi0jRzdOVsrD1RtM4amc8Zn
	 AJBOkizhd4y2D0JXvT39pBnPupChE8hgy0d8rbqKZG2u4/zAPkCydfv4qKaqI7AWQ6
	 5zYU9dSdP7Q1sy6hE2yiFyB5WAPfcrXktfPQ9lf8s+eG8vgvGhVlVEWV8SXfCj9Yyy
	 9jt5k9EVDPkow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D394D40681;
	Mon,  7 Dec 2026 05:13:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2533325
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:13:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B818040681
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:13:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SG91TE_l0Dfr for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 05:13:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1456A4067D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=WiLz9dm0; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=nVCjQk75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1456A4067D
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:13:37 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B74NP5a2347129;
 Sun, 6 Dec 2026 23:13:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=tDm8emtMecyMWaCfxRXIcld78ung9dE7cFgvbW9Sz
 xI=; b=WiLz9dm0BFZx41zAsdBjc5Bio/BBzqsn6dREY7+py8e5ON+2bEazMe9t9
 jaWz+37fl+BMP9wm7wCYv7LLHR1MzP/DV7cGSNdllSWi7fx30YXfKVkprdLzj1Te
 hAS0R1Vv48cfFlQHeKuQ21JDmZepOlzakWljjmqDJ4g+K1aRmR2q8fxvg0ZNrvkL
 DQ4ytIzrWZCnZFzZpXjhLJ8fTXJZ3VHUwfSoAYojXuNR6i0bMdgz+fnnvisYVxUW
 5aqx1DpruARg+UrcdwgA6MMUXW9nG6LybXiOeVsFzXYKUOpYrM3bqeUzy1CZuuYR
 s/3Ni4bpNj61Oehk4d/1j80xsawHg==
Received: from sj2pr03cu001.outbound.protection.outlook.com
 (mail-westusazon11012066.outbound.protection.outlook.com [52.101.43.66])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxr4yb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sun, 06 Dec 2026 23:13:36 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tDm8emtMecyMWaCfxRXIcld78ung9dE7cFgvbW9SzxI=;
 b=nVCjQk75uS7FcKCX6WvcT1CtB+VN46xCiQnxlwHbG1Ql1Ks5eOeWssIJALZ5DY50ruYFga7y5D3z69OY5nG6qAXK61LrboSlXovW1hXLtyUXpNkco8ie9Kd0y9ZgWXr3oogwPwJlog3JCM3gDnhx6dt+vSbEFBDAO/4ennRE/Ps=
Received: from CH3PR10MB6715.namprd10.prod.outlook.com (2603:10b6:610:148::21)
 by CH3PR10MB7212.namprd10.prod.outlook.com (2603:10b6:610:120::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:13:32 +0000
Received: from CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc]) by CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc%6]) with mapi id 15.21.0688.010; Mon, 7 Dec 2026
 05:13:32 +0000
From: "Garg, Aksh" <a-garg7@ti.com>
To: "Kumar, Udit" <u-kumar1@ti.com>, "trini@konsulko.com" <trini@konsulko.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Topic: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Index: AQHdg94X1IkCNp2qy02vQsAeEbrIs7dOH3QAgALsNAA=
Date: Mon, 7 Dec 2026 05:13:31 +0000
Message-ID: <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
In-Reply-To: <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6715:EE_|CH3PR10MB7212:EE_
x-ms-office365-filtering-correlation-id: 8349bd10-e0f9-4129-2e6a-08df5420d63d
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|4143699003;
x-microsoft-antispam-message-info: w7rRi4xJmgfejACcdIz9tWOW4xeO1RXiY72oy99iA4lJ7toy1c2dRF/YdaxKU/1tngFgtioelS8w4ngqcnoPqaKoOSUz+StaMKMbxVqdcyzmYZTYUXhqKNz15IF90dmldSsIeYeSIbTQG0lhROLHQTMnaQGqv0/TZ4Ze717eqoCfnvlF6kgWF/dcBEDmzt/Qls5HRGRztfvD23HPBSHeDbcOUxuvkzcAMF47y/NY4SSCT39Nhg+ye2yXIAFnrCLaUoHDtcGhyF5s5PAK+qnH4AW96ZV7LgAReCGtUnsO1pNMhRBiFsIWoIIgajJCXJaSMQz9MaHyuqm/vRKwTSPTrO9mRqV1sL6oDQp3vqgwwgNDPa+x6ThIbEpI5z+3gQSYQKuuKef5o8hPu7rpt8P2haXT61o9LrFLlUeiLGKDGCK9lxVhmXQZukd2T2sOSBlSxjxhIxXApAX8iO1qJ0E2BIYstW95KHzkxvdZtj1/LRsDNXGUlgf+0xkY4/XA5adNIyWqL4OgCwcND6Kx9G1dQYaBlx/9Q24s9hlvxrqBvsXANPSY9bXJh84jyzgaI4E7HRXrEyO0jX9V57J9dUnbpSo22Qz4DZhvg5clLmdTdve23hROeuaiJv0pwudnCDmsWT65YUpAT+d/4JHqoxiG2iUHbzFGUqgb2PWuNtTtruoy/HBpzRtEqffq64Qtp2gnBwh6fJQIV5S/tQPhNFZvbR90oCrfpu2/Ut50Sadkaqo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6715.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y0l1UDZnQWg0VHlkQmtNUllZTmxJaVA1ZXBCd1dEU0s4b1JpbTNQWjBKU2NJ?=
 =?utf-8?B?R2IrSUZ3d2RsNVVLSWEzRlZhTG5heGNobmJrUlpaaWFWZmhKRUJJZmpOcW5G?=
 =?utf-8?B?aHZsTnZRZmNRcGs0L2JEVTVTcWdVSkJFdGV1WWM5OVBFRWZoNFlsN0tRYzla?=
 =?utf-8?B?aFQrVklNN1hJZzRXM013Q09TZXlLQ01WYlRYaFJ6NnkxZkVSYVg3NFVMNjNF?=
 =?utf-8?B?c2NVWDhZUjNXdnY1TUhGSUtZc3pLalg1cENsbVdzVVVHemtUSEZGMjR1L1My?=
 =?utf-8?B?L05xMURyZjFXV09YeVhIb2l2Wm44M1FlSTNjdXRXeXByTm9NN1JBT0xYb0Z3?=
 =?utf-8?B?cjRsN0NQb0lDeTIzSHZITVhtNXBGQlBpWkc0Z2dBaUYwcVNVcHh0SjFkSXlt?=
 =?utf-8?B?bTZyUytYUDh4ZUJVcGFrWXNBaXJiVGtGb05kZThxcGd0MXg0QVFSUG9hTFVk?=
 =?utf-8?B?Nk1OM2czVm85cVNRUWhmaitRdnBLVTMxTVFvdFpRSjdSUXpBeXRBamZQcS91?=
 =?utf-8?B?QWppQ1FUZG9oN0tYWVZvY2t5RUVvcDdBMWxmQUt2cHoxdk5xdlBiZCtaRElW?=
 =?utf-8?B?RmcvbDZReS9QNkJsK0lMeDBtaVdiYXpQMThqR3RrcmFWRDVNWnhwYmlyQ3Y0?=
 =?utf-8?B?QlZRWVF0V3ZnM0JkZHhpZmx0RkJNTTRLKzhhK2JqcGM0THQ0N0dqcXdhSWlM?=
 =?utf-8?B?VXlMTm50Qll6NFB1bVJCRFVHY3pETmt1NktXajF5QWlDYWt6SzcvSFhvLzhZ?=
 =?utf-8?B?S2RCNU9XOTVmNjVHYTUwZFJtVmd6TGd5YldCQWZreUlaNDRHQnd2dEcyZGNv?=
 =?utf-8?B?cC9na3VnKzlkWkVvdzJFZkNZR1YvYnBtYzUyeHVhOXd1MWlUYUFkdG12MHlu?=
 =?utf-8?B?WlQvdERIWHIxOUNSYUhNSEw1QUtEMkdhSG5Ob1htVFVHb0dIdEFWV2h1YUdX?=
 =?utf-8?B?VHp1bStoL3pGQTJrRjRRTkJHNmx2dTdCaXd6cDFlUXFvSUI3MXVhY1g2MnNu?=
 =?utf-8?B?eTBtYmdNN3c3U0EwSDFwbFJkOXJBdHB4RG1rdnZZcTB1ZklsZklEZTRQa1NF?=
 =?utf-8?B?ZWphQnpIMlZiZDJEdGRjMWxLNDRQRS9FQ1J2cnU3MTRMcGx0Zzg0QUl0VGVY?=
 =?utf-8?B?Y04velpRY2VhQlpWalh5OTFVbEtQeG1nTmROTnlWRlI5NlNhZmYvejRpcUFB?=
 =?utf-8?B?eHRXNWNPclpZblRBTVFqZ284Y3ZLcDB1Q3VaVlo1OXRaQysvZDhwQzZOdGtw?=
 =?utf-8?B?V2N1aFJkdHhTTXo4STROQkRGd3lTcEZKbm81dUg1ZVd1d3pKaUtmZzB1MUNt?=
 =?utf-8?B?OU1WVDZxSnRrUzFnZGsvcFp1N3hNM1dPNFA4ZEFIemlQK2xyN2VpUUdPSWN3?=
 =?utf-8?B?L3kwSk1MSlV5Nk9VWnZoWnBibmlENHAwTGdmUC90ZmVyNmxJS2JOcGFEbGtD?=
 =?utf-8?B?ZlI5L3VMdzUrMVhEaFdGRGRTbEUxSTc0blFXVnNrZWY0d0NFb2Zra1JiSnJi?=
 =?utf-8?B?a3I4OHdRSjlhNmQ1c0dJOVdTbkhOSHc0a0FsZHpMRWZrRlozZTNGWmR3S09m?=
 =?utf-8?B?c0xMSUFKOU5vWDBHN0R5bnlsdDdoOVlWd1RxU0g5WlJkOFl1dmdNSllrZW0v?=
 =?utf-8?B?NGkzN1lreGlFdDJjblZNWERnbndVd25mTklsR3JaL3h1UFZkNUZkL0p2bEt5?=
 =?utf-8?B?c3dLRjY4R0xKdEZ0Um02aTFKZUVlclVzaXJ0MjN0cjI2Z3YzNVdWRTloUUVo?=
 =?utf-8?B?ajVXc1ZuNDJPODBkTVFmc2lUUmptVDlWOXVhZkJSY1piVUpTdEtHeHR5Z095?=
 =?utf-8?B?R2JFdXJQVGQ1ME9rUFlXS3Vva3lxWStVTVhZT242SXNSdXBCUGExVGxPRzF5?=
 =?utf-8?B?OVB5dmdpVDNIamRyRjZDcnpSR3kvUGVwS1JSNURJUUdTdXpXTmd0VjladVFj?=
 =?utf-8?B?d25QaVhQbTErRXBCSjFLUkV1ODMzQ1JOQU0yRE9CTzMyU1I1ZnFrcEwybU9s?=
 =?utf-8?B?S09Ra09kamZKd3VmR3BIMUV5and6ZnJkbWwrUyt3cVdFSE9QTWVlUGpKdnRX?=
 =?utf-8?B?WEhYNk8ybzVEaTVQc3F6NG13VHhuWmo5cUovUGNDaHo4WStXdXErd3BVSkMz?=
 =?utf-8?B?VmNmdjFQQWZOdlJTZ05FblcyVFF4RjJrdVJQNWswQy9hSHVObVNZOG5JRUZH?=
 =?utf-8?B?U2VrU3hTUTRKcm4rcTk0VTJoVk14ZnI1RTV5WlRpMlk1UFlNT1o5RTdFRVhV?=
 =?utf-8?B?VDBTZU95TUd2a3M5a1c2SktiQ1JNV0hMMGIxZU05bkN6dU9KSW5hZEhGUDBr?=
 =?utf-8?Q?ZOivsawLkBJxszilwe?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9786BE2A8D86074D9885EB156C88B21A@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: H6FbcBrd8LGUuM1KOhQSPLScRTmLn9Pd89RyPc57MKALrvYMAM04spWqgDa29euJA/J96lsWjP2WXZObX3JLANBZFWhtvu9opaXunUhi4HGyi2f7epZr9+OYU7Jrfrbl4EjngWdpwaIb90T9rfJc6Zwkm1ZmikBx4nTBJytf5KS8hZtFMMgRy+oIgqz9EnEI2I1VgERTK/z4HZLKknaqKdM1blFKV9KNhBQXsIyuDApAgH1oScGtMEJ/pi7AmawrbTD1iYgxpDJvzbK0OLdJomlHIK2niNVADhwyLtSQnuglXATj5JnKPum+lH+s04F7HQ0QgxApZa8IG3tnfcQnrA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6715.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8349bd10-e0f9-4129-2e6a-08df5420d63d
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:13:31.9779 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rOtq+cNaaoTOmzpeDsCkDASepEXXVdFG9XQyUVEA8rFliZ3EpMlwrdaCIxwjfjaA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7212
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b164080 cx=c_pps
 a=yPbt1s1ZvotafXW9/QH5sA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8
 a=ABGgfyxC9YBAO5xN4SAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXzhUPngAxkEgb
 TzwoLs+aBP5EfOXkCajnLrEMkCtFosyxVkIrl+kBcF+U6bqOc08VVnU7ZYqFUik4ZXzMS5x/DaU
 HwUFZa1Nfk4b2TkWZO3iQcTmjgBivgo=
X-Proofpoint-ORIG-GUID: TXCPp9ctuqXbXO1_RsNkDYVHqkshANnV
X-Proofpoint-GUID: TXCPp9ctuqXbXO1_RsNkDYVHqkshANnV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXzPgBuzZkqBqY
 r/xK4iQ5xVEQBjLYRLpcX01UZoOogD0hYhb18diBVnegnuhzdlfSjXKmhfrORPXcju6BuXbrn8J
 +OOG9c1fozON/w3PNJ6HoeYQDBmqlaNdITQo2nClu6Z3q5GCI3gJqokof0CxI5MJykWB/Y+qhTG
 MT1iVO0v1M7zOrVPGu1cj37T7wguwAlXJQ96aM+VqmAdrZeMC/ibLqAk8TpQYxR6TOOqRH2mjFG
 uWxkJKgEzEAJGC0A17ArzF54qE/xaSDe0JCjO7DjnW80bkblo2MEoMrHs09Gg7/a8rYlJ6gAiYR
 h9HPP2EYtLtkEZK3KTDbTb7m5ZrxfeSe9kBa5/jfEw2JEWyYKBTQh/1MkQ2UR2iRi/gTC7EelW1
 xFNES5/qMqU6B73NnM3CGWd54g6us2NhG0zYp3fZwQZ5wstsdN6VLiumy8WHkggAPlo6TUChknv
 Cm7Y53K7PNrSzErMeIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070011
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMDUvMTIvMjYgMTQ6MDUsIEt1bWFyLCBVZGl0IHdyb3RlOg0KPiANCj4gDQo+IE9uIDEyLzQv
MjAyNiA0OjI1IFBNLCBBa3NoIEdhcmcgd3JvdGU6DQo+PiBUSSdzIEo3MjFFIEVWTSByZXF1aXJl
cyBVLUJvb3QgdG8gY29uZmlndXJlIHRoZSBDYWRlbmNlIFNpZXJyYSBQSFkNCj4+IHVuY29uZGl0
aW9uYWxseSBhZnRlciBiaW5kaW5nLiBUaGlzIHByZXZlbnRzIGFueSBycHJvYyBmaXJtd2FyZSB0
bw0KPj4gY29uZmlndXJlIHRoZSBQSFksIHByZXZlbnRpbmcgbXVsdGktY29yZSByYWNlIGNvbmRp
dGlvbnMuDQo+Pg0KPj4gRW5hYmxlIHRoZSBQSFlfQ0FERU5DRV9TSUVSUkFfQVVUT19QUk9CRSBj
b25maWcgZm9yIHRoaXMgcHVycG9zZS4NCj4+DQo+PiBTaWduZWQtb2ZmLWJ5OiBBa3NoIEdhcmcg
PGEtZ2FyZzdAdGkuY29tPg0KPj4gLS0tDQo+PiAgIGNvbmZpZ3MvajcyMWVfZXZtX2E3Ml9kZWZj
b25maWcgfCAxICsNCj4+ICAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspDQo+Pg0KPj4g
ZGlmZiAtLWdpdCBhL2NvbmZpZ3MvajcyMWVfZXZtX2E3Ml9kZWZjb25maWcgYi9jb25maWdzL2o3
MjFlX2V2bV9hNzJfZGVmY29uZmlnDQo+PiBpbmRleCBlZDk0ZmZmMDg4NTMuLmUxYzIxODA2MjY2
NiAxMDA2NDQNCj4+IC0tLSBhL2NvbmZpZ3MvajcyMWVfZXZtX2E3Ml9kZWZjb25maWcNCj4+ICsr
KyBiL2NvbmZpZ3MvajcyMWVfZXZtX2E3Ml9kZWZjb25maWcNCj4+IEBAIC0xNTUsNiArMTU1LDcg
QEAgQ09ORklHX1RJX0FNNjVfQ1BTV19OVVNTPXkNCj4+ICAgQ09ORklHX1BIWT15DQo+PiAgIENP
TkZJR19TUExfUEhZPXkNCj4+ICAgQ09ORklHX1BIWV9DQURFTkNFX1NJRVJSQT15DQo+PiArQ09O
RklHX1BIWV9DQURFTkNFX1NJRVJSQV9BVVRPX1BST0JFPXkNCj4gDQo+IERvIHlvdSB0aGluayBh
ZGRpbmcgdGhpcyBjb25maWcgaW4gUjUgc3RhZ2Ugd2lsbCBiZSBiZXR0ZXIgcGxhY2UgdG8NCj4g
Y29uZmlndXJlIHRoaXMgcGh5Lg0KPiBpbiBjYXNlIG9mIGZhbGNvbiBib290LCB0aGlzIHN0YWdl
IG1pZ2h0IGJlIHNraXBwZWQNCg0KRHVyaW5nIGZhbGNvbiBib290LCB0aGUgcnByb2MgZmlybXdh
cmVzIGFyZSBub3QgbG9hZGVkIGJ5IFUtQm9vdCwgYnV0IGl0DQp3b3VsZCBiZSB0aGUgcnByb2Mg
ZnJhbWV3b3JrIG9mIExpbnV4IHdoaWNoIHdvdWxkIGxvYWQgdGhlc2UgZmlybXdhcmVzDQpsYXRl
ci4gSW4gdGhpcyBjYXNlLCB3ZSB3b24ndCBmYWNlIHRoZSBpc3N1ZSBvZiBtdWx0aXBsZSBjb3Jl
cyB0cnlpbmcgdG8NCmNvbmZpZ3VyZSB0aGUgUEhZLg0KDQpPdGhlciB0aGFuIHRoaXMsIGlmIHdl
IGNvbmZpZ3VyZSBQSFkgZnJvbSB0aGUgUjUgc3RhZ2UsIHdlIGNyZWF0ZSB0aGUNCnNhbWUgbXVs
dGktY29yZSBjb25mbGljdCBwcm9ibGVtOiB3aGVuIExpbnV4IGJvb3RzIGxhdGVyIGFuZCB0aGUg
UEhZDQpzdWJzeXN0ZW0gKHJ1bm5pbmcgb24gQTcyKSBhdHRlbXB0cyB0byBjb25maWd1cmUgdGhl
IHNhbWUgUEhZIGluc3RhbmNlLA0KaXQgZ2V0cyByZWplY3RlZCBhcyBtdWx0aXBsZSBjb3JlcyBj
YW5ub3QgY29uZmlndXJlIHRoZSBzYW1lIGluc3RhbmNlLg0KSGVuY2UsIHRoZSBBNzIgY29yZSAo
d2hlcmUgTGludXggcnVucykgc2hvdWxkIGJlIHRoZSBvbmUgY29uZmlndXJpbmcgdGhlDQpQSFku
DQoNCj4gDQo+PiAgIENPTkZJR19QSFlfSjcyMUVfV0laPXkNCj4+ICAgQ09ORklHX1BJTkNUUkw9
eQ0KPj4gICAjIENPTkZJR19QSU5DVFJMX0dFTkVSSUMgaXMgbm90IHNldA0KPiANCg0K
