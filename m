Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE856606A68D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 12:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PWj7xN6t;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=TtxVdQLg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93D4460A6F;
	Fri, 11 Dec 2026 12:37:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8EY02kVS3Z3A; Fri, 11 Dec 2026 12:37:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89A2160651
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796992674;
	b=P3lgDCvUHlnbBLK7P30iKXpgI6HewzGGRGxFf0YM0ajMtOjbNbQWi8pE9zmHic1diD1y
	 q55CuUHxQ5vKmPR5sCKGorn5OT14qjgUJj5XHxcn7sZ8qGSxH/pXrAUKtJk+WFxDBk2l6
	 uXKUqCv0SfgVK/hZ6gnbLi+viDWLMeUgCWc4d42tLqQv9gXDEboevEUQRkODW0YSE2moQ
	 vSdWlDPd0wrJQM2msHzoOf4ClqQLzqWUWUmdUIf9G98j267DNvHRidL+UJ7xBeCZUMOIR
	 IyFiLyicYNK6Y7EtaTjWhWJnsxKsyX0etNL+K2RoUbL2HKXpCz2rwyE8RtjkYel2Djw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796992674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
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
	bh=rDTl4eEtrE67qyyYcvHXimdNOj6VVLq4Zbleks9iziM=;
	b=bcPyLK2BUjhYgOV62Qy31hE7m59PpMBThtRT6QPplQyG0QRc3j9eTgGJBsBEwHY4h2QM
	 xy38nMmiQ2N/JPp7FB3BIBDoH+LFGKg8C1Zb3A5dGgU42T9MnXH8xh1vT8qeKyqAKBEvn
	 540VJ9/b8D/anfR+Dkxp5bl6N0KZMiWgfWBGlWBnwBvpgQt/clI7QhxIL4t1T3JKLIZnp
	 3kq3ChVzJU90PYAYJWysXmPeR8D/X6+r/AydpfQOXKLmNaVwPJ+R7qKlFhpPrrEOOSjV0
	 lrldbCVlcxsSsw2Z/s2ANR/UOuGYd6Z5X36U4/Vr17D5pW3iWRN2Kg2+bbsaw/Hvv5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796992674;
	bh=rDTl4eEtrE67qyyYcvHXimdNOj6VVLq4Zbleks9iziM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PWj7xN6t5h9OydqPQR/uY3BWlMKwS5KghyD0PdZ5eSMdKZkYKh5E+X9PqHWlcw4jC
	 aXrd/goHY7tJdYoiOex1FizN+xYLf+YfxJU7sCg/mvgPyv+gyzSUcloCn9p8F14eT5
	 QHzdpKto6jsBotgVMSmOVYX7Oe+tiuPoLEJuW99teuL5a7rxq4xVfBv8nTu1ShDN+T
	 VX9IRuY8cKQU/LZSILd/35naaNlCOWbcUUAdNiCu7tXUiEWLuH2kU9O8GjHmTlxaNA
	 jZfAO6Vo87fjUimg2/QPReDhYcYUMR+JBtWfSP9RyLR2nFGTzCM0fWSnRLMsdrMnKd
	 pe2UindpSf2bg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89A2160651;
	Fri, 11 Dec 2026 12:37:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0D2E2FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:37:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A255680DE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:37:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nI252t1cZJFe for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 12:37:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A86C80C75
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=felix.moessbauer@siemens.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256
 header.s=selector2 header.b=TtxVdQLg
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A86C80C75
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rDTl4eEtrE67qyyYcvHXimdNOj6VVLq4Zbleks9iziM=;
 b=TtxVdQLgv3MmmJh7d7ClmNiNXkOy3aLdkZ5oqoYZC5xWKDdkrfjvYcNO3fkwl9untaIg2nhTqLxzDEqbH7bXjg9RI5mzAiAZnunhBpUGuK6VV2fAzFjcuIqRK+d7TMl8MACGkE2OZyWTHiIuqZMRbnf/jOYc2xf3q7oaIMUb6kl3gUQTqEHPjZNF1WecCYm695gYNS/yvjV3Cr8S31K/mMZ4E7JMJdpLih0+vLVz9GQXbcWCvLfZliX/AOgYnYWjlpvvpv2xcWk3nB6/oiI9vE6/BmCTdOgU5eQGShAEAEZ0uw5aF1mHSwcBqwqYpH9YvioQDfkUwBHYuoIR7W2/zQ==
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17e::10)
 by AS8PR10MB7970.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Fri, 11 Dec 2026 12:37:43 +0000
Received: from AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c]) by AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::c54c:ccd8:ebbf:477c%3]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 12:37:43 +0000
From: "Moessbauer, Felix" <felix.moessbauer@siemens.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>, "ilias.apalodimas@linaro.org"
 <ilias.apalodimas@linaro.org>, "Kiszka, Jan" <jan.kiszka@siemens.com>
Subject: Re: [PATCH v3 0/5] Implement the efi timestamp protocol
Thread-Topic: [PATCH v3 0/5] Implement the efi timestamp protocol
Thread-Index: AQHdceDbV5H4VxI5iUeqkV7NZI1D3bdX9ROA
Date: Fri, 11 Dec 2026 12:37:43 +0000
Message-ID: <1e098aae85df0a0daa19b1da61bd1463ce7e5491.camel@siemens.com>
References: <20261111133029.2538132-1-felix.moessbauer@siemens.com>
In-Reply-To: <20261111133029.2538132-1-felix.moessbauer@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.62.2-1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AM7PR10MB3956:EE_|AS8PR10MB7970:EE_
x-ms-publictraffictype: Email
client-request-id: cfb5414b-0348-4dea-8119-7580605031a7
request-id: 13b08070-817f-4542-6d72-08df57838d9a
x-ms-office365-filtering-correlation-id: 13b08070-817f-4542-6d72-08df57838d9a
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|56012099006|11063799006|18002099003|6133799003|3023799007|22082099003|55112099003|261028144727099003|261021123027099003|261026140227099003|261102123227099003|10067099003|261021121427099003|261009223027099003|38070700021|261026121527099003|261022105027099003;
x-microsoft-antispam-message-info: e94zldREiJFfXlYJllv7GlFzKF2s/Fzly3upn6RuAU+rYj5hPlhS2G4pJDbjnQzqSmXxLYVNpyl7mSCUZ+JnMwE6Dhmc+1J14wM2G8mnU0lVLPt5su4RUNLJY1CzdTJZActdv7Y0Wl3IDZ7+o2ooZx/3diLfFOW6leOGGOYiYwBUaUdntuhkxaIkveOPxNeNdrHA4eaPnxQKEdOKW/z0puHMidbUnJWeKV3gqiDyVwNRBuZ3QN33q4NdY3ZeLVPB0rnM9QpEO3/VuISu4kZOFhkxaIvuGrsQvWeYLbmfqw8i56Caq72wmuQRa4BLhRY7PM8Y75EKrct1fMu2LiUQrojSJFjZwVEjGzug/NS1MJFZGTukSMgK3CcHBZjdiJQiXwl+xqlVxirS7CFe+Tx+/KQtbUDGKZVWgSYHXUx77lNWS4NvOHriwj2tfoUqtqAke2b6ZabwXmxfXWveOxmwkkIosb0AF1HvmqSauAlfE/iON15Cmm01JwS22D0MpnbjZyoh6lcBW1vf+e1u7suZz0gP24DTPeXKpCTQTODCxGeTF3f9cgJeX5kq9JhQXHZLMconGCl2GRb9kBzY9wQFSgE9b40e4NCTpwXgLsdz0l5lpkwQVEM6PxHoHxFpexjGn9s9QmAM7m8CvNcmMphvjS6X1Pr1z3b8TR+Ec+ghtYk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(18002099003)(6133799003)(3023799007)(22082099003)(55112099003)(261028144727099003)(261021123027099003)(261026140227099003)(261102123227099003)(10067099003)(261021121427099003)(261009223027099003)(38070700021)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V0xZSFdSMStpQzlrSVF0bUNNanRNSnlodUJlRlVUc0wxUU1rcDR5MWxqTjlQ?=
 =?utf-8?B?T3ozcGZKUGYvK2NCMy8wQlNXNjRrY3RiTnZyU3lmUHAzb2tDWExZQ1FzbHc2?=
 =?utf-8?B?ZTEyRzl1aE14b3FtRXRUZXg0eU1tK2VkR3VxWG54eEZaT2g3RTNXMlVuVGFZ?=
 =?utf-8?B?a0JQYXJtbEpOWm5VVTNzQUlSSngxN2JsSkFrN0RPVjBqM2hZSHNnQXdhZDlI?=
 =?utf-8?B?YTlXWFZIYVJQbXE0bDdFQmllSzJ3TWNWaUh4NzQ2SGxldjlVTEkvN0hZcHo4?=
 =?utf-8?B?Y2Y5NnhJaCs0aTJ6S3RaSVcyOExMdjllbmdBR0ZyT004VHVpMFV5WkR6cDV2?=
 =?utf-8?B?ZitwaDN1ajJsdFNtVVNOQkhBUUlFNmhDVlNYaUdVUVpQMjN4eDFiYzBVdCsx?=
 =?utf-8?B?RUhLY3JIcnZjQnpoaEpRdnBENCtTK0pmZ0ExS1dLVEVvY3FPZU9seThEWkk1?=
 =?utf-8?B?VUtIU1hOYmMyaFZPTjY5VzFWYXJHdEowUmVjQ1FXMVhRc2xPcjlONXhydXUz?=
 =?utf-8?B?czZQMG9oTFpYT2RRZ2I0ek9OUG9IOFNnbnUyQmRhdCt1WnZYU3pZSno2Vm15?=
 =?utf-8?B?ZDRjcnNibmR3Mk1BdkN2UURjVFQyMGExVzEwWE5Bci9LME9Hc0E4VzNFbzNk?=
 =?utf-8?B?Q3J4YjY2ekVXUlA5d2FkVDdWc1FoUk50S1FqV0dQb09TaGl1alkyUnJ0U1Zk?=
 =?utf-8?B?RjF5MWw2dDRyS010Y3ZVN3VYT1lFenM5eEF6QmNZbWNpZVNTUm5pNlYxNEpw?=
 =?utf-8?B?VmdFQ3ZEWElPdVorSktUbzY3S3IvYVJvL3VKbG9VcmtJYk01VTBYaVRxWkJt?=
 =?utf-8?B?U2VadDdGR05oTUlDeUxmN0EzVXlHNHlQd2dNcFVESnlUR0ZoMGdhN2g3djY3?=
 =?utf-8?B?aVQ5YkxTa2ZuVG5YTjlXTTczWWhNTFF1ZFZ6Ump0U1YydTE3dm15UEFHbGkr?=
 =?utf-8?B?ME1BVDFTQ3d2SWQ1REdSSUZ5eThSZW5Ibmc4ZHdyWUYvc0N4R2p6Z2Nad1BD?=
 =?utf-8?B?bUZzbjlYU0VORm04WTcvcnoyVzY3dU1vcnk0UnFXWHpiOEgxWjdIamxrbGVt?=
 =?utf-8?B?ZTlUY0RZNG1BT2YxSGc2RmFPUjYyWHRERWp3QjJ1blowUjE5WkV0SVQzWDcr?=
 =?utf-8?B?TTRrQXE4L2NzVzRyL0N0SjlHK2F0T3lYa2pseWVXS1hvUXpIZU9yckRjYzE5?=
 =?utf-8?B?SkVMamJDSjUwS252R1AycFNwM3Z3N2RvQ0VSMEFCcndvL2QvazJVSlBEcTFT?=
 =?utf-8?B?a2htY2dkWjFRWnRMWjNVWXhScTMxWHpiZ1dUbk1ucktXeVFoNmtreHNRQzNq?=
 =?utf-8?B?TGRYVHRaQzVJZ3BOUm85dzg5VHEvdjhKRVFvOUhaNTR2WmlVc3BOcTB5QVNt?=
 =?utf-8?B?YlV4elNzblVJbWRaK3hNZ0hhc2xJUkMwWEpHZDV5NWVsdEZmaGp0VU9qZmtj?=
 =?utf-8?B?UGVCcSttUTg5Ri9tQ2lleXMvQ2JCb3pVWU80QnZ4YTNJRGEwT013MXpvdjZh?=
 =?utf-8?B?cVpxWm9uS3dhUEZEUEhMbVd6TlR5SFM4WDRYYXUvc09RSmphKzYvTUI3MnJT?=
 =?utf-8?B?RktkRW5ycXVQTmFhQWtneXlpeUpoUnM5ZHJJVXdIenR5ZTZmUCtxb3g4TXNu?=
 =?utf-8?B?RXVBM1NVRmFwTlBuNkkrN1pwN3duTndHajZHN2pXQW1YVkZXS1pLVFFEVG5k?=
 =?utf-8?B?WTdyQmoveEpqMzRxOWhxNEhWOUJlSkFkYmhqRlgzVUlOcUEvODlpMEhmWXl0?=
 =?utf-8?B?MXQ0TG5ISmVCV2ltQlB0UTFXdGNtKzFUQmJ3QzhtaThKOWUvb3RYQzFaWDRD?=
 =?utf-8?B?ODZvRkNmYkxhVGt3QU4vMjNZb2xJbWZIcEFqWmVsRlNPbGZtVmk0ZjlkMjZh?=
 =?utf-8?B?WDJtRDVnbXYzcUhxcVhOdmViZDRNRk1zbDJwR2htVC92dEJsMDdQeXZxdXND?=
 =?utf-8?B?N0ZNOUJhUkQ5RVF6dGFXa295Q3J0bkFXL1B4VGlsZHpUNWNsYzdFZDJhbUx5?=
 =?utf-8?B?WnBLUzFwRTAwQy9rSkpMVWdzcUpJMnA1MG13Z3g0STg3Z2NEMXR6M1p1OU9R?=
 =?utf-8?B?bDVISU1kcFRwUGdrL1JQaHUrNjRLYUNxTmZNNHU4NDJOeVZXc3o3bTJkMVhr?=
 =?utf-8?B?RUZIUExrWDFQcGJpTmRiR0tNV084eDRVbWdLVlJRZGpZWDBwSjhWNE9rdUhS?=
 =?utf-8?B?dHIveTZrR3JKdkpPUmt5ZGhSTGtsRkNVNnM5TDlXV1V3aDF5NlBtQjRRc2VG?=
 =?utf-8?B?aU5SZFNMbEQ2SkFzaGFlRlpNZWhOcHFPU3pvanlmc2lrY293dzVwWHh1UW5j?=
 =?utf-8?B?K2xEQ2tDS2tGOVZWa2pVOWl6SkhBZUFLams0VDViTmx6eEh6VUQ1TlVXRzVF?=
 =?utf-8?Q?K3qkkvlbbZn9YGao=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <22C7D38B1D1E5448B82A13930049FA5A@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM7PR10MB3956.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 13b08070-817f-4542-6d72-08df57838d9a
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:37:43.7332 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GuUnU8DLB4/z8r67oLqoTsmtv5xLrCv+u3whnVg0yh7IG1whB0WDFH3FuXPi2T5/uTIXr/LTGU+7+7j4ca7GIz7arGtWpYPeQ9lQL5mV2UI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7970
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTExLTExIGF0IDE0OjMwICswMTAwLCBGZWxpeCBNb2Vzc2JhdWVyIHdyb3Rl
Ogo+IFRoZSBwcm90b2NvbCBpcyB1c2VkIGJ5IGJvb3Rsb2FkZXJzIHRvIG9idGFpbiB0aW1lc3Rh
bXBzIGZyb20KPiB0aGUgZmlybXdhcmUgdG8gbWVhc3VyZSBib290IGRlbGF5cyAoYW5kIHdoZXJl
IHRoZXkgb3JpZ2luYXRlIGZyb20pLgoKQW55IG5ld3Mgb24gdGhpcz8gSXMgdGhlcmUgYW55dGhp
bmcgbmVlZGVkIGZyb20gbXkgc2lkZT8KCkJlc3QgcmVnYXJkcywKRmVsaXgKCj4gCj4gVGhpcyBo
YXMgYmVlbiB0ZXN0ZWQgd2l0aCBvbiB0aGUgY29ycmVzcG9uZGluZyBlZmlib290Z3VhcmQgc2Vy
aWVzIFsxXS4KPiBUaGUgY29ycmVzcG9uZGluZyBFREsyIGltcGxlbWVudGF0aW9uIGhhcyBhbHJl
YWR5IGJlZW4gbWVyZ2VkIFsyXS4KPiAKPiBOb3RlLCB0aGF0IHRoZSBwcm90b2NvbCBpcyBkZWZp
bmVkIGluIHRoZSBVRUZJIFBsYXRmb3JtIEluaXRpYWxpemF0aW9uCj4gKFBJKSBzcGVjaWZpY2F0
aW9uLgo+IAo+IENoYW5nZXMgc2luY2UgdjI6Cj4gLSBhZGQgaW50ZXJmYWNlIHRvIGdldCBlbmQg
dmFsdWUgb2YgdGltZXJzLCB1cGRhdGUgZHJpdmVycyBhY2NvcmRpbmdseQo+IC0gdXBkYXRlIGRv
Y3VtZW50YXRpb24gdG8gcmVmbGVjdCBjb3VudGVyIGVuZCB2YWx1ZSBpbnRlcmZhY2UKPiAtIG9u
bHkgZW5hYmxlIHByb3RvY29sIGlmICFIQVNfQk9BUkRfU0laRV9MSU1JVAo+IAo+IENoYW5nZXMg
c2luY2UgdjE6Cj4gLSBwMzogY2xhcmlmaWVkIHRoZSBkb2NzIGFyb3VuZCBjb3VudGVyIHdyYXBw
aW5nCj4gLSBwMjogcmV3b3JrZWQgdGhlIHNlbGZ0ZXN0IHRvIHRlc3QgYWdhaW5zdCBhbiBpbmRl
cGVuZGVudCB0aW1lIHNvdXJjZQo+IC0gcmV3b3JrZWQgY29tbWl0IG1lc3NhZ2VzCj4gLSByZWJh
c2VkIG9udG8gbWFpbgo+IAo+IFsxXSBodHRwczovL2dyb3Vwcy5nb29nbGUuY29tL2cvZWZpYm9v
dGd1YXJkLWRldi9jL1UwU0VEXzJLYW9rCj4gWzJdIGh0dHBzOi8vZ2l0aHViLmNvbS90aWFub2Nv
cmUvZWRrMi9wdWxsLzEzMzQzCj4gCj4gQmVzdCByZWdhcmRzLAo+IEZlbGl4IE1vZXNzYmF1ZXIK
PiBTaWVtZW5zIEFHCj4gCj4gRmVsaXggTW9lc3NiYXVlciAoNSk6Cj4gICB0aW1lcjogcHJvdmlk
ZSB0aGUgY291bnRlciBlbmQgdmFsdWUKPiAgIHRpbWVyOiBzZXQgZW5kIHZhbHVlIGZvciBkcml2
ZXJzIHdpdGggbmFycm93IGNvdW50ZXJzCj4gICBlZmlfbG9hZGVyOiBpbXBsZW1lbnQgRUZJX1RJ
TUVTVEFNUF9QUk9UT0NPTAo+ICAgZWZpX3NlbGZ0ZXN0OiBhZGQgdGVzdCBmb3IgRUZJX1RJTUVT
VEFNUF9QUk9UT0NPTAo+ICAgZG9jOiB1ZWZpOiBkZXNjcmliZSBFRklfVElNRVNUQU1QX1BST1RP
Q09MCj4gCj4gIGRvYy9kZXZlbG9wL3VlZmkvdWVmaS5yc3QgICAgICAgICAgICAgICAgIHwgIDE1
ICsrKwo+ICBkcml2ZXJzL3RpbWVyL2FzdF90aW1lci5jICAgICAgICAgICAgICAgICB8ICAgMSAr
Cj4gIGRyaXZlcnMvdGltZXIvY2FkZW5jZS10dGMuYyAgICAgICAgICAgICAgIHwgICA3ICsrCj4g
IGRyaXZlcnMvdGltZXIvc3A4MDRfdGltZXIuYyAgICAgICAgICAgICAgIHwgICAxICsKPiAgZHJp
dmVycy90aW1lci9zdGFyZml2ZS10aW1lci5jICAgICAgICAgICAgfCAgIDEgKwo+ICBkcml2ZXJz
L3RpbWVyL3N0bTMyX3RpbWVyLmMgICAgICAgICAgICAgICB8ICAgMyArCj4gIGRyaXZlcnMvdGlt
ZXIvdGltZXItdWNsYXNzLmMgICAgICAgICAgICAgIHwgIDE1ICsrLQo+ICBpbmNsdWRlL2VmaV9h
cGkuaCAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNCArCj4gIGluY2x1ZGUvZWZpX2xvYWRl
ci5oICAgICAgICAgICAgICAgICAgICAgIHwgICA0ICsKPiAgaW5jbHVkZS9lZmlfdGltZXN0YW1w
LmggICAgICAgICAgICAgICAgICAgfCAgMzUgKysrKysrCj4gIGluY2x1ZGUvdGltZS5oICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHwgICA3ICsrCj4gIGluY2x1ZGUvdGltZXIuaCAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHwgIDEwICsrCj4gIGxpYi9lZmlfbG9hZGVyL0tjb25maWcgICAg
ICAgICAgICAgICAgICAgIHwgICA5ICsrCj4gIGxpYi9lZmlfbG9hZGVyL01ha2VmaWxlICAgICAg
ICAgICAgICAgICAgIHwgICAxICsKPiAgbGliL2VmaV9sb2FkZXIvZWZpX3NldHVwLmMgICAgICAg
ICAgICAgICAgfCAgIDcgKysKPiAgbGliL2VmaV9sb2FkZXIvZWZpX3RpbWVzdGFtcC5jICAgICAg
ICAgICAgfCAgNzcgKysrKysrKysrKysrCj4gIGxpYi9lZmlfc2VsZnRlc3QvTWFrZWZpbGUgICAg
ICAgICAgICAgICAgIHwgICAxICsKPiAgbGliL2VmaV9zZWxmdGVzdC9lZmlfc2VsZnRlc3RfdGlt
ZXN0YW1wLmMgfCAxNDIgKysrKysrKysrKysrKysrKysrKysrKwo+ICBsaWIvdGltZS5jICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICB8ICAxMyArKwo+ICBsaWIvdXVpZC5jICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICB8ICAgNCArCj4gIDIwIGZpbGVzIGNoYW5nZWQsIDM1NSBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVk
ZS9lZmlfdGltZXN0YW1wLmgKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGxpYi9lZmlfbG9hZGVyL2Vm
aV90aW1lc3RhbXAuYwo+ICBjcmVhdGUgbW9kZSAxMDA2NDQgbGliL2VmaV9zZWxmdGVzdC9lZmlf
c2VsZnRlc3RfdGltZXN0YW1wLmMKPiAKPiAtLSAKPiAyLjU1LjAK
