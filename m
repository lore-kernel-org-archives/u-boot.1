Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F7B606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C+cV4EIC;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=l5HmJmS2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A66C7821BB;
	Wed, 16 Dec 2026 13:24:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TRWRCyFRnaC2; Wed, 16 Dec 2026 13:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A805821A8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797427483;
	b=G26CB4dDUA8UOa/x10bCkz+5dNSNSdbP+yGeNu9t8sZ4TGjUP77V8qDBP1nV5TNSgpJi
	 jS/nYqJ5TvoCWgJj0ht/oaSUXWDCoY4H3mcoCd1CGWoFmpBKK48z17QBJBCu+blUTEzNH
	 VyTFVby9LZyHhPdWENPc0u9q9Q59unMaEKUUCXdaR9LwwN04D/RpdbUTO+Z0MJgu/r4to
	 LQQbKk7DqXYeJJ6Hy24Q7V31Thr/ei4oFfgYesmEXPoXPMBFnL06EHggy+l/i+30DB1jQ
	 U2a1Y5vtLRtZJu+q7BoJ6AQR1/JxErCcrBeo7jXjK6tcM7oKKi9Sl3qp/hAnVlrbZ3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797427483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zciodiHdALJqZGcFybquVT1/LG5+vOdnY4O7IruvuRc=;
	b=cfsasViSNrAsg+DshUl4f+zo6Dqoo6ugX9E7gsDZvtfTJwxUdLRDO85vqsNcHdtu6XdZ
	 IM9YeZODml0KSHHf9YqPkyk41aZQp3qc0zuhfDwUtNWPkcJktgItoBIE3eJsD4azXfcPR
	 k65+I4uZUldWC2kGFWr8Eid6CkUl+dun6eRpABbYIO3Z6SlCkgpDjxF4CQ/X0m5s2PLVt
	 0yZgdJgREZ+yK39tO/lKE9RW4vsFpXBU8E+mdfx5QP4Te1A59WDiOlxOqrcTfWawHZZ+o
	 LDye19QJb9D0oj43g+rtnaatCpLlT7ZznTk2yyyEZBAVlyCGDKRV+OEp4uUcvbQpQYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797427483;
	bh=zciodiHdALJqZGcFybquVT1/LG5+vOdnY4O7IruvuRc=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=C+cV4EICrazCtKH/iVPBpyTyQTCMBJ418/KXR+GjXH7oLodet0A43OTIaLBJM4X6e
	 cgBykdSlFlF3iSTsK0qDspd8fFE+bF6k/Q1bGuc3SehQHk4etqMN7NlDRhGIv7qTey
	 HvjltG3fknrzLQvEMfsHo3/A0GeIYxGzUSuhwzco6a0iKeb13gg7uOITJD+2sQUGA+
	 MhjhM3zkShQZMN4PWiWf8AhBHUREMHNIejn74vFKqaONE/wMx6eW0r6MJ7/OMRUMt+
	 H7OBjKlZgOipRDokHnJpwPb28GT2NdfO7wJkv66i+ase4NtsLW2v2Pa6jcp1y14kuS
	 bD3gMD9L7M/dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A805821A8;
	Wed, 16 Dec 2026 13:24:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D3D44AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:24:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E7DCC60A7F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TCpMTKy4_B66 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:24:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1BC3D60A8F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d200::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d200::2;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=murattimar@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=l5HmJmS2
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazolkn190120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d200::2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1BC3D60A8F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zciodiHdALJqZGcFybquVT1/LG5+vOdnY4O7IruvuRc=;
 b=l5HmJmS2jOiOxtUxMTLB5GbbsfeKk76nJTCDTXjcLF9Mnky94nbrUJVyqv0bSwXZQ5XVLrpQas2RL63tGz6FhqyU5GheMqeqcy1yYt5SOQDPjC5AS7WgIJPOqfWaRL1UVv8gdq2fRXXqmYatM86zqe9oDknnuSSJuV8THsjEHusPz6YALwHD9hsh4NHV/t1a0tjdX31caEvzOX9/lAMCuN3CE+VBIViJ9LfjLPDzXKz8GhE0F6g1T91+FAQHF3KMeXNWAkDJIpxkrO6knAas1nBGIRkLen4uxVCgoVbM8CsKL2EQ0F0DAjwn5qS+ekVCU1aH+idzgTnvKK0PLSkXpQ==
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com (2603:10a6:208:124::20)
 by VI1PR09MB6901.eurprd09.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 13:24:23 +0000
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606]) by AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 13:24:23 +0000
From: murat timar <murattimar@hotmail.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "trini@konsulko.com" <trini@konsulko.com>
Subject: [PATCH] doc: raspberrypi: Fix grammatical and spelling errors
Thread-Topic: [PATCH] doc: raspberrypi: Fix grammatical and spelling errors
Thread-Index: AQHdjWDDf3rNko36iUqp/CtNMsadhw==
Date: Wed, 16 Dec 2026 13:24:22 +0000
Message-ID: <20261216132405.13230-1-murattimar@hotmail.com>
Accept-Language: en-US, tr-TR
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: AM0PR09MB2721:EE_|VI1PR09MB6901:EE_
x-ms-publictraffictype: Email
client-request-id: 68fd6b1e-7cbc-4b63-89dd-253846a2d21a
request-id: 6fffd617-413e-4de0-6de6-08df5b77e623
x-ms-office365-filtering-correlation-id: 6fffd617-413e-4de0-6de6-08df5b77e623
x-microsoft-antispam: BCL:0;
 ARA:14566002|38102599003|20031999006|19110799012|39105399006|8060799015|31061999003|15080799012|8062599012|25010399006|24021099003|4140399003|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?xU7gSgbnPZF2flUnvLyE22fZY6DrKKtocV6pQfVyAApM85dXinjVi9ksG8?=
 =?iso-8859-1?Q?Z0POOVLRIjP1SYBpfU6I42P785JUketrbEdwjprJPnuqXugzLL6t40CfyH?=
 =?iso-8859-1?Q?7+bnJGiwhw2KeJ7txw0/84/k2s8VbgzexevO+xxV5rwPOzE2XtPBR45vJl?=
 =?iso-8859-1?Q?WvzzaBnkvEZfNDB13xMbZR3KiQAJx5x0A4Nnc51iWykMde58U2cWDH5oSU?=
 =?iso-8859-1?Q?t0Wh4jLLGwfBNHC0kJN7vVVorbhMJhNF8IQh50WT4QaRB4LAGsdGhBYwuq?=
 =?iso-8859-1?Q?2xJ7O4ZqNqXeq8louwIPj92WJI3GWoHyJAN+p030d2WgrrTnZb5BD2LEtr?=
 =?iso-8859-1?Q?G+uEqhgNSoRkRZzVsEOlSsVyovfFbQAHTma1sNhjdgdHEh3/TGfHmPBoZe?=
 =?iso-8859-1?Q?kJoRd9uoTLvquYscN8epc9jy6SFXErPIvmp06lk6MHvMe4nuIT7agwskGA?=
 =?iso-8859-1?Q?eooEP2KlMbImmBw6ybdO8me0Vl61H1Yy/2LU6swkVgdH3WhBmP7hStT5KZ?=
 =?iso-8859-1?Q?7ej6tSUe+A+qPYdBqT+I/PZw/MdJ8fpXAMyUlzCYoaoux3b8K3Jd+sxskC?=
 =?iso-8859-1?Q?bR6nUHbO1BRRfM0b1GYybfDj5XvlNmwec3xBu4rtUN6k8333wprj0OyCqQ?=
 =?iso-8859-1?Q?kZoJ9VjH5wyoLcY+JJS1jbBQGiH6raLKWz6jhQzfZJDiQxJIBDJSHRG1jz?=
 =?iso-8859-1?Q?+eVBU/4S3JQlTNX1sT1Fjo9sPfpxuDmjHQ5sRBGWjq+3M2zlvqcauhlWbE?=
 =?iso-8859-1?Q?GarK0cz7TUSofx1agOSeNiTP+ZRdPEUvbV9SBgiyJRZt0iLEbyYAM+c9a7?=
 =?iso-8859-1?Q?z6rp6lI57bHIjlJIxVs3T0LX3Xf+z8b1xmO15f50mI5/Zmg+w3BgBIiwMy?=
 =?iso-8859-1?Q?X69HHe1jFYTCG6HlTto6ZCLl5V5/UaoH6iQP04/f1wZcrxfmkhsriDIvOx?=
 =?iso-8859-1?Q?O9FTqE5oA2GZMslZ6ci3FKif8l/Y7rclInmoALJQZZGPvQ3zstR+kmFCsm?=
 =?iso-8859-1?Q?CzUlWp6mcVlK2nhrphx6gutU/8lzHQunotJ3va?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?SJObacRbumQ7Je25sZOpeNlNY7cEuFjWUaD2Boc0MehtEC5+N8TvKjabSh?=
 =?iso-8859-1?Q?sBzJJ9K4JfS/MBY7QJQV2XoVvYhWIgufQHlli6bqkNeVxnDYtFBiEj5mBj?=
 =?iso-8859-1?Q?E/6HIPZNx5lVn8YfsXeBSdTIQnmDrF9sAM5NxJvhMtNWHVGqTUFH75Bikx?=
 =?iso-8859-1?Q?TdhA7an5m6HaMHMwyqvHGO5A8Sx3bkdNpaloNQwPNXKX6dxR06I7K0KNy/?=
 =?iso-8859-1?Q?42l0JKt689PNacj/UDOYJOu/BfNvLczdHTb0E06Zhbckp01cVs+XgGtVVo?=
 =?iso-8859-1?Q?QEl+YHj9GIEdY8gAqN4NEoe6ZQ+bW3YfoeRz5NoX6OiTYD9NEnEDKwfIPW?=
 =?iso-8859-1?Q?JZ3+TFfxPACqAwI40YkxNCFWp7ZU2+M5nEEMu95ZSv6rovbsJ+x20igTU7?=
 =?iso-8859-1?Q?Xf7aJSrN9FwDEurj/PUW+RlwX0zaPDrfyJEWgVWjx9MEjxsPIOdQkzr9vH?=
 =?iso-8859-1?Q?Y7fE1YJgGoIb6C+25QVizhnlltiGCHmLI7O9kn8PYU3iAXsSd+P/XNJKFz?=
 =?iso-8859-1?Q?XWfwAkmwepFIlBRWAkXkYSRJ2FTNwYfzu70QPLBWVluljrFuD4augIuD1A?=
 =?iso-8859-1?Q?V1PggC6nTtAZa39PKAjKuBI7nZVoo0hCs6b0kAwcKuX+1/kLXNfgKVoIyU?=
 =?iso-8859-1?Q?QrZT44zwh13L9V6G0NHj4C/1U0gq/UlLEu4AWnGO7gt5fUsJCzWQ8gZsY5?=
 =?iso-8859-1?Q?tTk2RHvDnNv1U7e2jyAn1gwFzzHahS+KYjotIvyrtK7bjbrNOskkZXVtiY?=
 =?iso-8859-1?Q?QqxsZojXMaGD6I+xqNFNQUSbxdjwnaHoInDCNrDJLGC9zBekMAbRC//U+E?=
 =?iso-8859-1?Q?SRYBJsZ0XkAW00tAKmJrPTrx/2TNC7NMhcwmoOh3hAcpcgmd/CQSkzjruq?=
 =?iso-8859-1?Q?9T6JVNitvjqk1R9yxfotQ0gZfR8lDjnMSnJCszpIe461w2BAVOmXts9ITQ?=
 =?iso-8859-1?Q?mzpMO+7gkyyt2h5RpKAZsU3sZcJetkQIa5ikJhZX69pLxZJr2mLez9adP5?=
 =?iso-8859-1?Q?XTXvyD+KVnroJJE761XgVwmNcGU4unh2qQsEjJi17DaysRBOhmNt4ivKYr?=
 =?iso-8859-1?Q?hrW5jNo9HW2D/WrTlE3nXoShDtVC9NlYXcsZaRnrEYAFpHBWXKndYcxlJ9?=
 =?iso-8859-1?Q?nzRejU9it5OCnj2F0qP7YhqIKlRPnurHwN+ccbIzOd4pDh/leqRqitS6iC?=
 =?iso-8859-1?Q?0yIiUKsZE5C9yVZqshCt8FNMOAiXQFlznCw7GX9KLd4tnLjs144nTWsPB8?=
 =?iso-8859-1?Q?D8CGHk8uQHlmtpTNox9tDWD9pvWfX5NJnEaZgz6MUwc5BsrP7xsmhRCDA1?=
 =?iso-8859-1?Q?Ui0Km8xbEIBvup8zhfZAwkOZl507kAOptKz7hSU9I/NN6FqkPuoqhWH0pn?=
 =?iso-8859-1?Q?cfgs+vFD9c5a3xPTIez1UROEDXVvX1YlGS0HL1Pi+Qh4TERRRdm4o=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e4bba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR09MB2721.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fffd617-413e-4de0-6de6-08df5b77e623
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:24:22.9715 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR09MB6901
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:24:41 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reword the introduction and fix a typo in the Raspberry Pi board list.=0A=
=0A=
Signed-off-by: Murat Timar <murattimar@hotmail.com>=0A=
---=0A=
 doc/board/broadcom/raspberrypi.rst | 4 ++--=0A=
 1 file changed, 2 insertions(+), 2 deletions(-)=0A=
=0A=
diff --git a/doc/board/broadcom/raspberrypi.rst b/doc/board/broadcom/raspbe=
rrypi.rst=0A=
index 1d00b38b..d242f13f 100644=0A=
--- a/doc/board/broadcom/raspberrypi.rst=0A=
+++ b/doc/board/broadcom/raspberrypi.rst=0A=
@@ -8,12 +8,12 @@ About this=0A=
 ----------=0A=
 =0A=
 This document describes the information about Raspberry Pi boards=0A=
-and it's usage steps.=0A=
+and how to use them.=0A=
 =0A=
 Raspberry Pi boards=0A=
 -------------------=0A=
 =0A=
-List of the supported Rasbperry Pi boards and the corresponding defconfig =
files:=0A=
+List of the supported Raspberry Pi boards and the corresponding defconfig =
files:=0A=
 =0A=
 32 bit=0A=
 ^^^^^^=0A=
-- =0A=
2.43.0=0A=
=0A=
