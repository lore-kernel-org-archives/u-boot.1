Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9856606A327
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AMPmrybG;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a02LQBKd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65CEB80E26;
	Tue,  1 Dec 2026 10:59:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SB4lpMujNVt; Tue,  1 Dec 2026 10:59:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0DDE80E19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122796;
	b=KKbM/1NrWvw6zHQaUlJNhGvvpmyI7nESSW2+zJQeUUNZH1gn1SotQTORg9Nfk6zY+CcA
	 GCKAosTLBaAvZ6MDgu1nrFBwRsa8ChF6WnJY4Zbdb3t1M4qnb/deG5zkTr2+1T6jfBRwI
	 tZit4JN7J2LTFCUlluifqdunrVEgLYccBTnQTdz550KfV/eKEqxN2gmMStHMBdboNAIX0
	 omzriyrRZHGcCsPVjXUd8ZrSrkvV9dfpXaSwkRq55aZyWoHYw6gAsOuwQIy4ZoS0oq2hJ
	 lbQ0ozJsNIcEPFUEROdhTcNTPBURN+JrApteptZAO3UZBolHty8avK81R8rsPJ0O1EQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122796;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-sharedmailbox-routingagent-processed:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5+U2R0mp0y+dFDMke+zpfRa1b62XeOxtFlAxTLMpJng=;
	b=WhqDZWYpJ80v91OgP4Ba4+IYM9rNTTszSKbQqXZ2u3yNLgiuUlsSjaifBX+r/mPmRZrA
	 32MA7YgVHlhR8D020hGKxNVcFPl9lkDLWpoNiOAkw2El6+3H1VmEQFnz2SnAdSunv60Kr
	 qhiRut+SQu+TvnBAtItIUVoTL+okzZRr8ChZykC7kAoRzgycHLF8iiS6p1VMPUuuFzm96
	 hNTZts2syvNyIZh1YkPPAlAZtLQrGba0E7f1eXTQNbxAGysBMVf3yG0vqMuz1lo2OD8Fl
	 nongoDITc6+zrR3WhUYBD+QNkOCz30cVKKn7se1Q8q3YQ/xjfiQeyrADRe3VT0Oxzaw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122796;
	bh=5+U2R0mp0y+dFDMke+zpfRa1b62XeOxtFlAxTLMpJng=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AMPmrybGkQnw0MftmNi0W0e8ZShwn1VyHuES8qSDu1bCWLSFw6hRGOjwJ4+vBdyJW
	 jNsCKiBUM+O+e8QZ5X9vssvF23XeIe+Jebbphc6Lpj7dioQKGrcOHyymhdkB91dj/A
	 Iak1VvIDkLeZBC61Th1Cdi3tRE8CBjx0D5wSgTDuTF9XOVlLpOwZC8HYTbwgrV+kaE
	 qEMwUMPoqs4kLjUbOjW4OU5B0L00rCMVV6kMEQXyvl281wJSRUqhwd2r2NUYyv0W5i
	 ZznvAyZWpWiUBZ0rS7/GZD8YXizb/mNrqkoO87kLCJ6Vuqfj1JTUb2W4IHbsF16cln
	 hfczLlmhsLrFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0DDE80E19;
	Tue,  1 Dec 2026 10:59:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A1427D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:59:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 92C8060783
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3sEedymqcIB for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3D81360634
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=alice.guo@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=a02LQBKd
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3D81360634
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5+U2R0mp0y+dFDMke+zpfRa1b62XeOxtFlAxTLMpJng=;
 b=a02LQBKd9QQiuANf+VWrXe4U9+TXMJWFlVrvDJzu3aQXp1wIh9aIduF2KYcH7pcTZfqEz5ylERaXun9Y0oHfscjogXXd5CeYfylqdtltBahJnoOBc+6phgD1xWS5PIcJw4u2THU5uQ7Yj0LW1jiOnpEY1ZmxBZu0VaH2VN3gUNgUVpv9CxOA7re8RPXmfzHNwsVPCc3MLdhNkIE6po6/9BcfYltKHAhSe8SIrtBPDUzL1cGD0qyBr8cozks0y/tiG44mfbmx43KmbLQkUl9LhcXcYTGvsQpXe5Ywi4y517Rh+aoEmnzeHsYzkRPpHK8cRYpmjRBi8xzSLcDjEMiNGg==
Received: from AS8PR04MB8721.eurprd04.prod.outlook.com (2603:10a6:20b:428::10)
 by DB5PR04MB11256.eurprd04.prod.outlook.com (2603:10a6:10:5e6::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:59:44 +0000
Received: from AS8PR04MB8721.eurprd04.prod.outlook.com
 ([fe80::ca16:532c:71dd:39a5]) by AS8PR04MB8721.eurprd04.prod.outlook.com
 ([fe80::ca16:532c:71dd:39a5%2]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 10:59:44 +0000
From: "Alice Guo (OSS)" <alice.guo@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>
CC: "Alice Guo (OSS)" <alice.guo@oss.nxp.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 dl-uboot-imx <uboot-imx@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, krzysztof
 <krzysztof@kd-solutions.pl>, Joy Zou <joy.zou@nxp.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Stefano Babic <sbabic@nabladev.com>, Ye Li
 <ye.li@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, Johan Jonker
 <jbx6244@gmail.com>, Vincent Jardin <vjardin@free.fr>
Subject: =?utf-8?B?5Zue5aSNOiBbRVhUXSBSZTogW1BBVENIIHYyIDIvM10gYXJtOiBkdHM6IGlt?=
 =?utf-8?Q?x91-9x9-qsb:_add_U-Boot_specific_dtsi?=
Thread-Topic: [EXT] Re: [PATCH v2 2/3] arm: dts: imx91-9x9-qsb: add U-Boot
 specific dtsi
Thread-Index: AQHdc/G40MLSyT0P+k+5Pf0vwcKmnrc6BMeAgAFV/cCAA9EegIAHd4UAgAF61PA=
Date: Tue, 1 Dec 2026 10:59:44 +0000
Message-ID: <AS8PR04MB87212C07B80F04CB22DC810AE24D2@AS8PR04MB8721.eurprd04.prod.outlook.com>
References: <20261114-91qsb-v1-0-046293559467@nxp.com>
 <20261114-91qsb-v1-2-046293559467@nxp.com>
 <CAOMZO5Be6ZrFPJJEg=oQeXb-Erh0G=KUsUdnVjptu+36W7PKgA@mail.gmail.com>
 <AS8PR04MB8721165C7000B6521E995163E2452@AS8PR04MB8721.eurprd04.prod.outlook.com>
 <CAOMZO5C2Hdtk8w+6O6qfa2nWRiT1Pif4fb4a1T_f=65CR-WBSg@mail.gmail.com>
 <CAOMZO5BjoZQnyx24O6rCbCRp5H8kr_a+W5jpNDiWKCd5Ypb2LA@mail.gmail.com>
In-Reply-To: <CAOMZO5BjoZQnyx24O6rCbCRp5H8kr_a+W5jpNDiWKCd5Ypb2LA@mail.gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-01T10:51:21.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR04MB8721:EE_|DB5PR04MB11256:EE_
x-ms-office365-filtering-correlation-id: 108010f4-05f0-4945-f8de-08df4f9a355a
x-ms-exchange-sharedmailbox-routingagent-processed: True
x-ld-processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|366016|1800799024|376014|11063799006|4143699003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|261009223327099003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|38070700021|15866825006|41080700001;
x-microsoft-antispam-message-info: vWK9G2xKgXa3dd02bxUPk/f/6lFwHzQuDgWrnH12B+IA+ddXVph56zPsrozUWjSu6k0INzmJobuGFVz0+pDpOvPtvI3Ly981ELMboIp81wwxvpdq1nQ7iFS5m6y1H1FedJ1iu/DebIWdltO2Ze0+N43VNhW0Q/o8sPnLwK5lR58cKXwcy8IB3uFRDGm4pTmjuKRBZpGqBElKnM/m3E4SBlTACngo5NxxkQBWejy+FlKJgIsuADS9sPnBzrmK6n6VZ7eVqmJJMYw8ZkgVpy8WNr5yaHi+eDUIwhOcPmYIVIZzevQxN42uDElEeZHNbD1Xz1WVGc694m+xjy9ua21Y9fAkDCX4RXmPuTr+ZdwvuYDiDr3FVih/2xE/ZRFEvio9PLwR+5XiUaYNrowybDvLqhWLaMNZ7x13hi0YXS2IRbFAcxtgPe3IMyQF/fhwlFNW/Spy+CZlYpKtRgICMrO4FVu7goTEVYyXiHCx5z8QpqsJIEtXlMBM4JFu3vnzEH4ADBIE7LSH0CPcKF+scZe0avWsO8nNrb/PG2BQ5qI4LDsoU5NosTAD5s2c4dClhWc5UG8PlBVSvr3Mt/yiwms4ePhD+J0Mwqqg6W1eXd0l1p7Qg6a94TT226266Q1yfB7y8TDr+x56MPBliKJR3HFp+RflNKH6Tss29PKhf9YBZJaTxLJaAi/N90N8fmYnSuAC3Nq6FR+CiF6ni4gq84CQEDYTVm/57/z4zrOLnh1BRxiAnTs6joSlXSKFIKHciH4K0142Q7Fz24yZWTdsyvfXM+SOgd+kjYETOOL2J1X/fQQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:zh-cn; SCL:1;
 SRV:; IPV:NLI; SFV:NSPM; H:AS8PR04MB8721.eurprd04.prod.outlook.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(11063799006)(4143699003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(38070700021)(15866825006)(41080700001);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d0w4YjdZRTRHaExDd2RVWm9BendUQVI3RE5hTDNQbVRZRDNYT1NYNGczR0xy?=
 =?utf-8?B?NzhQQ1E5Sm9ka2kxcWI0WXJpTVdERi9Tbk5TZmpScEZIVU9kb0ZnUzRudDJ5?=
 =?utf-8?B?bFlvN1dpSzhHanliNHlHQk1Bc2QyVUtBdW8rc1VXd1VXQUlBVW4vc25ENWxh?=
 =?utf-8?B?dXdyaktLYWFwbDUvYXorak5yd1JoQ1lXeGNNZm5YYzRzeVB2YzBiOHpyWk1v?=
 =?utf-8?B?SFk1UU0xcENlRlFMNUVjWDdxS0lCNXMrbzdhbFZKNmk2aVFNTzZKR2NXa1c3?=
 =?utf-8?B?NVJXWHBudFhWVUZlbWN3T2E2WVluQWFNeUlZNCtTYnJwc0tzY2VDM1I3ck9L?=
 =?utf-8?B?RVpxTHFCcW01K3BqcUU5L25kbER6S1ovSHIwc29tQ3FaWnNQTzV2dXVvazZx?=
 =?utf-8?B?bjVUdyttRUVxOW5leXhTR3J6dzc4M2E0Y3k3bjRueENpamZlNWhlWERaWnBh?=
 =?utf-8?B?NDBVSDZjWjJ1SUpNOElLYTYrUEZzL1JTTmpWYnZnaHczbnZ6dFd3YUxPN3pM?=
 =?utf-8?B?VGRXZ0JYdWVOZFlrSEtPbktUcSswNWtxd0NXcVJkUGpPSEt3MVZxZW5nbVBy?=
 =?utf-8?B?cU5oQTMzcHkyWEZENURWM000RElicFFXVzFMOWVFU2tZcVNYQksvTkxZdHhq?=
 =?utf-8?B?L1dNQnVqL1ZoS3kvTkxGdU9uYjNwS09Xdk5MRkcwYVJPSTlJcEUrVHljUzBu?=
 =?utf-8?B?L2tsNkliRVJnR2cxaDJLbHRvRnE4WHB0aDdkSEJCNHU2RUg1anBHQmpEaXpC?=
 =?utf-8?B?VkExTGVNQ3RabG1CVGVMa2RLMzhLUzlUeWlNM0pwYWdEZ2dnbUpFcm1OWFNx?=
 =?utf-8?B?S2hsSldPSDZnR3VmNDJ1OThxVXp2TzU0bHdxUWRpQ2tCK1NEMUM5YncxUHJ5?=
 =?utf-8?B?YUxZMWZMZUR0OFFVRDN1UjdCUWNuZ0hzUTRkV3RHU0NSQkgrWmhLMi9ETk5W?=
 =?utf-8?B?c3ZoMjVicUovbXJPMVR4NTFtY0lzaStZNkwxZUVjN3NlYnMvWEZvR3pVdy9F?=
 =?utf-8?B?QjRYMWQyQlFVQnlEQ3YzOVlxVE5mcTJUUXUrMUNkdndDT1pnOWZ2N2h0czlW?=
 =?utf-8?B?NGx0YUJiaWpHRmxHUDAyci9MenI4NmVpYTVxdWxMRnF5T09zUnQrVDN6WTFT?=
 =?utf-8?B?eVJyb3VLV3lNVllLdHJwTE5KQWU5SU8rR1ZwL0VZZmZjYk1oekVGSGtyWlNF?=
 =?utf-8?B?VnJHam53Sk50NmM4RFBCdVJ6azloMU1WaXQvUUxZc2hTbGpGNFlxOTRhVW9S?=
 =?utf-8?B?OGpobDZRWU5RRE52QnhWV01NN0YvY0t2K0xCYWdZQ1VyZG8xS3NaZjdwNXdo?=
 =?utf-8?B?NWNWWS90d0kwc0hpY2FLaWl3YjdBdVNkOUI4SjJDbTNRY0VMWGRiaWRWRVZm?=
 =?utf-8?B?WWZ1QklFUmZSa1cyMVJuZ3QvSjAyL3RkWHQzMVd6a2k2b1lUY1RJdmptdUVa?=
 =?utf-8?B?ZEF6ZzgvVGZsSFR4cUhMbytqRkpQZ1FXaFFSMGhoTVhVdnkrdGZqc3lDdXNH?=
 =?utf-8?B?RE8rdEhYT09JazIrdWtLTlRyRnRZdk55Y2VHRTJDRkRHZ2psbmdrcnNxWTR2?=
 =?utf-8?B?K2FwSE5zaC9VQjdmVXBmTm91NFlmWFBGaE9zNnZHYVd1MWFQbTdOcHpZRWxo?=
 =?utf-8?B?VDZxemlwc0MrUHlHRXBFN0dNS1NvNzJMU3RIR3g1djZRV25XeXVyaG95K0ZE?=
 =?utf-8?B?ajRubHQxbTF4Q3NqNGF1czN3NE0zM1Qra2NIYUNmNUJ3WlJhNWVNV2NUYllH?=
 =?utf-8?B?ZXNndXR5TTN1RnUzMWRUSHRLeEZiazlNanB5b05ma1BRRkU1clVjQy9wa09w?=
 =?utf-8?B?WEhFYklHdlNMS0JHbCsvdERhdVdySjhMZWU2bDUrYVpuOTFjNTMvL3BOUkdr?=
 =?utf-8?B?azd6SWNMcmZwNHFSZlhoanVCT29qeUVPOVcrbG5nRHhWL3F0Z1E2N1VFZEJW?=
 =?utf-8?B?azQ0ZXVFbDFrNXdCelFRbU94MWhoSVVnN0lwUDRWd1NMTjBhZlhkSzBtVE1w?=
 =?utf-8?B?TlhidFJOaXA0QnROeDdGV3BzcVhycndOaWw4dkZobjZ5d041Z0JqT3Q4NjZV?=
 =?utf-8?B?VFJKSDF6S2dnM1R2cTZObkZ3Q2dtTnNiNFBJWmUvK1hnZW5ILzZ0OFQrNFd5?=
 =?utf-8?B?NW4yamY4dE9Wb1BQSlc1dE5MUVd2a3ZtdS9WdVk5ckdZb0tqd3JXdFBWRWxx?=
 =?utf-8?B?VW91anFtcnRzNTEyb2VTZ3VNSVNoOVVGVkxmU3BVVG56cWlRNEExanpJRjZk?=
 =?utf-8?B?Zk5wU0ZORExRK1lyZE5aZnYrTWR4eGxvOXF0WkkvU0RtT2dweGZTWFh5eGQw?=
 =?utf-8?Q?aFFNL0m0XsNx0DHXhi?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8721.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 108010f4-05f0-4945-f8de-08df4f9a355a
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 10:59:44.8317 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xlJc/ydHUX+3catBxnyJXvu76PPt+Xpstc+ZCYoSfG3ue18xc7XuWnBTvGEIsgmekZfsM+BL3MxIoBh1xQLnGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB5PR04MB11256
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpOWFAgQ29uZmlkZW50aWFsDQo+IC0tLS0t6YKu5Lu25Y6f5Lu2LS0tLS0NCj4g5Y+R5Lu25Lq6
OiBGYWJpbyBFc3RldmFtIDxmZXN0ZXZhbUBnbWFpbC5jb20+DQo+IOWPkemAgeaXtumXtDogMjAy
NuW5tDEx5pyIMzDml6UgMjA6MjQNCj4g5pS25Lu25Lq6OiBBbGljZSBHdW8gPGFsaWNlLmd1b0Bu
eHAuY29tPg0KPiDmioTpgIE6IEFsaWNlIEd1byAoT1NTKSA8YWxpY2UuZ3VvQG9zcy5ueHAuY29t
PjsNCj4gdS1ib290QGxpc3RzLnUtYm9vdC1wcm9qZWN0Lm9yZzsgZGwtdWJvb3QtaW14IDx1Ym9v
dC1pbXhAbnhwLmNvbT47IEphZWhvb24NCj4gQ2h1bmcgPGpoODAuY2h1bmdAc2Ftc3VuZy5jb20+
OyBQZW5nIEZhbiA8cGVuZy5mYW5AbnhwLmNvbT47IFRvbSBSaW5pDQo+IDx0cmluaUBrb25zdWxr
by5jb20+OyBrcnp5c3p0b2YgPGtyenlzenRvZkBrZC1zb2x1dGlvbnMucGw+OyBKb3kgWm91DQo+
IDxqb3kuem91QG54cC5jb20+OyBJbGlhcyBBcGFsb2RpbWFzIDxpbGlhcy5hcGFsb2RpbWFzQGxp
bmFyby5vcmc+OyBTdGVmYW5vDQo+IEJhYmljIDxzYmFiaWNAbmFibGFkZXYuY29tPjsgWWUgTGkg
PHllLmxpQG54cC5jb20+OyBKb3NlcGggR3VvDQo+IDxxaWppYW4uZ3VvQG54cC5jb20+OyBKb2hh
biBKb25rZXIgPGpieDYyNDRAZ21haWwuY29tPjsgVmluY2VudCBKYXJkaW4NCj4gPHZqYXJkaW5A
ZnJlZS5mcj4NCj4g5Li76aKYOiBSZTogW0VYVF0gUmU6IFtQQVRDSCB2MiAyLzNdIGFybTogZHRz
OiBpbXg5MS05eDktcXNiOiBhZGQgVS1Cb290IHNwZWNpZmljDQo+IGR0c2kNCj4NCj4gT24gV2Vk
LCBOb3YgMjUsIDIwMjYgYXQgMzoyMuKAr1BNIEZhYmlvIEVzdGV2YW0gPGZlc3RldmFtQGdtYWls
LmNvbT4NCj4gd3JvdGU6DQo+DQo+ID4gPiAtIHUtYm9vdCxvZmYtb24tZGVsYXktdXMNCj4gPiA+
ICAgICAgICAgVGhpcyBwcm9wZXJ0eSBpcyBvbmx5IHVzZWQgaW4gVS1Cb290Lg0KPiA+DQo+ID4g
SXMgaXQgcG9zc2libGUgdG8gYXZvaWQgdXNpbmcgaXQgYW5kIHVzZSB3aGF0ZXZlciBzb2x1dGlv
biB0aGUga2VybmVsIGFkb3B0cz8NCj4NCj4gVGhlIGtlcm5lbCB1c2VzIG9mZi1vbi1kZWxheS11
cy4gVS1Cb290IGFsc28gc3VwcG9ydHMgb2ZmLW9uLWRlbGF5LXVzLg0KPg0KPiBQbGVhc2UgdXNl
IG9mZi1vbi1kZWxheS11cyBhbmQgYWRkIGl0IHRvIHRoZSB1cHN0cmVhbSBEVFMuDQoNClRoYW5r
cyBmb3IgdGhlIGRldGFpbGVkIHJldmlldy4NCg0KSSB3aWxsIGFkZHJlc3MgdGhlIG90aGVyIGNv
bW1lbnRzIGluIHRoZSBuZXh0IHJldmlzaW9uLg0KDQpGb3IgZnNsLHNpZ25hbC12b2x0YWdlLXN3
aXRjaC1leHRyYS1kZWxheS1tcywgSSB3b3VsZCBwcmVmZXIgdG8ga2VlcCBpdCBmb3Igbm93LiBV
LUJvb3QgYWxyZWFkeSBoYW5kbGVzIHRoaXMgcHJvcGVydHkgaW4gZHJpdmVycy9tbWMvZnNsX2Vz
ZGhjX2lteC5jLiBJZiB5b3UgZmVlbCBzdHJvbmdseSB0aGF0IGZzbCxzaWduYWwtdm9sdGFnZS1z
d2l0Y2gtZXh0cmEtZGVsYXktbXMgc2hvdWxkIGJlIGF2b2lkZWQgaGVyZSwgcGxlYXNlIGxldCBt
ZSBrbm93LiBJIGNhbiB0YWtlIGEgbG9vay4NCg0KQmVzdCByZWdhcmRzLA0KQWxpY2UgR3VvDQoN
Cg==
