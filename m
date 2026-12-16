Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90950606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UXjv3P62;
	dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=V+z6Em7F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 68A4860EA4;
	Wed, 16 Dec 2026 11:31:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L44KsMl4QaPS; Wed, 16 Dec 2026 11:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 459E460E8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420696;
	b=JepwNvi54hn/p0Dg9vlM1NLsPVrwAjGbVynB/xTY0ItYi603R8nF3PsQvNQf2yNOO0iU
	 PBMBjTxz4+D5UkUd0cg3/PPOkzhAMnFuUg13zeSbDOESsarE0gW1GIF1lxM8ZeFObQXV7
	 /Iaq5PZbijxuBqPiyMvJq54vEFlGrQCif3sM+RVnbuMQCyrzfc2qv5mh80eZmX+7IFJhT
	 /9XgA9I4BaRKwZfhHqnB4PAjfY/VNg71GHUFcMgsjj4C3uA4FjmVMZOcrm+qKCiglkxAX
	 RlkmE5VbejI0AasTSIOBhSKouWye9R1ZUGb8MSSL+yQdfRzO/8CXfUSZ1XWDta1orWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IhDZsiZ2noHELW6SJ05IEhNdAXamozycP7XSdT83qLI=;
	b=pTzx+z1PyrTuAwXvzImcpOyEdMyhYcKkSUt9WwncAEjfvZFN+DsaIbFjK0a+H2bitNW5
	 72HFqDD2cgCxxNhcUkYNHrnCLDHHWQPNnenzU3HHLf6xSqy5Fdy8QHkLw4KK3fyfsdfx2
	 E4glE571CU9PkH/zZv2Oj03IRXPJnOPbeTBELrBypVsCYTdq/P7tp9oP5/96hOcuLxFGK
	 mcifTfIdPlZvry1CjO8GJ+xtfRZwE53TSKVMGMlZli1dbZVksra/W8O1whB1xsj6SJwmS
	 aYgwYfb7VMYwLc149WXnyqJXK5+lNtmUy87GZTLttkupa8Dtb7iOJi+n43Wq5HKkj7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420696;
	bh=IhDZsiZ2noHELW6SJ05IEhNdAXamozycP7XSdT83qLI=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UXjv3P62hVCDxevYQplHIoZewFBNwKa4x3zgA7fHdlpHFZ0pFojsj7JdiBdiw6LtC
	 7Wht7jITubwjn9tasWyZXk/zb+Dr25jCWrSho+bwB+MtWFNo44bOPtQ5GGDAW+Fw9Q
	 b35pDyd7lsOg4xTkP/QDXceH1LJrDSec8iK57nFA81Mr/YLC+V39DuQFxzpEdTxekH
	 J3qs/qEHqN0gixvAEBWiZLM7WK8e+qrS3xY9aC8uxZy8+MxneVjxYiKKVuWBqYmYYl
	 a/Dwrf5viIyurGtpxVQelxPIQ7v9cz+9qpOeAS6rdBlNQIzJApT6Yk1PxN+zkSbYud
	 lLaBzdtYKvowg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 459E460E8A;
	Wed, 16 Dec 2026 11:31:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 88D2F1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 704D08137D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R1zsAbwqU94z for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:21:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42AE5813F5
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c206::4"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c206::4;
 helo=cwxp265cu010.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=V+z6Em7F
Received: from CWXP265CU010.outbound.protection.outlook.com
 (mail-ukwestazlp170120004.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c206::4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42AE5813F5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IhDZsiZ2noHELW6SJ05IEhNdAXamozycP7XSdT83qLI=;
 b=V+z6Em7FY8YX+yJ3m3fW6XHdzgYbKVGL5nzblg9vbt9OKWdZChmzax5VpcldyOd6fIaaixg7Sj63WV9O251dKVUfjQweH/12PCM/1ca0Le3SxOAGSNYsh6Aa4+cvQ5xCpRaNu10d4nMadAamptIu7gHQu/6gCeSoAG8Hl3dbTx8=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by LOBP123MB9024.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:4be::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:21:41 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:21:41 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: David Korczynski <David@Adalogics.com>, Adam Korczynski
 <Adam@Adalogics.com>, Security-cvd <security-cvd@anthropic.com>,
 "trini@konsulko.com" <trini@konsulko.com>
Subject: u-boot: LZO decoder double-wraps its own bounds check, heap overflow
 (ANT-2026-ZGV4ZHCM)
Thread-Topic: u-boot: LZO decoder double-wraps its own bounds check, heap
 overflow (ANT-2026-ZGV4ZHCM)
Thread-Index: AQHdjT62OU741NxkhEO/1RF0LQQ8ZQ==
Date: Wed, 16 Dec 2026 09:21:41 +0000
Message-ID: <LNXP123MB2075A131B3A236FD71D0844CB95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|LOBP123MB9024:EE_
x-ms-office365-filtering-correlation-id: 3029a4c2-f320-435a-5a3b-08df5b55fea9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|6049299003|376014|18002099003|38070700021|10067099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261022075727099003|261022113327099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|6133799003|56012099006|5023799004|4053099003|8096899003|3023799007;
x-microsoft-antispam-message-info: bT+oL1br0MiF4qJdgP4rwPq1RfUht2X4NZnak2re8LnstdztzgASBPZcPKyDj68t70R01cuSTKft1XYT7zKso4h1G3pdxC1cx89HmZh8kG6BxObr1m1nPFbW+xrlEKY2BeSjSDu5FQKcWx8F6A0ONThJF1yJ0mW89foxG96TImALagC7Z9lbrmYlgV6Xxg3ADXCKFBBgvquF5vFD/HPOk4mswLiE7aanguXCcNtb+FtErr+sFFG4InWt7Fo1abdha27CS1CYMBwIkwNTMerAbxqyIDoTgxzAn/fxfBJPP6rWrs/Lo/eCtq9utfHctTP9MUxgVUQZ6BC1ZEEwfjdKhX0BRwNFRbgGak08ey9yRESiBYjTqJ7BE7YkGkjwhy2Q0C3xsCm/N65GDyMiuP2yaagraSd1w/I851toEO1BMK3z0x5pJdGmCb0Cfpm6JgsmFA7Csj5UUiT0PQ5BrpOEph5eDTV5VZF0VvaVPfRL3WOnP0T6rfIU1P3WnK0fhb5rkZbRVqY6cWfaJULFjXSXHdcES2GzGNflU+5Zm2KrGwD/lRCJssVEQL+yA8DjllYzErwjCHAB8RxQjHqx3s/bShGUSRf7nJr1rBdhP70T8OoeFGrSllG1LL+caJaNCgnv
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(6049299003)(376014)(18002099003)(38070700021)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(6133799003)(56012099006)(5023799004)(4053099003)(8096899003)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?8LSiGKoIcWBFHJgiiKxx6XZeXTjbKD1jbL5pd9V102I/rHTH6D0/IqnK?=
 =?Windows-1252?Q?mfe+gsrjErZoBL2z2FuwEgo1dQB6iXh4UZTHNOQKSjovmvIvZ30xn8AH?=
 =?Windows-1252?Q?YVf1SZqBLtX+So0CigXR+dM6oJC/tIaioELESfWnHcAVZ51qocLxTn/Y?=
 =?Windows-1252?Q?z8D9/aN3fVIHHD/RJkQ7cxCahhpejyYCCP4CCJOBuclzKhBKm+hhVW5Z?=
 =?Windows-1252?Q?iaPkM0HBF/tygyEncIEKZ+8qkEy3tjByRSnrwRezifCqHuUGgJoFPDdT?=
 =?Windows-1252?Q?ecUVrsl14scxKnKUsyA8YqK2q0rte7bFAFoHkNLX2yjU2VoyLQ7QQ1F/?=
 =?Windows-1252?Q?IDPkFbjxBuddPFTsm41PBD5jrs69mncVX8xvDrw0BzUTn2j7yFrPQDLE?=
 =?Windows-1252?Q?ntv165+NdePpJF/6knrfVG1/5e3p7iAzNObQAvLgE+/hxbw6ofjsbB4G?=
 =?Windows-1252?Q?0aqfq3KTaS1qk6c0Be0crzVtrf0MhW6VgdRMbqApzHZt3+2fIgdZ8esJ?=
 =?Windows-1252?Q?4zhORElSItGcq22bAKu9q1z9wxomfH35etxDy94xlTAFYsqKhfyC9nKI?=
 =?Windows-1252?Q?ldPkKP+Lt3yjMmCQpkpfPdule6mprpIlLvYYfAmVMokVRMuER96bwqi/?=
 =?Windows-1252?Q?3bz0s4xFwVxypm28IQrtxu/JRlVo9PuSqJuy1026s7WzPrRE6K4qAqYY?=
 =?Windows-1252?Q?NCnoLJqF0RdVqUzEGzWhinso/t6d4QZTp0D+/N/nhHMmumMEwhaKhLen?=
 =?Windows-1252?Q?gY0Ej85b8awMgQA2iMmTEQ7N/gSEt9LfEdzdZzDvmi7LrwSWRIquL2ZE?=
 =?Windows-1252?Q?AC6V3RgVuOcUW9cZLwrw+EmKe8VYg7OTLZOEuyvJQzjrhx7vCYouTRRS?=
 =?Windows-1252?Q?lsWzUw8fsacb75VjJPVDGm5mC53y2rzkYTzrr0pxPBdg9fDOPc69oIhi?=
 =?Windows-1252?Q?8OdjkttxiHGyQS0snV9avsYUDRCFUR4U7k8719sU6BM3gB0vvUQZLELK?=
 =?Windows-1252?Q?8uNkpM+36vw40c9c0p/PYZM16YwxrWf6YCG/+2sbwC84LPcYOqY3hKuG?=
 =?Windows-1252?Q?kH/73uZQBqrOuXLgnGLWkiZL8uCB/S6IGusWcoEYMofFxGshsfiX7GSB?=
 =?Windows-1252?Q?0UfWdK35Evr/BhkQyZNC8aXfdHg0/Nt2aJ2FKrDl1KTSB8cCmPtrg30q?=
 =?Windows-1252?Q?368vGHBYnvGKFqb6JMKn3+prmHHaCRDWGADkb+Zx4YMMdypOEsUEUzbl?=
 =?Windows-1252?Q?k7AoA5iaY48vaEDNE1j+6v2a1a3LqeOV/EPnzRsFuFUNRuNNJ1BTX9KR?=
 =?Windows-1252?Q?UUU/d63rIrXSpfHoaTlPIhf7MHli78BqKAuf62ENmtR7735rJRikjEMv?=
 =?Windows-1252?Q?Gibu85Q6+NHh/sOr5oM0xSN0i9/pMMkii7+KTDPM4kCAFI4BuIo+Qu+e?=
 =?Windows-1252?Q?okY8kBObJNuerNOqu7J8CkDTAYFBFqakok3v05OfDFzaE68vEcJ0tkSp?=
 =?Windows-1252?Q?4+aVvY87QRyOP0bpiHqPaJVDG214QxNbQoVecRCxUSgMwaUe4jkcmEOS?=
 =?Windows-1252?Q?jTzs8HRmIUBSFLV2Ub74gFbJGWAwhCZGzy5XgbhP+qrlWJlKQOn3x4oH?=
 =?Windows-1252?Q?lLjwEa/t93dUOeCIaOe221papS6Qs9RWF+5p2fRX/o7BQhqcmvwdtOLN?=
 =?Windows-1252?Q?9ewlkj0P/tGs3xlNUaI690ExF3ZTHbIQpxp/p4rD5uHBfPmRD8Zv5+5A?=
 =?Windows-1252?Q?DD5GJx4q40XvtLcI5KjPg2otzyDQkbQHHRKTD++OgvhtFEH2lItMKKQ4?=
 =?Windows-1252?Q?uU9h/Ygq3i1hxApRLDPf/l/EYuIhYqwR7o/kQd8WLjqg4WLg/QJVa7ph?=
 =?Windows-1252?Q?LlVCKQ8pdmG7ZyUD7GaHSdq4oCgYIQU5a/DqvDKxQADh2oBalSwJVRHg?=
 =?Windows-1252?Q?KbETF025?=
x-ms-exchange-antispam-messagedata-1: /RwK8gu4KcW7jA==
Content-Type: multipart/mixed;
 boundary="_004_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3029a4c2-f320-435a-5a3b-08df5b55fea9
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:21:41.2250 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F/2J30emN9nxzYnd3dkrDnrq8pIbnpXxXs0awdSd142yML58NKt7jxEsC364ZiobTr8FjXwhD+B3uG181AIIZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOBP123MB9024
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	LOCALPART_IN_SUBJECT,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,ZIPFILE autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_
Content-Type: multipart/alternative;
	boundary="_000_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_"

--_000_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hello,

I want to report a heap buffer overflow in `lib/lzo/lzo1x_decompress.c`: an=
 attacker-supplied LZO stream makes the literal-run length accumulator `t` =
wrap on 32-bit targets, and the bounds check that is supposed to catch this=
 wraps a second time and passes.

A self-contained reproducer is attached (`ANT-2026-ZGV4ZHCM-e2e.zip`); it b=
uilds the real, unmodified `lzo1x_decompress.c` from your repository (pinne=
d at commit `496cb67596cf83a0c75a9ccf138c6fb4069c730f`) and demonstrates th=
e issue in one command.

This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.

## Summary

`t` is a `size_t`. The guard meant to stop the literal copy loop overrunnin=
g the output buffer is `if (HAVE_OP(t + 3, op_end, op)) goto output_overrun=
;`, immediately followed by a copy loop that runs on `t` itself. The `+ 3` =
is evaluated inside the macro argument, so it wraps independently of `t`: a=
 zero-run that drives `t` to `0xFFFFFFFE` makes `t + 3` wrap a *second* tim=
e to `1`. `HAVE_OP(1)` trivially passes, and the copy loop then runs with `=
t =3D 0xFFFFFFFE`, writing far past the buffer. The CVE-2014-4607 `MAX_255_=
COUNT` iteration cap, which would stop the accumulator before this point, w=
as never backported to this fork. The same shape recurs at the `t>=3D32` an=
d `t>=3D16` match-length sites.

## Location

- Literal zero-run + guard + copy loop: [`lib/lzo/lzo1x_decompress.c` L173-=
L206](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb=
4069c730f/lib/lzo/lzo1x_decompress.c#L173-L206) (guard at L181, overflowing=
 `COPY4` at L192).
- `t>=3D32` match zero-run: [L245-L251](https://github.com/u-boot/u-boot/bl=
ob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L245=
-L251), sharing guard [L294](https://github.com/u-boot/u-boot/blob/496cb675=
96cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L294).
- `t>=3D16` match zero-run: [L264-L270](https://github.com/u-boot/u-boot/bl=
ob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L264=
-L270), same guard.

## Root Cause

```c
while (*ip =3D=3D 0) {        /* attacker-controlled zero-run, no iteration=
 cap */
        t +=3D 255;          /* 32-bit size_t accumulator on 32-bit targets=
 */
        ip++;
}
t +=3D 15 + *ip++;

if (HAVE_OP(t + 3, op_end, op))   /* "+3" wraps a SECOND time once t has wr=
apped */
        goto output_overrun;
do {
        COPY4(op, ip);     /* runs on the huge wrapped t, not the checked v=
alue */
        op +=3D 4; ip +=3D 4; t -=3D 4;
} while (t >=3D 4);
```

Nothing bounds the number of accumulation iterations, only remaining input.=
 Once `t` reaches `0xFFFFFFFE`, the extra `+3` inside the guard's argument =
overflows a second time down to `1`, so the check validates the wrong numbe=
r and the copy loop then runs on the real, huge `t`.

## Impact

The primitive is a large, attacker-length, attacker-content heap write past=
 the output buffer, which on bare-metal U-Boot (no MMU, ASLR or stack canar=
ies) corrupts adjacent allocator metadata or code. I have not driven this t=
o end-to-end code execution or a secure-boot bypass myself; it is the natur=
al consequence of an uncontrolled heap overwrite on this kind of target, bu=
t remains undemonstrated by me. I leave the final severity to you.

## Reachability / Scope

The LZO stream is attacker-supplied, pre-authentication input: legacy `uIma=
ge` with `IH_COMP_LZO` is CRC-checked only, and LZO-compressed extents in B=
TRFS/SquashFS/UBIFS are read before any signature check. I did not drive th=
e full boot path (uImage parsing, filesystem extent extraction) end to end;=
 my reproducer calls `lzo1x_decompress_safe()` directly, the function all o=
f those callers funnel into.

This needs a 32-bit `size_t`; 64-bit builds cannot reach the wrap, and U-Bo=
ot targets are overwhelmingly 32-bit. Reproduced at `496cb67596cf83a0c75a9c=
cf138c6fb4069c730f`; current `main` has moved to `b7a17dff7bd4f8d0eb11c44f9=
7a404660fd8efb3`, but `lzo1x_decompress.c` and `lzodefs.h` are byte-identic=
al between the two and `MAX_255_COUNT` is still absent, so this is live on =
current `main`.

## Validated Evidence

32-bit (`-m32`) AddressSanitizer build of the real, unmodified upstream `lz=
o1x_decompress.c`, calling `lzo1x_decompress_safe()` directly:

```console
=3D=3D=3D TEST 1: benign control stream (must succeed, no ASan) =3D=3D=3D
return =3D 0 (LZO_E_OK), out_len =3D 12
output =3D "Hello, LZO! "
CONTROL: OK (decompressor is wired up correctly)

=3D=3D=3D TEST 2: literal zero-run wrap to 0xFFFFFFFE (CVE-2014-4607) =3D=
=3D=3D
sizeof(size_t)                   =3D 4 bytes (32-bit)
N (zero bytes)                   =3D 16843008
terminator                       =3D 0xEF (239)
full-width accumulated length    =3D 4294967294 (0xfffffffe)
wrapped t      (size_t)          =3D 0xfffffffe
wrapped t + 3  (macro argument)  =3D 0x1  <-- HAVE_OP(this) passes
output buffer capacity           =3D 256 bytes
=3D=3D11=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0xf4=
503e80 at pc 0x63eb7977 bp 0xff8c3398 sp 0xff8c3388
WRITE of size 4 at 0xf4503e80 thread T0
    #0 0x63eb7976 in memcpy /usr/include/bits/string_fortified.h:29
    #1 0x63eb7976 in lzo1x_decompress_safe /src/u-boot/lib/lzo/lzo1x_decomp=
ress.c:192
0xf4503e80 is located 0 bytes after 256-byte region [0xf4503d80,0xf4503e80)
SUMMARY: AddressSanitizer: heap-buffer-overflow /usr/include/bits/string_fo=
rtified.h:29 in memcpy
```

The benign control stream decodes to `"Hello, LZO!"` cleanly with no ASan r=
eport, ruling out a harness artifact: the decompressor is correctly wired u=
p and only the crafted zero-run triggers the overflow.

## Reproducer (attached: `ANT-2026-ZGV4ZHCM-e2e.zip`)

```console
unzip ANT-2026-ZGV4ZHCM-e2e.zip && cd ANT-2026-ZGV4ZHCM
docker build -t ant-2026-zgv4zhcm reproducer/
docker run --rm ant-2026-zgv4zhcm
```

The container clones u-boot, checks out the pinned commit, and compiles the=
 real, unmodified `lib/lzo/lzo1x_decompress.c` as a 32-bit ELF with GCC's A=
ddressSanitizer (`gcc-13 -m32 -fsanitize=3Daddress`; clang's i386 ASan runt=
ime is unavailable on `ubuntu:24.04` =97 the wrap is a property of the `-m3=
2` ABI, not the compiler). `reproducer/harness.c` builds both input streams=
 and calls `lzo1x_decompress_safe()` directly; `reproducer/shim/` only supp=
lies standard kernel-style type/endian headers so the upstream file compile=
s standalone, and contains no decompressor logic itself.

## Credit, Disclosure and OSS Scanner

Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics.

This disclosure follows Anthropic's coordinated vulnerability disclosure po=
licy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-da=
y).

OSS Scanner is a service by Anthropic to scan open-source repositories for =
security vulnerabilities. Projects that join will receive thorough, periodi=
c security scans by our strongest models at no cost. Maintainers receive bu=
g reports including reproducers and proposed patches, triaged according to =
a threat model they specify.

Enrolling is self-serve, all a maintainer needs to do is open a PR at githu=
b.com/anthropics/oss-scanner.

red.anthropic.com/oss-scanner

Kind regards,
Stephan
ADA Logics Ltd is registered in England. No: 11624074.
Registered office: 266 Banbury Road, Post Box 292,
OX2 7DL, Oxford, Oxfordshire , United Kingdom

--_000_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hello,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
I want to report a heap buffer overflow in `lib/lzo/lzo1x_decompress.c`: an=
 attacker-supplied LZO stream makes the literal-run length accumulator `t` =
wrap on 32-bit targets, and the bounds check that is supposed to catch this=
 wraps a second time and passes.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A self-contained reproducer is attached (`ANT-2026-ZGV4ZHCM-e2e.zip`); it b=
uilds the real, unmodified `lzo1x_decompress.c` from your repository (pinne=
d at commit `496cb67596cf83a0c75a9ccf138c6fb4069c730f`) and demonstrates th=
e issue in one command.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Summary</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
`t` is a `size_t`. The guard meant to stop the literal copy loop overrunnin=
g the output buffer is `if (HAVE_OP(t + 3, op_end, op)) goto output_overrun=
;`, immediately followed by a copy loop that runs on `t` itself. The `+ 3` =
is evaluated inside the macro argument,
 so it wraps independently of `t`: a zero-run that drives `t` to `0xFFFFFFF=
E` makes `t + 3` wrap a *second* time to `1`. `HAVE_OP(1)` trivially passes=
, and the copy loop then runs with `t =3D 0xFFFFFFFE`, writing far past the=
 buffer. The CVE-2014-4607 `MAX_255_COUNT`
 iteration cap, which would stop the accumulator before this point, was nev=
er backported to this fork. The same shape recurs at the `t&gt;=3D32` and `=
t&gt;=3D16` match-length sites.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Location</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- Literal zero-run + guard + copy loop: [`lib/lzo/lzo1x_decompress.c` L173-=
L206](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb=
4069c730f/lib/lzo/lzo1x_decompress.c#L173-L206) (guard at L181, overflowing=
 `COPY4` at L192).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `t&gt;=3D32` match zero-run: [L245-L251](https://github.com/u-boot/u-boot=
/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L=
245-L251), sharing guard [L294](https://github.com/u-boot/u-boot/blob/496cb=
67596cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L294).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `t&gt;=3D16` match zero-run: [L264-L270](https://github.com/u-boot/u-boot=
/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/lib/lzo/lzo1x_decompress.c#L=
264-L270), same guard.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Root Cause</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```c</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
while (*ip =3D=3D 0) { &nbsp; &nbsp; &nbsp; &nbsp;/* attacker-controlled ze=
ro-run, no iteration cap */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; t +=3D 255; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/=
* 32-bit size_t accumulator on 32-bit targets */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; ip++;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
}</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
t +=3D 15 + *ip++;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
if (HAVE_OP(t + 3, op_end, op)) &nbsp; /* &quot;+3&quot; wraps a SECOND tim=
e once t has wrapped */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; goto output_overrun;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
do {</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; COPY4(op, ip); &nbsp; &nbsp; /* runs on the hug=
e wrapped t, not the checked value */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; op +=3D 4; ip +=3D 4; t -=3D 4;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
} while (t &gt;=3D 4);</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Nothing bounds the number of accumulation iterations, only remaining input.=
 Once `t` reaches `0xFFFFFFFE`, the extra `+3` inside the guard's argument =
overflows a second time down to `1`, so the check validates the wrong numbe=
r and the copy loop then runs on
 the real, huge `t`.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Impact</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The primitive is a large, attacker-length, attacker-content heap write past=
 the output buffer, which on bare-metal U-Boot (no MMU, ASLR or stack canar=
ies) corrupts adjacent allocator metadata or code. I have not driven this t=
o end-to-end code execution or a
 secure-boot bypass myself; it is the natural consequence of an uncontrolle=
d heap overwrite on this kind of target, but remains undemonstrated by me. =
I leave the final severity to you.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reachability / Scope</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The LZO stream is attacker-supplied, pre-authentication input: legacy `uIma=
ge` with `IH_COMP_LZO` is CRC-checked only, and LZO-compressed extents in B=
TRFS/SquashFS/UBIFS are read before any signature check. I did not drive th=
e full boot path (uImage parsing,
 filesystem extent extraction) end to end; my reproducer calls `lzo1x_decom=
press_safe()` directly, the function all of those callers funnel into.</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This needs a 32-bit `size_t`; 64-bit builds cannot reach the wrap, and U-Bo=
ot targets are overwhelmingly 32-bit. Reproduced at `496cb67596cf83a0c75a9c=
cf138c6fb4069c730f`; current `main` has moved to `b7a17dff7bd4f8d0eb11c44f9=
7a404660fd8efb3`, but `lzo1x_decompress.c`
 and `lzodefs.h` are byte-identical between the two and `MAX_255_COUNT` is =
still absent, so this is live on current `main`.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Validated Evidence</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
32-bit (`-m32`) AddressSanitizer build of the real, unmodified upstream `lz=
o1x_decompress.c`, calling `lzo1x_decompress_safe()` directly:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D=3D TEST 1: benign control stream (must succeed, no ASan) =3D=3D=3D</=
div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
return =3D 0 (LZO_E_OK), out_len =3D 12</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
output =3D &quot;Hello, LZO! &quot;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
CONTROL: OK (decompressor is wired up correctly)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D=3D TEST 2: literal zero-run wrap to 0xFFFFFFFE (CVE-2014-4607) =3D=
=3D=3D</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
sizeof(size_t) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; =3D 4 bytes (32-bit)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
N (zero bytes) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; =3D 16843008</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
terminator &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; =3D 0xEF (239)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
full-width accumulated length &nbsp; &nbsp;=3D 4294967294 (0xfffffffe)</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
wrapped t &nbsp; &nbsp; &nbsp;(size_t) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
=3D 0xfffffffe</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
wrapped t + 3 &nbsp;(macro argument) &nbsp;=3D 0x1 &nbsp;&lt;-- HAVE_OP(thi=
s) passes</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
output buffer capacity &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =3D 256 bytes</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D11=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0xf4=
503e80 at pc 0x63eb7977 bp 0xff8c3398 sp 0xff8c3388</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
WRITE of size 4 at 0xf4503e80 thread T0</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #0 0x63eb7976 in memcpy /usr/include/bits/string_fortified.h:=
29</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #1 0x63eb7976 in lzo1x_decompress_safe /src/u-boot/lib/lzo/lz=
o1x_decompress.c:192</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
0xf4503e80 is located 0 bytes after 256-byte region [0xf4503d80,0xf4503e80)=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
SUMMARY: AddressSanitizer: heap-buffer-overflow /usr/include/bits/string_fo=
rtified.h:29 in memcpy</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The benign control stream decodes to `&quot;Hello, LZO!&quot;` cleanly with=
 no ASan report, ruling out a harness artifact: the decompressor is correct=
ly wired up and only the crafted zero-run triggers the overflow.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reproducer (attached: `ANT-2026-ZGV4ZHCM-e2e.zip`)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
unzip ANT-2026-ZGV4ZHCM-e2e.zip &amp;&amp; cd ANT-2026-ZGV4ZHCM</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker build -t ant-2026-zgv4zhcm reproducer/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker run --rm ant-2026-zgv4zhcm</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The container clones u-boot, checks out the pinned commit, and compiles the=
 real, unmodified `lib/lzo/lzo1x_decompress.c` as a 32-bit ELF with GCC's A=
ddressSanitizer (`gcc-13 -m32 -fsanitize=3Daddress`; clang's i386 ASan runt=
ime is unavailable on `ubuntu:24.04`
 =97 the wrap is a property of the `-m32` ABI, not the compiler). `reproduc=
er/harness.c` builds both input streams and calls `lzo1x_decompress_safe()`=
 directly; `reproducer/shim/` only supplies standard kernel-style type/endi=
an headers so the upstream file compiles
 standalone, and contains no decompressor logic itself.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Credit, Disclosure and OSS Scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This disclosure follows Anthropic's coordinated vulnerability disclosure po=
licy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-da=
y).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
OSS Scanner is a service by Anthropic to scan open-source repositories for =
security vulnerabilities. Projects that join will receive thorough, periodi=
c security scans by our strongest models at no cost. Maintainers receive bu=
g reports including reproducers
 and proposed patches, triaged according to a threat model they specify.</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Enrolling is self-serve, all a maintainer needs to do is open a PR at githu=
b.com/anthropics/oss-scanner.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
red.anthropic.com/oss-scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Kind regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Stephan</div>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN"><span style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial; WIDTH: 483px; PADDING-BOTTOM: 20px=
; PADDING-TOP: 20px; font-size: 10px; color: gray" valign=3D"top" colspan=
=3D"2">ADA Logics Ltd is registered in England.
 No: 11624074.<br>
Registered office: 266 Banbury Road, Post Box 292, <br>
OX2 7DL, Oxford, Oxfordshire , United Kingdom</span>
</body>
</html>

--_000_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_--

--_004_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_
Content-Type: application/x-zip-compressed; name="ANT-2026-ZGV4ZHCM-e2e.zip"
Content-Description: ANT-2026-ZGV4ZHCM-e2e.zip
Content-Disposition: attachment; filename="ANT-2026-ZGV4ZHCM-e2e.zip";
	size=8186; creation-date="Wed, 16 Dec 2026 09:21:34 GMT";
	modification-date="Wed, 16 Dec 2026 09:21:37 GMT"
Content-Transfer-Encoding: base64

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
ZHOv8fzAnB7wTzbrl7d50LlTc2L1d4Xlkem91ETOBukrrtgvUEsDBBQAAAAIAAAAIQCObSFDcAEA
AH8CAAAxAAAAQU5ULTIwMjYtWkdWNFpIQ00vcmVwcm9kdWNlci9zaGltL2FzbS91bmFsaWduZWQu
aHWST0sjQRDFz86nKBCWmZBk9mxWQVRWwWQPureFptNdmSnsqR76n2YXv7vdQ9DI4rGrXr33o7ra
GayJaZAGIktDHaNeSKXQe/A9DWfgg2QtnQaWgRIukDVJ/lCDsVK3PliHFcwgkYQBBzXu5zCa6CH0
CFtsDUKPZkTnl3BlnUMV5tAhoyMFo6OBirtfFf0etIXNr8fiF2xU/WRikLvQF7g4RCNzILSwtZG1
X6ge1VMm6bJZLqCDgD4ss0FbndIuV3YgHm7v1uLyYS1+by7v735ubq7FbXWaW8T4VZdYmagRfhji
+NKG/Yh+2V8cNXxwxN3nmvRDu90HtC6jlNZ7TIdBvK+uHoNr4E91IgS+BGRPloWo/4EQJcju8mM2
iRoQaXXYa10nSxpmzTeR5lAryz7AoTSJ5+Dpb56uRWqa1TT52nwgjPEYIUmTP+rAkdf+RXiCcyja
5j+KQ+RnjoyWjjAmjld47imfQf29wJQz2lVvUEsDBBQAAAAIAAAAIQDvZCOt3AAAAFcBAAAwAAAA
QU5ULTIwMjYtWkdWNFpIQ00vcmVwcm9kdWNlci9zaGltL2xpbnV4L2tlcm5lbC5obY5Ba4NAEIXv
/ooHXmIO2h9QCjkIkRpTDIUmpYi4s3XouiuOlrS/vitNkwZymjfv8b6ZZIkNW+5qgw8aLJm4hbTc
QbsBY0uQsbaqNs4S8sMWihrX9QOJ+LytfUMkDrDE0+A+WZFgW+R7rMpyta922SGFr6OfjBGwPdEG
hfGrJ4lRuGuice/czLwkCFlbRRrVbp1tqjwrnl+qx7Qs0rxaB6FP2L90O2TbmEkR7g3b6Zj83mof
/gUyKk+YvfOdy8tn+sVaHCMshL/J6VkmOGm/vN69RVEQklWsg7/5A1BLAwQUAAAACAAAACEAnHHW
DYEAAAClAAAAMAAAAEFOVC0yMDI2LVpHVjRaSENNL3JlcHJvZHVjZXIvc2hpbS9saW51eC9zdHJp
bmcuaHXNsQrCMBRG4T1P8UMX7ZDsIq42oB2sgluoyU1zIU0kjYhvb0cXpzN8w1EthsDzDj6X91gc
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
CPHA/ciopgYdNUGoAiEjDVYt1dXJE0kp8mY7QP07IsR6sz/BCwfiLVrcYtrWK6aLIiW9w3uA+JY8
vI9RTcVbmKQgwn/w0PjAtzDUsvp8mOBFTeY03RfGIzHAhc5ws1U9DIvpGi3qHB4gs7A9Dh6/my/w
pvfemP11vpyatmMchwi5GGYPry0coirDM3ff+A9QSwECFAMUAAAACAAAACEA0CyZUjcGAAD2DAAA
JwAAAAAAAAAAAAAApAEAAAAAQU5ULTIwMjYtWkdWNFpIQ00vcmVwcm9kdWNlci9Eb2NrZXJmaWxl
UEsBAhQDFAAAAAgAAAAhALygXQBPCQAAvxYAACYAAAAAAAAAAAAAAKQBfAYAAEFOVC0yMDI2LVpH
VjRaSENNL3JlcHJvZHVjZXIvaGFybmVzcy5jUEsBAhQDFAAAAAgAAAAhAG+UkCuWAQAA8AMAADEA
AAAAAAAAAAAAAKQBDxAAAEFOVC0yMDI2LVpHVjRaSENNL3JlcHJvZHVjZXIvc2hpbS9hc20vYnl0
ZW9yZGVyLmhQSwECFAMUAAAACAAAACEAjm0hQ3ABAAB/AgAAMQAAAAAAAAAAAAAApAH0EQAAQU5U
LTIwMjYtWkdWNFpIQ00vcmVwcm9kdWNlci9zaGltL2FzbS91bmFsaWduZWQuaFBLAQIUAxQAAAAI
AAAAIQDvZCOt3AAAAFcBAAAwAAAAAAAAAAAAAACkAbMTAABBTlQtMjAyNi1aR1Y0WkhDTS9yZXBy
b2R1Y2VyL3NoaW0vbGludXgva2VybmVsLmhQSwECFAMUAAAACAAAACEAnHHWDYEAAAClAAAAMAAA
AAAAAAAAAAAApAHdFAAAQU5ULTIwMjYtWkdWNFpIQ00vcmVwcm9kdWNlci9zaGltL2xpbnV4L3N0
cmluZy5oUEsBAhQDFAAAAAgAAAAhAKc8tCf0AAAAyQEAAC8AAAAAAAAAAAAAAKQBrBUAAEFOVC0y
MDI2LVpHVjRaSENNL3JlcHJvZHVjZXIvc2hpbS9saW51eC90eXBlcy5oUEsBAhQDFAAAAAgAAAAh
APfSk8LdBQAAbg8AACcAAAAAAAAAAAAAAKQB7RYAAEFOVC0yMDI2LVpHVjRaSENNL3JlcHJvZHVj
ZXJfb3V0cHV0LnR4dFBLBQYAAAAACAAIANUCAAAPHQAAAAA=

--_004_LNXP123MB2075A131B3A236FD71D0844CB95E2LNXP123MB2075GBRP_--
