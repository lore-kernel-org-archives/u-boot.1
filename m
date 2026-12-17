Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5745A606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B+Rzt4Q7;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qEiRvowU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0432660F6C;
	Thu, 17 Dec 2026 17:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S65KLGdTfBnA; Thu, 17 Dec 2026 17:56:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4EE3F60F56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797530192;
	b=Hs5VExmEhnlTQ1nNbgtiwpgrc3oyyFkYLWnT5kwNHdUxTBj5y76dKM8m/EgE3VtTGxeY
	 k9beSEFN2Vkg98bI7RwGsyeDsT/6nI3UKrdRIvapck85v5tkksLc10soeM75xTSEtYz+u
	 VSA3bEmSG669pBlajBV7CbQkL82+WJvlFIWuEHlB5h7LCKyNV8KQzHa4+lv7NB5F9aTaf
	 y/RxqvzuYXVA0l2IlQzqtbySoqr7d164RsbuejOCkESqZp1ylh+TxNtDn1Q6CbexMdh4W
	 OB8Wz12N+4SOs++WR87RTCQof/FhshbsdFrDpdjKnZLqAFn3DGyCpxxPoFwq2/roJTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797530192;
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
	bh=WMMCtOzpLfWskHxTg0a7XHWtAuEg1Cu3IFBoYuGCp8c=;
	b=sYOC7+J8ZQMWK2mVw1FfanLW4FB2NfghmkFDaSwwmVS/avwVEHGiUXdvIEFR6SQjjF6N
	 s3frgbNFR4paOBD5lK8/CBohSO1XvLnKlozKlKv+BaxAmzAHD6FETco5QidaQXU17M9CH
	 xad9Q/s8OlC1PzmH9yVey61qOH7tcAdT72QsAqjwoMs6j7eb+sMOvDXXceNdimrBi6Ek7
	 OxrCTpNaRYVvl+8xB8+AlF3gUtORnEETL17Wp3baXibjfaI6jtMmKQcQUvJm3VGust8QE
	 xAseQFCOblouL7PkWOg41RIHEHIRubwQy8D1L9iUwjkEyS8KihieRPourGijuy3Xf3g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797530192;
	bh=WMMCtOzpLfWskHxTg0a7XHWtAuEg1Cu3IFBoYuGCp8c=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=B+Rzt4Q7ATtpHuNKYKPzqQdZ9GZ4JNbJI4TPBYp53ZVtVGImWLfCdO5iQ55atIyc2
	 GDzO245JTY5NCVHUdWjwjCXxvY49MWkQyzgrxGBQABD7Ik1S34Q8HXMjoBRW031hQZ
	 bbEvX9s0jmqyOquND1KkM6ytDHybs/S919/6B7l5xBTHCi3YTXnC5ajDP1KsJq328l
	 eYeyIJ9SEx2//g4VBO1UCVErD5VrPXcRc8Ww7MXfXWQFUs1ooPpVugq0CDNGsGDayF
	 hK9nxahtCwiA0jFI3SWXRWKMwbPt0LOs2RRxqFNjKn9bYKA0ul7w+ujgtm3N+ZCLHv
	 9IX58ofT2UriQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EE3F60F56;
	Thu, 17 Dec 2026 17:56:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B07FF3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:14:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 30C4F40CB3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:14:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CLCvT_e0jFif for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:14:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 507C14020B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d201::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d201::3;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=murattimar@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=qEiRvowU
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazolkn190130003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 507C14020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WMMCtOzpLfWskHxTg0a7XHWtAuEg1Cu3IFBoYuGCp8c=;
 b=qEiRvowU3oXOV2w7T3FAWDjaSOBigbPRDOwJvQCad7TWqdInOpiyg/JOXHt0qMZndwSASaw99B8VmNB+g0Ii6LS8q1IDqnSdao6sh2jMX1adWWBNVXLTcJpRN5+xQrffsqbXc6uNPpdxpaRY64MvEg2tMWYTzMIUtw5AIyNl7WcqfIV9mZx/Rz0alCVhbDJHLqL/oqFc3t1xunINudIvlMBa2rx6xjkFB+VfV0xghPMk5M4hGqYiY50HSiATepTsT2DN10ysAAYSvL4pkRhqw03npp4yIKU1KOrBWnI9wx6QVEiybYY6usRiKtq98QQrEujxGdsnQMOeAMavBnhxiw==
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com (2603:10a6:208:124::20)
 by WA4PR09MB353497.eurprd09.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 17:14:30 +0000
Received: from AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606]) by AM0PR09MB2721.eurprd09.prod.outlook.com
 ([fe80::1f5a:4a89:b74f:5606%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 17:14:30 +0000
From: murat timar <murattimar@hotmail.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>
Subject: [PATCH] dm: usb: Set usb_started only when a controller is active
Thread-Topic: [PATCH] dm: usb: Set usb_started only when a controller is active
Thread-Index: AQHdjkoTfVwd1pGdQ0CyCsrRX2Ke8Q==
Date: Thu, 17 Dec 2026 17:14:30 +0000
Message-ID: <20261217171428.69234-1-murattimar@hotmail.com>
Accept-Language: en-US, tr-TR
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: AM0PR09MB2721:EE_|WA4PR09MB353497:EE_
x-ms-publictraffictype: Email
client-request-id: da7bc991-3852-4943-8a8b-6ac3df0abe95
request-id: 3ae8a507-416a-4acf-4c2c-08df5c613677
x-ms-office365-filtering-correlation-id: 3ae8a507-416a-4acf-4c2c-08df5c613677
x-microsoft-antispam: BCL:0;
 ARA:14566002|31061999003|19110799012|38102599003|41001999006|8060799015|15080799012|8062599012|25010399006|24021099003|4140399003|440099028|3412199025|102099032|40105399003|52005399003;
x-microsoft-antispam-message-info: =?iso-8859-1?Q?L3lX1ftzfw+RSAnN097LAjuG4CwaXQp1e7SfCasdJAXkV/u3ZSP/47v40K?=
 =?iso-8859-1?Q?OIFNtky9fj5BuDHheHCFzUScp/3sOG6JWq66H/Exa4zCAM4vz7ABtQCpd9?=
 =?iso-8859-1?Q?liLxZKNmwjA8jgFd+RGGUVXkFj8x36RMJbord4xNIaO9xNjFb0ZgFi7Quw?=
 =?iso-8859-1?Q?IOAWpnz4eXiTxWvo0bzL5yM//uv4VfeOcwODct7Xl+IwoKM9RUgiI4mZ/R?=
 =?iso-8859-1?Q?cfqgXuZbE67E5Gl8B/jc5ALHyKC+m4ptEWsiM8m7ij7lVEVwUVo/g7X/hu?=
 =?iso-8859-1?Q?GlFRhyyLjCNI/tBn2GGy0O0d7I2jmjKLwMq0QwwOZHvfwyNggPPIxexDmQ?=
 =?iso-8859-1?Q?WflFH3so7iwVPxbkh6IsIxwJDL2d66gg+OPocC4aYs42UkVDzTDZhl8spE?=
 =?iso-8859-1?Q?1No/+/4veaV4G1P/6KGeS1aH2pYftlHVOEDH4uYKPOFxm3If9G85A6w5Ug?=
 =?iso-8859-1?Q?PiVvjnL8oUHq4dMhJnHm2n1Az9U7Steik4u1tGifB7Xc13a/CXnOdQbPXp?=
 =?iso-8859-1?Q?1zd/1S2dI1H00AV/09gzu4vcOQNb49hBkfEdBh7DEpk+h1lpFgrXb8mli6?=
 =?iso-8859-1?Q?KFJLk+0LUzQWDeoakyyoWu+GeLiA82lL5D2AqMgK/PSkjeSPmd/wp5GSSj?=
 =?iso-8859-1?Q?0rAkup1OJ5EmyZLPhb9lJuPUmwcFC35JtlutFx26CLm6J44l4aSsDSvw8r?=
 =?iso-8859-1?Q?9YZNPe/1+GclC8HY0e34hFU6JBUw0fYPhleSWSnoZYKzHpa4+wwysirEDM?=
 =?iso-8859-1?Q?7GPlEW3qfnWa7RH+vbg/uEfYp8kPFf3vv8/kuN4mYZEu6pA7zVzNZqC6Ef?=
 =?iso-8859-1?Q?zuZpLRM9FE9kanIRdXe3Q0rteoB/aXqaxExuxT+aqoXmSX0c+/3sCRgyx8?=
 =?iso-8859-1?Q?WLj3UmdeAzzgmgx8I+VAXUTH2YmbRYLe05HIawItb4IdtVnoKZxG+Masfd?=
 =?iso-8859-1?Q?dSH+Qwo3gjTF9puN4YWCdIV7fiHjeQC7En5GCR86XITwCn7zOhND3uLGCx?=
 =?iso-8859-1?Q?sIKfOiqgi9qL1Bqs+SJQJTGW5yIbPJiAvNsXX3?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?NWKwmQOfS7vrCriYn4cKEqssNXxsqfaOoaSLfPNdFBuA2+WnXQEWYyPQRv?=
 =?iso-8859-1?Q?BW9YTOHnfFfeQXT0FnjbJ08fXkMMGu6F9G0cP/iVniTWwWrMOeSgTJnz6T?=
 =?iso-8859-1?Q?JZM3TwUslb/7oei1VCUx/PZdozyXeXru0RTA/vCOUEnpGdMtQ4knxJqrsI?=
 =?iso-8859-1?Q?mmNFS2WXHNg6Bpq1yufWov1oS9/DPyk/mftWeLQ6y48oAk/97Ean0EmlUd?=
 =?iso-8859-1?Q?orYImzpjpyNuoZwPhHR0mg2NcEoibn5aRjOxFRwXHu4t34we3+0yhU0dub?=
 =?iso-8859-1?Q?lM3A3Xo8Yght+ZoFMYV80HeI0oBA1F4LiNzN1q36v6ZamxOQ9saZa4xUwl?=
 =?iso-8859-1?Q?e6klYc/Apgc/0crwwXtjYkGVm0T6dIGZScdPXn+0sZFMWOgIg70BoskxEY?=
 =?iso-8859-1?Q?+KGOA3skg6zPXdDS8SHsFKb13Irqugpyyt0xsoqWH66t1HX/lfWl2zNHaB?=
 =?iso-8859-1?Q?TfgsqKnS2njLsXcpBjN04OmiqGvB3BerzpkYh7WzZZ6Jb2H+VR6ffO40MQ?=
 =?iso-8859-1?Q?9efQFyeiifItH+4xlhNaNOqhfe9JtIQDnOsbt+GfPUyPZc+kAzkJxn94wq?=
 =?iso-8859-1?Q?73C/k0zqZfaTD37dqT6GrxYBAS6mqivOt+E/+qJT81Qh6j5B5xnyrmyjqt?=
 =?iso-8859-1?Q?IX42NnBidZ384hC7s1+b30QIsT0Acs0oLYXwHYlLxnk1xyzmbqIdD6rhL+?=
 =?iso-8859-1?Q?58w+BbYbOAoQjVfJ8fP9NCXnrHFSFOLVcRfWB5TFMub2Q3D1oImG6EMTj3?=
 =?iso-8859-1?Q?1M4Hxx/1A7wfMuwYa2/96cSz57HifDxFpSNFJx+W0qNQ3ouYkTGrzwU9tj?=
 =?iso-8859-1?Q?BfTwvCUMgORwYLkAKyVYU7wy/8nUsfPAPAM36IdLHTwmJGUbzc1Ubyi1vE?=
 =?iso-8859-1?Q?DwEKb7p02GMfdqFyhEMSRB/23Y3D8jv0HyLZvEwC1e/xCv+jolYv9AAQ8Q?=
 =?iso-8859-1?Q?bpceKDQYPy5tU2j1wtEjVKNe4XHLXrftOiZ0ZVewMD5q9UxTEVLzt9g38a?=
 =?iso-8859-1?Q?ZWjY9M7oO1SlLLGl7n0S/KHdkmFf47LGbDlFynCAUN5f/GbOzrMickoaF6?=
 =?iso-8859-1?Q?FiKtk2jjGxB2pPlpbZmRGmNFIxzWHL+ZKNCp6SC35c+s47F4q5SrOXPSti?=
 =?iso-8859-1?Q?GxC829DsPzS5uwFzA6iBY+zD5BN0GJLKRbOKjOnMJ22QE417EK/K5/MbeD?=
 =?iso-8859-1?Q?Smm7kD9G7jyiDwEBm2O9mQaJvTxQ+Pri/CudGJqbbMHSJQHs9op7oPq5Gw?=
 =?iso-8859-1?Q?6x74cF+kuADKTp5ax/bFgFde2zjlJ7DzNRmc98nINmIB0g6gRkDSsZHO1Z?=
 =?iso-8859-1?Q?gElUNgfobRjtaeAdkThucQiibHAA1L0GaD0481UNuu3DiGYhmP6D4aY0MO?=
 =?iso-8859-1?Q?mm3ZohiWPdmcbgKcnHG0D5oxtCDExiJPxJAUJ/sDOtVwFuiGSwigTTV0t8?=
 =?iso-8859-1?Q?E9oO1Li1lK8uVkAI?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-e4bba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM0PR09MB2721.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ae8a507-416a-4acf-4c2c-08df5c613677
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 17:14:30.5009 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR09MB353497
X-Mailman-Approved-At: Thu, 17 Dec 2026 17:56:31 +0000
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

usb_init() sets usb_started before checking for active controllers.=0A=
If none are active, it prints "No USB controllers found" but returns=0A=
success. A subsequent 'usb start' skips initialization.=0A=
=0A=
Set usb_started when counting an active controller. This restores=0A=
the -ENOENT return value when no controller is active and allows=0A=
a later 'usb start' to retry.=0A=
=0A=
On QEMU raspi4b with no active controller, 'usb tree' now reports=0A=
that USB is stopped. With DWC2 active, it still lists the root hub.=0A=
=0A=
Fixes: 4634346e3eb8 ("dm: usb: move bus initialization into new static func=
tion usb_init_bus()")=0A=
Signed-off-by: Murat Timar <murattimar@hotmail.com>=0A=
---=0A=
 drivers/usb/host/usb-uclass.c | 3 +--=0A=
 1 file changed, 1 insertion(+), 2 deletions(-)=0A=
=0A=
diff --git a/drivers/usb/host/usb-uclass.c b/drivers/usb/host/usb-uclass.c=
=0A=
index 1c74d6fd..3ae7a324 100644=0A=
--- a/drivers/usb/host/usb-uclass.c=0A=
+++ b/drivers/usb/host/usb-uclass.c=0A=
@@ -412,8 +412,6 @@ int usb_init(void)=0A=
 	if (CONFIG_IS_ENABLED(UTHREAD))=0A=
 		run_threads();=0A=
 =0A=
-	usb_started =3D true;=0A=
-=0A=
 	/*=0A=
 	 * lowlevel init done, now scan the bus for devices i.e. search HUBs=0A=
 	 * and configure them, first scan primary controllers.=0A=
@@ -423,6 +421,7 @@ int usb_init(void)=0A=
 			continue;=0A=
 =0A=
 		controllers_initialized++;=0A=
+		usb_started =3D true;=0A=
 =0A=
 		priv =3D dev_get_uclass_priv(bus);=0A=
 		if (!priv->companion)=0A=
-- =0A=
2.43.0=0A=
=0A=
