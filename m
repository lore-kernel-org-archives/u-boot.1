Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D2F606A326
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 10:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zxjprx86;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=G13mLCiu;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=CqBWZISQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 019A44069C;
	Mon,  7 Dec 2026 10:12:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D5wu3kLvVOvT; Mon,  7 Dec 2026 10:12:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D664A4068E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796638341;
	b=o6FXhc/k91FB0wBAyPWs3JK5bLzQywwKCJYWFYvokf5WuLMCkWIqDmGTyJmu3cAyh3a1
	 6UXY1cRYIAuN7Ue9SgIfRo3mueXBGzrdK/Hld7NgzBRAkCk57Fxf5gjQbLlTY1A5GzpAn
	 XRKylXsGnlNdbHK3k9q/5jt9GbzBKYTXb5PezEa5mp3BInJp0Exm9l5XUyt2Qe7CJ1LEi
	 9Cjt6cRpfuRa6rhP0XZBXGhcgc+RGRKdN4ueKlOvjR8Ipjs2FtoT2wzFtxjSucYFGYaG8
	 N9DTbWHtbTM7K6cQvzTJ4d3qdoJP1ulyIfqo/kNw4a58GiLuT/rzRVgmFHTn08+Gwtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796638341;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vz8cOmRoQrsveCWa/iTN5V/8T2NfCd5jkR+gZBBooX8=;
	b=MooId9w7uNTj7CxoIbnF96xpynBsKSlj9G/nNcuKh/hemus/0xjaHn1RlZAuW3F6tt4X
	 v/XNth4vlXJxVXE/Pvf3VFlo6sKnUFVVW9kJLBGYpLzF+CwICiN3GIlm9UVXQt/zdY1r4
	 hlrUsi4O5saI4LdMzYabw5SNALYIh8CEUs4cuoI1Pytuo3WWq6AzexyJpNVTEa6DUWyes
	 +4igguK8EkEXxlsugNw4D+2iMJEDEZ8Rbtafk7ulG4JhKhobjBh4XvgUMEnKwiBRWvAdI
	 88cNhq1le0F45jd7oQDk0eViLOEEQd0WOdHIkyXtBEleA+0wpDkHQ+688iLykcgLcIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796638341;
	bh=vz8cOmRoQrsveCWa/iTN5V/8T2NfCd5jkR+gZBBooX8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zxjprx86r3fbjBrPOrZiXHUqQnZKMGDmEoUkqNqrn7OuKy9vWD5Unqks6YcEOUUkn
	 xEITeAIUBn6vBA0vXv27SUduPmja/F+I1rHhnNnG0lKR2eZ4SEQpsDUxFvPCF2ws5l
	 hy9gpnCWWuENMlM0VLvW4ebCMhanb8IgRVm4bE3wgBbIZHqIkd8TWC5ibPt/9FmMAh
	 WYqMfpoKGSCZTbXPWdJawGfPOIlcsISFrJnmWWiwYYidlKnGwIW2rZ6shN3xVGmQUH
	 rky+8PWVArWSGAHFoEk1RM/cTRNC7U2HG3fWDXUV3d3TCZezr8id2AwwYou8iyDWO7
	 8tzv0HrWFfFrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D664A4068E;
	Mon,  7 Dec 2026 10:12:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BA1D372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:12:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0D5AA80F58
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:12:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O_9E9t-2TntN for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:12:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7841380F39
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=G13mLCiu; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=CqBWZISQ
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7841380F39
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:12:17 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B76jOYS3492342;
 Mon, 7 Dec 2026 04:12:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-id:content-transfer-encoding:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=vz8cOmRoQrsveCWa/iTN5V/8T2NfCd5jkR+gZBBoo
 X8=; b=G13mLCiuAg6i3mj2lFSI7m6pxg+gfBrWYZpEo16SYJFQJkEnVjAsllAaY
 19UcSrNLc02Vox9U3sXh9na0AJu3VA+dPUORq3bRbAX6+TbLYaJolhagBMeQcBWy
 HHq8R/uhbvpKbZM0zvYanZ8l3RykUyrX5AmUpdwoTKu38giB0goHNYG9J0FIQhVY
 fOgtIzet0NKifl+rDOPC6EMU+aiVa62PA+rQzqPEUEPKBZ1fGjRz1JpgHT4XAXvb
 mN84flen5pkElytKGAAGM7c6kRcY7IPBvMBVdzXl8tNGvFLoNbOFxX+9R2EofDaP
 xkr6eEHEALIrFqrvIeH0BVgqHMDog==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011071.outbound.protection.outlook.com [52.101.52.71])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jdqcbh3h3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 04:12:16 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vz8cOmRoQrsveCWa/iTN5V/8T2NfCd5jkR+gZBBooX8=;
 b=CqBWZISQa1K9eaaJMM5JQ2VxCDk9/Ctz6NziZBtT455BD701b1aeVMbDRgMEGBS4CYZeQ2FskljNdhJza6ZJ7xBIuZG1NWo5vnTV/jeCPKGibb6MJXd1DCCg6blFdqhGd3ki42HG0K7dJre8+r85STTtpxpL9NVGSpG3HCNrYV4=
Received: from CH3PR10MB6715.namprd10.prod.outlook.com (2603:10b6:610:148::21)
 by IA1PR10MB6148.namprd10.prod.outlook.com (2603:10b6:208:3a8::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:12:13 +0000
Received: from CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc]) by CH3PR10MB6715.namprd10.prod.outlook.com
 ([fe80::870a:d279:e9:91cc%6]) with mapi id 15.21.0688.010; Mon, 7 Dec 2026
 10:12:13 +0000
From: "Garg, Aksh" <a-garg7@ti.com>
To: "Kumar, Udit" <u-kumar1@ti.com>, "trini@konsulko.com" <trini@konsulko.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Topic: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
Thread-Index: AQHdg94X1IkCNp2qy02vQsAeEbrIs7dOH3QAgALsNACAAChZAIAAHVYAgAADwwCAAAoBAA==
Date: Mon, 7 Dec 2026 10:12:12 +0000
Message-ID: <7e9a1732-789e-491d-9349-d013f0196afd@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
 <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
 <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
 <dc7cd234-e8db-4d72-9645-67bc70fa1a2d@ti.com>
 <868e2f2e-4cb9-487b-991b-97e915c7d57d@ti.com>
In-Reply-To: <868e2f2e-4cb9-487b-991b-97e915c7d57d@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR10MB6715:EE_|IA1PR10MB6148:EE_
x-ms-office365-filtering-correlation-id: ae134c10-ebf7-4cef-636e-08df544a9000
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: BVQkzyg4vK0PciVP4P++27ngKhLEGm/ve9l6xQQlfJhvIr6tRLOLz5aStgl56oPTICyIzZFrO4uz1efhZ3x0rH8WM7eas+U/EK3hSFcPFH5sgqhh3ZjsTNtKWX/4x5/+IKgs6E2Q3sNDkr0b35Ihfj5Ic4ayvkg9uANcMBnj4TBSYLGjkwXuIPxJEDMkUaDU/UtubU7JYtURg0bXbHlg1WwjUF2KpY06UQav28n2C28idvfeUT+MN0l1f1mJ/QVRbVipM+3+R5266SzeO1NoC+FHfOLOS+I3neOkoFkg64UeSCtkFyNem0V0bRQqItZndU8S+3Z8E5W31kYzPrxX/oemnzK3qSdhlIoioHHY6lTe4CMfhdv4KN56wnrwqbruV7YHzqIf3b5vFwfW/XNxyebP094AwGNd6LOqhyRbjIsKl3WXu+i2nZKV1cgduMQA4YMpHMgrPug3aTxVLjlrAyey3zz4AnnXGrfYgq9tUeAAFp+dwG6Qd+OqyNKsHm1cQ98v02DhB1dVqeTRQ4kJ3glFgzZr5NkKhCKKmfYQM4nYmzTSJIRd3tWun+u9YQR2sPyKPtkxR/5pkCBn9oc27arvzH5LoB2TeSMwwjyh+Srp11jvaLjTTHXl1Z3VyzduExLkKaPoFIDYIALXZK+n1PYKus5OciJIMHruOQlp8Jw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR10MB6715.namprd10.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MEo3eUxzRzQ3MXQySDRwUWM0YlZUY0E2aWNXNVJvbmE1UFNJN0dpcVltb3NS?=
 =?utf-8?B?bDJJWEczVzN2aXpETGd2L254SnRzVjcvRjUyZndNK21XZFowdkFteDFNcDM2?=
 =?utf-8?B?cjlTRHZubDFoVXZEQWtTOVU0MlFPWEtXMDNVVHBraGNpU043TUttbytjdkVF?=
 =?utf-8?B?YlFybGU0aTlvbVVhOGdPWFRRNEVwd3RQZ1pmVk80czREQ1BMRitwSVhRUnBW?=
 =?utf-8?B?NUlDVjFqcnV6OWE4U3Z3WUdnQmxlVlpvNzhvZnpDYS9HU0h3OGM0V1pIVSt2?=
 =?utf-8?B?NVZoTnlFbSt5RngrNmpsN21rdDNrWHNoQ1U4TzFKdHJseUZCd3VVWjJUaEhC?=
 =?utf-8?B?SFJtOHJ3R0lLaGMxcVYrTGlaQ3ptTDA1NFVtYUcrVU1pak55eklJUGdjVytr?=
 =?utf-8?B?aHk0Uk5HcjVFUDhHM04zL0swNWMwa2JlVDJLSG1pSEJLWGFFMmVzaDk0S0Jq?=
 =?utf-8?B?UGkyR1lPbnZ6eXdzOXBLTFNuYURaY3JJbzNQdnZ3QlF0em82SzlYRnBRN25J?=
 =?utf-8?B?R0ZiZ0V4STNqNm5vVWpBZHlWVGNoaWErYnBWaWU5NVhDRjBQR2Jla3FnWmNL?=
 =?utf-8?B?ZloyRnBNWSsvL21TSUQva1pqVzFhdzR6Zlp1cWdHTzNmQ04vcU1VZngyUkJZ?=
 =?utf-8?B?eDhQUlQ5NjN1Y0hxMmdXSkdMNjBWeS9uRS9DWVUzR1IyQ1p2bklqOXZ4OTdE?=
 =?utf-8?B?WXcrelo1YVptUXlWTytzdkt2MmwwSEQ0QW5JSTczalNVQmxoZGpYNUlnTzUw?=
 =?utf-8?B?T3hvVEYvWjU1dERkRnFoVXBnR3hpTjF3azd5TVJlV3VKc2h6MlpKNXdZVjNQ?=
 =?utf-8?B?MFlHcnlta2crNEIzZDc2d1FPSUVEY29xM3lMdTk4TDFMU2tpMjNtaFpwRnRq?=
 =?utf-8?B?Q2svcTZ4MHNEZDZtdWV4UU5TMVNtZEw0dUc1Um92NkVnQm5HMEVFYUNqNWs2?=
 =?utf-8?B?R2pCYzBqQnJYN2I4a1lsTmhCbk1QcFhqWDBOTUdmWEJYcmRScnpTU0ZNL254?=
 =?utf-8?B?QVFtTGVwNGhsa1A2WjB2SFp1SW03VlZDdmxPOVlUSENPallBa1QrZ1lkNGN4?=
 =?utf-8?B?ZGVOTU9qcHVVcnVHWW5CenI4UG9CR2p4cEN1SVc1M0ZtWmhndTlsU2hZZWh5?=
 =?utf-8?B?bTd3S1BZb1hhRUUyUFpGWVdxdVlKcVNLWFZVZmNkdFZ1bmdGdDhHZ3lmSEJr?=
 =?utf-8?B?VnFvNE8wYnIwNGpVRGJaRDI3Yy9jOUl1OXllZHFYTXZQT0grVlZxc2lWSEFU?=
 =?utf-8?B?YjU3MisrVTRsc2U4RXJsMFM5aDUwbFQ1Y1FCTk1NRVFjTkxxQ0VKRHVqUHZZ?=
 =?utf-8?B?WXdKMnhHTjk4dFRIY1dzWkpQZUNJamRHUzBNS1VjejBKeWVxSWNtUzNCcGg0?=
 =?utf-8?B?UlBwTFpaQTFkWFpEN3krRVZZWHZmZW5URVc1K3NrRW9PdUFyTTF3aytLSUN3?=
 =?utf-8?B?bC9IUDZEY3MrSVQ2NDBYcVlQajFjNUZxeHhlTzNBaDZSNE9jTVM0L0ZraGl1?=
 =?utf-8?B?ZmQ5TUlqcVBQVmNyKyt6cVpBWWY5OUMzMHo4TElqRzE4YmhNWjExVkRjZzRX?=
 =?utf-8?B?aTJpMHVPbVlWUEpHU2lSRVp6aG50ZFd2MDRDNElkaWI1VEMzTGpjME00Tk1q?=
 =?utf-8?B?T3JlNnVCWUk1aDB5TlZpSWtzMDdHcWNFYWFKdjJqa3puNXJ0QTRMenJsSlVs?=
 =?utf-8?B?SzM5SGhITlJmU3VYZyszOTdtZXNsN3pCQkNJNlA4RTVxeW84UkdGTkMyak42?=
 =?utf-8?B?Mnh4MGVJNGZRak41bHFtMUFoU3ZLLzZzbUYrV21DcTIwaDliVldGTk9ZaWE0?=
 =?utf-8?B?WEhsZyt6TjN3WVRDUzlwQTNSQTk0ekJXTGtlTGlzYXJKb3NLTXN6aWU3cUhU?=
 =?utf-8?B?Y3hoeE56d2FzbmM4UmgzZVJGSHArc1hzVFFuZlBJUlo0UDZSUEhWWjVKWnlN?=
 =?utf-8?B?dFB5Ris2VWhhNXZ0R0ZBUHVrT0xNNXRlbEZ2a2taUlNBeGdBcmFqemZSNXNP?=
 =?utf-8?B?eDd2b3hUbUVSN0toM0JPMmI5OEdNRGZwb28vclBPS3NrZGoza1Jaa1VTblJm?=
 =?utf-8?B?OXVZbDU3VG4yajdMTWtFd3lTM1lYYVhFQTFlMDhTM1dPK1RjSlVaWjhTeWhF?=
 =?utf-8?B?MmROQkxIcGtCQ0RJbkdrOFVuL3d0NTNRcVN6NmsyM2xQaXhFYWJUazk1MHR1?=
 =?utf-8?B?KzNhMVJLZnc2dW9HUm5VVEwxeDN3NWFsdDlSMnBXNzZPb0JaaklDcHB1OWwr?=
 =?utf-8?B?NnNHMFVoZTdIeUlTYmNEbjd5aG5ua2pMQUUranlyUW9pMnFVUElnNDRxbkw5?=
 =?utf-8?Q?aiJxdJiN+BfD0Kkc4u?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BCBE88543AF76F42B509D2FC36D9CC6B@namprd10.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NhFLxoUoRHAgNyFovOARmxUxxGOzo1CDgoPW7ZdsdMupvvAykWfWp2UsptDLAkm37VAqvvF4BdUerabGS6S13JKuV8CQehADwGJGoHcfmJVVoqMT8rbzVZMA4+eHpaU/RoU5fDu4yIgsfGWBXslhTetAQrwxgmLeSryN71tGCF+PAD9rjyC+wLvGHWD8UaZsekkcNwPvO/wmKLRnMOTUo8l2eUDKf6+0h1XW4Qh0TNhxEehiVn6hA5PkPifxVWc2TBYbNGIKo2v3M6pDPtyxLl1lkGV3pNRap1RHcr2OtjSS/9hP94R9emyivjCwdvG+vhdMqJqYlNrPw5YdnY5XKg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR10MB6715.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae134c10-ebf7-4cef-636e-08df544a9000
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:12:12.9398 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XPU/NtKgUV2M/cryWNfBh2D+wULsXRyckJzTzblJdgshZwOHp1LBNAVfgHkN2bv7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR10MB6148
X-Authority-Analysis: v=2.4 cv=bbL+w+PB c=1 sm=1 tr=0 ts=6b168680 cx=c_pps
 a=FQqMf2dcfR2Kwex5s5bwow==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=P-IC7800AAAA:8
 a=sozttTNsAAAA:8 a=oO7o5TummTqYCgpNWxYA:9 a=QEXdDO2ut3YA:10
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: fc07_GXBimdJ4SNT5zl43iikszCU6ste
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX9tpzg9ucQNr1
 u/xPBgoNOiuuQjwnMLHxcliVE3xAUHREfGU3Md6XCJSMqM6naY7rlq6EN4bxCpmOJywSlOkKM19
 wJzGBU4AO5L0w0+KfHfLG+Je74Trepc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX1DevWUayh22s
 s2dnqUH7LCM9EyeQXlkwkgkpRm2XhHablVS6OHNGP03XD4pwWL/P8QAaGlqjD2Xjc9q6CCi9zNn
 qP+kEVAdHOCjHW1P2PpGEqT6XPANKSd7UncLbSha5pY7FHMvPyAsMdR6m8WwAik6JDHAfmwxkQl
 Cz9yrxR7eiZsNuk/5ujzJ3qPyrbUYGsM9TCxpxOUEry3GLqvFbF1t0wA6rCV4fMVn8YWFWUl5Wb
 Fab7rY025bb+BAjJQpUKy+3kj4jvsI0bd17WBj8sxi7N0eMn/QIYRLRq2FOYqcA+wuWHr7tOwGc
 114UjNvXoLyUencFxRSd1DwjBmKWgCADPAJggh6swjgT7jaiZZcnerGgLyse4Mq64ImxaJxpf3L
 LMx+Qulbx3Ye2LlHgdZ0XRTbWM8nNamPXvofnU6OTTbiq3RtASvR/tDks9Z1jejbVrvGPXve823
 SIEoOLJLjZnH/iW7aXA==
X-Proofpoint-GUID: fc07_GXBimdJ4SNT5zl43iikszCU6ste
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030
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

T24gMDcvMTIvMjYgMTU6MDYsIEt1bWFyLCBVZGl0IHdyb3RlOg0KPiANCj4gDQo+IE9uIDEyLzcv
MjAyNiAyOjUyIFBNLCBHYXJnLCBBa3NoIHdyb3RlOg0KPj4gT24gMDcvMTIvMjYgMTM6MDcsIEt1
bWFyLCBVZGl0IHdyb3RlOg0KPj4+DQo+Pj4NCj4+PiBPbiAxMi83LzIwMjYgMTA6NDMgQU0sIEdh
cmcsIEFrc2ggd3JvdGU6DQo+Pj4+IE9uIDA1LzEyLzI2IDE0OjA1LCBLdW1hciwgVWRpdCB3cm90
ZToNCj4+Pj4+DQo+Pj4+Pg0KPj4+Pj4gT24gMTIvNC8yMDI2IDQ6MjUgUE0sIEFrc2ggR2FyZyB3
cm90ZToNCj4+Pj4+PiBUSSdzIEo3MjFFIEVWTSByZXF1aXJlcyBVLUJvb3QgdG8gY29uZmlndXJl
IHRoZSBDYWRlbmNlIFNpZXJyYSBQSFkNCj4+Pj4+PiB1bmNvbmRpdGlvbmFsbHkgYWZ0ZXIgYmlu
ZGluZy4gVGhpcyBwcmV2ZW50cyBhbnkgcnByb2MgZmlybXdhcmUgdG8NCj4+Pj4+PiBjb25maWd1
cmUgdGhlIFBIWSwgcHJldmVudGluZyBtdWx0aS1jb3JlIHJhY2UgY29uZGl0aW9ucy4NCj4+Pj4+
Pg0KPj4+Pj4+IEVuYWJsZSB0aGUgUEhZX0NBREVOQ0VfU0lFUlJBX0FVVE9fUFJPQkUgY29uZmln
IGZvciB0aGlzIHB1cnBvc2UuDQo+Pj4+Pj4NCj4+Pj4+PiBTaWduZWQtb2ZmLWJ5OiBBa3NoIEdh
cmcgPGEtZ2FyZzdAdGkuY29tPg0KPj4+Pj4+IC0tLQ0KPj4+Pj4+ICAgICBjb25maWdzL2o3MjFl
X2V2bV9hNzJfZGVmY29uZmlnIHwgMSArDQo+Pj4+Pj4gICAgIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKQ0KPj4+Pj4+DQo+Pj4+Pj4gZGlmZiAtLWdpdCBhL2NvbmZpZ3MvajcyMWVfZXZt
X2E3Ml9kZWZjb25maWcgYi9jb25maWdzL2o3MjFlX2V2bV9hNzJfZGVmY29uZmlnDQo+Pj4+Pj4g
aW5kZXggZWQ5NGZmZjA4ODUzLi5lMWMyMTgwNjI2NjYgMTAwNjQ0DQo+Pj4+Pj4gLS0tIGEvY29u
Zmlncy9qNzIxZV9ldm1fYTcyX2RlZmNvbmZpZw0KPj4+Pj4+ICsrKyBiL2NvbmZpZ3MvajcyMWVf
ZXZtX2E3Ml9kZWZjb25maWcNCj4+Pj4+PiBAQCAtMTU1LDYgKzE1NSw3IEBAIENPTkZJR19USV9B
TTY1X0NQU1dfTlVTUz15DQo+Pj4+Pj4gICAgIENPTkZJR19QSFk9eQ0KPj4+Pj4+ICAgICBDT05G
SUdfU1BMX1BIWT15DQo+Pj4+Pj4gICAgIENPTkZJR19QSFlfQ0FERU5DRV9TSUVSUkE9eQ0KPj4+
Pj4+ICtDT05GSUdfUEhZX0NBREVOQ0VfU0lFUlJBX0FVVE9fUFJPQkU9eQ0KPj4+Pj4NCj4+Pj4+
IERvIHlvdSB0aGluayBhZGRpbmcgdGhpcyBjb25maWcgaW4gUjUgc3RhZ2Ugd2lsbCBiZSBiZXR0
ZXIgcGxhY2UgdG8NCj4+Pj4+IGNvbmZpZ3VyZSB0aGlzIHBoeS4NCj4+Pj4+IGluIGNhc2Ugb2Yg
ZmFsY29uIGJvb3QsIHRoaXMgc3RhZ2UgbWlnaHQgYmUgc2tpcHBlZA0KPj4+Pg0KPj4+PiBEdXJp
bmcgZmFsY29uIGJvb3QsIHRoZSBycHJvYyBmaXJtd2FyZXMgYXJlIG5vdCBsb2FkZWQgYnkgVS1C
b290LCBidXQgaXQNCj4+Pj4gd291bGQgYmUgdGhlIHJwcm9jIGZyYW1ld29yayBvZiBMaW51eCB3
aGljaCB3b3VsZCBsb2FkIHRoZXNlIGZpcm13YXJlcw0KPj4+PiBsYXRlci4gSW4gdGhpcyBjYXNl
LCB3ZSB3b24ndCBmYWNlIHRoZSBpc3N1ZSBvZiBtdWx0aXBsZSBjb3JlcyB0cnlpbmcgdG8NCj4+
Pj4gY29uZmlndXJlIHRoZSBQSFkuDQo+Pj4+DQo+Pj4NCj4+Pg0KPj4+IEluIG5vcm1hbCBib290
DQo+Pj4gU3RlcCAxKSBMb2FkIHJwcm9jIGZ3IChycHJvYyBmdyBjb25maWd1cmVzIHBoeSkNCj4+
PiBzdGVwIDIpIExpbnV4IGNvbWVzIHVwLCBzaW5jZSBwaHkgaXMgYWxyZWFkeSBjb25maWd1cmVk
LCBMaW51eCBza2lwIHBoeQ0KPj4+IGNvbmZpZ3VyYXRpb25zIFswXVsxXQ0KPj4+DQo+Pj4gV2l0
aCB0aGlzIHBhdGNoLCB5b3UgYXJlIGRvaW5nIHN0ZXAgMCksIHdoZXJlIEEgY29yZSBjb25maWd1
cmUgdGhlIHBoeQ0KPj4+IGFuZCBsYXRlciBycHJvYyBhbmQgTGludXggc2tpcCBwaHkgY29uZmln
dXJhdGlvbg0KPj4NCj4+IEZvciBMaW51eCB0byByZWFkIHRoZSByZWdtYXAgdG8gY2hlY2sgZm9y
IGFscmVhZHlfY29uZmlndXJlZCwgaXQgaGFzIHRvDQo+PiBzZW5kIHBvd2VyX29uIHJlcXVlc3Qg
Zm9yIHRoYXQgUEhZIGluc3RhbmNlIHRvIERNLiBJZiBycHJvYyBmaXJtd2FyZQ0KPj4gKHJ1bm5p
bmcgb24gUjUgY29yZSkgY29uZmlndXJlZCB0aGUgUEhZIGluc3RhbmNlLCB0aGlzIHJlcXVlc3Qg
ZnJvbQ0KPj4gTGludXggKHJ1bm5pbmcgb24gQTcyIGNvcmUpIHdvdWxkIGJlIHJlamVjdGVkIGJ5
IERNIHJlc3VsdGluZyBpbiB0aGUNCj4+IHByb2JlIHRvIGJlIGRlZmVycmVkLiBIZW5jZSwgc3Rl
cCAwIGJlY29tZXMgYSBuZWNlc3Nhcnkgc3RlcCBoZXJlLg0KPj4NCj4gDQo+IFRoaXMgaXMgd2hh
dCBpIHNhaWQsIHN0ZXAgMCBpcyBmaXhpbmcgaXNzdWUgd2l0aCBBIGNvcmUgdS1ib290IGNvbWVz
IGluDQo+IGZsb3cuDQo+IA0KPj4+DQo+Pj4gUHJvYmxlbSBpcyBzYW1lIGV2ZW4gd2l0aCBmYWxj
b24gYm9vdC4NCj4+PiBIb3cgd2lsbCB5b3UgZW5zdXJlLCBMaW51eCBwaHkgc3lzdGVtIGNvbWVz
IGZpcnN0IGJlZm9yZSBycHJvYyBsb2FkaW5nDQo+Pg0KPj4gQXMgSSBtZW50aW9uZWQgYmVmb3Jl
LCB3ZSBjYW5ub3QgY29uZmlndXJlIHRoZSBQSFkgYXQgdGhlIFI1IHN0YWdlLCBhcw0KPj4gd2Ug
d291bGQgZW5kLXVwIGluIHRoZSBzYW1lIGlzc3VlIGFzIG1lbnRpb25lZCBhYm92ZS4NCj4+DQo+
IA0KPiBIb3cgeW91IHdpbGwgZW5kIHVwIHNhbWUgc2l0dWF0aW9uID8NCj4gDQo+IFI1IHN0YWdl
IGNvbmZpZ3VyZSB0aGUgcGh5LCBub3cgb24gc29tZSBvciB0aGlzIGNvcmUsIHlvdSBsb2FkIG90
aGVyDQo+IGZpcm13YXJlIGFuZCBmaXJtd2FyZSBza2lwIHBoeSBjb25maWd1cmF0aW9uIGlmIGFs
cmVhZHkgY29uZmlndXJlZC4NCj4gDQoNCldoZW4gUjUgY29yZSBjb25maWd1cmVzIHRoZSBQSFkg
YXQgdGhlIFI1IHN0YWdlLCBpdCBiZWNvbWVzIHRoZSBvd25lciBvZiANCnRoYXQgUEhZIHN1YnN5
c3RlbS4gRm9yIFNlckRlcywgd2UgaGF2ZSBwb3dlci1kb21haW4gYXMgDQoiVElfU0NJX1BEX0VY
Q0xVU0lWRSIgaW4gZGV2aWNlIHRyZWUuDQoNCkxhdGVyLCB3aGVuIExpbnV4IGJvb3RzIGFuZCBw
cm9iZXMgdGhlIFBIWSBkcml2ZXIsIGl0IHJlYWRzIGEgcmVnaXN0ZXIgDQp0byBkZXRlcm1pbmUg
d2hldGhlciB0aGUgUEhZIGlzIGFscmVhZHkgY29uZmlndXJlZCAoYW5kIHNraXBzIHRoZSANCmNv
bmZpZ3VyYXRpb24gaWYgaXQgaXMgYWxyZWFkeSBjb25maWd1cmVkKS4gSG93ZXZlciwgdG8gcmVh
ZCB0aGUgDQpyZWdpc3RlciwgdGhlIExpbnV4IGZpcnN0IHNlbmRzIHRoZSBwb3dlcl9vbiByZXF1
ZXN0IHRvIHRoZSBETS4gQmVjYXVzZSANCnRoZSBwb3dlciBkb21haW4gaXMgZXhjbHVzaXZlIGFu
ZCBSNSBjb3JlIGJlY2FtZSB0aGUgb3duZXIgb2YgdGhlIFBIWSANCmluc3RhbmNlLCB0aGlzIHJl
cXVlc3QgYnkgQTcyIGNvcmUgaXMgcmVqZWN0ZWQgYnkgdGhlIERNLCBhbmQgaGVuY2Ugd2UgDQp3
b3VsZCBzZWUgdGhlIHByb2JlIHRvIGJlIGRlZmVycmVkIGZvciB0aGUgZHJpdmVycyB3aGljaCB1
c2VzIHRoZSBQSFkgDQooZS5nLiwgUENJZSkuDQoNCj4gDQo+IA0KPj4gVHlwaWNhbGx5LCB0aGUg
cnByb2MgZmlybXdhcmVzIGFyZSBsb2FkZWQgYnkgTGludXggYXQgdGhlIGxhdGVyIHN0YWdlLg0K
Pj4gSG93ZXZlciwgaWYgd2UgZW5jb3VudGVyIHRoZSBycHJvYyBmaXJtd2FyZXMgdG8gYmUgbG9h
ZGVkIGV2ZW4gYmVmb3JlDQo+PiB0aGUgUEhZIGlzIGNvbmZpZ3VyZWQgYnkgTGludXggZHVyaW5n
IGZhbGNvbiBtb2RlLCB3ZSBjYW4gZWxpbWluYXRlIHRoaXMNCj4+IGlzc3VlIGJ5IG1ha2luZyB0
aGUgUEhZIGFzIGJ1aWx0LWluIG1vZHVsZSwga2VlcGluZyB0aV9rM19yNV9yZW1vdGVwcm9jDQo+
PiBhcyBsb2FkZWQgbW9kdWxlIGluIExpbnV4IGZvciBmYWxjb24gbW9kZS4NCj4+DQo+IA0KPiBQ
aHkgYXMgYnVpbHQtaW4gZG9lcyBub3QgaGF2ZSB1cHN0cmVhbSBwYXRoLg0KPiANCj4+PiAgID4g
WzBdDQo+Pj4gaHR0cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGludXgvdjcuMy40L3NvdXJjZS9k
cml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyNMMjk2OA0KPj4+IFsxXQ0K
Pj4+IGh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4L3Y3LjMuNC9zb3VyY2UvZHJpdmVy
cy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMjTDE2MTINCj4+Pg0KPj4+DQo+Pj4+
IE90aGVyIHRoYW4gdGhpcywgaWYgd2UgY29uZmlndXJlIFBIWSBmcm9tIHRoZSBSNSBzdGFnZSwg
d2UgY3JlYXRlIHRoZQ0KPj4+PiBzYW1lIG11bHRpLWNvcmUgY29uZmxpY3QgcHJvYmxlbTogd2hl
biBMaW51eCBib290cyBsYXRlciBhbmQgdGhlIFBIWQ0KPj4+PiBzdWJzeXN0ZW0gKHJ1bm5pbmcg
b24gQTcyKSBhdHRlbXB0cyB0byBjb25maWd1cmUgdGhlIHNhbWUgUEhZIGluc3RhbmNlLA0KPj4+
PiBpdCBnZXRzIHJlamVjdGVkIGFzIG11bHRpcGxlIGNvcmVzIGNhbm5vdCBjb25maWd1cmUgdGhl
IHNhbWUgaW5zdGFuY2UuDQo+Pj4+IEhlbmNlLCB0aGUgQTcyIGNvcmUgKHdoZXJlIExpbnV4IHJ1
bnMpIHNob3VsZCBiZSB0aGUgb25lIGNvbmZpZ3VyaW5nIHRoZQ0KPj4+PiBQSFkuDQo+Pj4+DQo+
Pj4+Pg0KPj4+Pj4+ICAgICBDT05GSUdfUEhZX0o3MjFFX1dJWj15DQo+Pj4+Pj4gICAgIENPTkZJ
R19QSU5DVFJMPXkNCj4+Pj4+PiAgICAgIyBDT05GSUdfUElOQ1RSTF9HRU5FUklDIGlzIG5vdCBz
ZXQNCj4+Pj4+DQo+Pj4+DQo+Pj4NCj4+DQo+IA0KDQo=
