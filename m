Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C08606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 13:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=F9BjCwP1;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=iGIz2ie+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BA919608F3;
	Tue, 22 Dec 2026 13:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pkaZmyQlWvXX; Tue, 22 Dec 2026 13:57:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B03F1608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947858;
	b=bnsQ6lO0V37cpU0g+EREpTZ1mGl9KTNIU4dQABrf638LpvYo5GI/7s12pN4hyWYFknAc
	 OMQzGNLasGln1qpikB5Y1/Cv0JR4NjBZ6ov95rlVM1k7KALDPkO9DDDSE6DYTQGPCzASH
	 DfkyWB+Gfl0SPXQxeRKpFhsQNuWB8xGotIQMjguumUTmt2U1YQJhVL8Dht6LK1kK6mXZM
	 +CvVTmfZFVNksrXVGFtjUa53rQV+5RgJb8DyuJWLAJ7gRzxLQXonOjjvPg1p1riIjPpc8
	 xqIJ2/gLrDQwlQo85jSZnDtiHtb8PVc5RWQ/Fb6i1/osRK7wi/YsVfeJjeq3VjbV/jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
	b=kFUcEXJwjXNDbJjpUG5qCUE6b+Z3G3OocPtBzOg0zVEKAjlb6Yy7+TaOUyVnbFaWWhcv
	 Sp3YzSMEa0qh3S1tDXPyEPwEjkR1EOwBikgFxly6XJ/pMJudNciWdnVUFoj/K4uvXJ/xn
	 RZHNaklf8G4hHPc6+vU/EPopZayzH6FjIKyIctO2F6UaT3zIp8ic3MZ+mE5LA+tTEiMSS
	 Yxypz3BdMdhFZmjKLV57R8l9JdvH9AoU0wF3DZbd8w27cEL58kdwa5C0TO0pXngHSwIlD
	 ur2LGxVhqTTdP8JxvN3NMovpvKP/pT2AgmX5+JOmfsRkUBEyLvSh365MKjNyQV9y/CA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797947858;
	bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F9BjCwP1/zk2Q1/OmKTXNydQcnRIYRzt2lR/KYB4HMWrfqUoygLWfQZxGjobwnLpx
	 Z/jv/OO8whGP0UxnjgZv/Z6ef+b9f3x6uB8SRL5sOBCM8uJWD76kGQ/y7lpP6pDEJS
	 91bTXn1ZUqcpbSTQMwtThRoCD9AMVThYwaMSTHVMC4ofhwDprvaJBwIzfy1Tph0TOU
	 D2cPE7imMDMMKNOgUUCPCNzwxPYm7g5vzXQml+FzWAZ5ir9u7uUjaf1Qd9CNoxNcfe
	 YST5sRH96j/XpJv8bF7Q52OJ2YNX6CWdwqeslDXk+iN1nxKA+4cLM4q8EneaQr6p9G
	 9aoO/1jlMirhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B03F1608E0;
	Tue, 22 Dec 2026 13:57:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F04433DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D639A80D9F
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rmRS5G590XHx for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:43:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A722680B49
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=jjliu0@nuvoton.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=nuvoton.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=nuvoton.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256
 header.s=selector1 header.b=iGIz2ie+
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A722680B49
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:43:31 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id DB68783EF9; Tue, 22 Dec 2026 08:43:28 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazlp170120003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c406::3])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 3B06C8056B
 for <u-boot@lists.denx.de>; Tue, 22 Dec 2026 08:43:19 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=nuvoton.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=JJLIU0@nuvoton.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
 b=iGIz2ie+d/Z4cHT5VOAFlZj1VRuGhRcjLdB3ZRyHpYk8rtEAw47U4dDFmAvasuBxnuRy22lAjPl0YDoNt9Q8/cA9mk03yROHeX1C8gufTYLhEIlag87lR5r9g4pMtzS1MQoCWzk7up0Q+PTBhC1hpvohJ/PJFvbtVu1ovnSaIFsFoFtSrO87HIkGVZXu/mKlvT/P7OEvLaOe6/Fxx9uncSRwEfSFZrSCInMfwqUz5AYMRfiSjsDnim3PATPzzIIKoz0G7OCPGjgDE5AuHHc0HAq1FVwdkZFMjPq7v0qYWDDH+TQBR1L4TB6xZB36p6tMrCbIh5WCLX0xu198q4DQLQ==
Received: from SEYPR03MB7315.apcprd03.prod.outlook.com (2603:1096:101:122::12)
 by SEYPR03MB6903.apcprd03.prod.outlook.com with HTTP via P2P;
 Tue, 22 Dec 2026 07:43:14 +0000
Received: from SEYPR03MB7315.apcprd03.prod.outlook.com
 ([fe80::ead3:28a1:ea98:8ac0]) by SEYPR03MB7315.apcprd03.prod.outlook.com
 ([fe80::ead3:28a1:ea98:8ac0%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:43:14 +0000
From: "JJLIU0@nuvoton.com" <JJLIU0@nuvoton.com>
To: "William A. Kennington III" <william@wkennington.com>, "YSCHU@nuvoton.com"
 <YSCHU@nuvoton.com>
CC: Tomer Maimon <tmaimon77@gmail.com>, "u-boot@lists.denx.de"
 <u-boot@lists.denx.de>, "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
Subject: RE: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Thread-Topic: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Thread-Index: AQHdkSFTEGlYe/Dld0681c4PW+rVOLdoqrWg
Date: Tue, 22 Dec 2026 07:43:14 +0000
Message-ID: <SEYPR03MB73150BC3F3F293648C1B5E318258A@SEYPR03MB7315.apcprd03.prod.outlook.com>
References: <20261221080009.3505412-1-william@wkennington.com>
In-Reply-To: <20261221080009.3505412-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-ms-traffictypediagnostic: SEYPR03MB7315:EE_|SEYPR03MB6903:EE_
x-ms-publictraffictype: Email
client-request-id: 364b3c01-106b-4229-8ee2-1bb53f8b1fe5
request-id: 249f098a-0301-478a-cfbe-08df5fff3c93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: NfOumGXu9CJyXeIk8T8//s2CYOqyLhK6RGcStLmlkHZ0BHTfc6M9tN7xw6WgMo2S6T5J74uioejeHX2x4GuDnSO4aRPr3a3tuCNrfK9E1Bk/CmHCUPELx2R+yZcLBLWbVQti6jLxTpqOXXmlUeZXs8qrfAd60ORFwy96HclCyOx0EqjD5a7KvH/kZOMTZEOUJBM5Tyffvwxj81+VtF95cx0pkxyzRHPTl/ymvIkKrB56izVxIXS7gUrSKvRQzOIa1WfEAMg+nPPSwWJ3dGGp37IUXTGPa0awVS9EjBZjUtef9LoHfjPLq+FkQCSeYwEHQY7bBttksVyE+dFMhKlTQXZi0qXVg8bEsbYJ1NwUK0tqLV8tKLeaM5Cdpo5CAm0Nu6Ab+S6hnLPXzCH3EaX9LCdXCqqNA0bAxXcpczgAnDLTB6pO+YMjp0eKAUdywOX9e43YptcohNde5YPhl6PW3EkeeA2OZmpiK29yhr+WZ0YPFCG72OD3dhmNCLYi5RzOSj088V8QPcQLO+hGDGcHq5vNprmqU/qD2m2RToHOLkk6rBMorRLLwbc5Jdge5QKJMCtkAlHJXLPg+TGAtREHVPBVqPbMstxF0NZHeF1NvvHLxG6ZAQXfs2p76YBckThDYHwzcwXCWZoibcgokyj3OnO5c1/fWAEn3V59twEItyM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Gkq/HsPEFyLLZJ3fpbnlZwIq9BJzLxBbEf0aoWFzXZrjnWcrBECOdufAy0dI?=
 =?us-ascii?Q?FP2o/7YZs+ZidZgI14G1+xSu3Tt0mk36UagHKNoMdFoyuk5Z/CxX+hojAihc?=
 =?us-ascii?Q?Nv3gXyPKLHMEY9fPeYBwfFoKr4AB51eXOFirBpUoHbc21d1dK0sQ1Br4Z8ZG?=
 =?us-ascii?Q?gCcW673X2JpQTzF9QQDEvaJ01BLV872SIDQH6Fa8e3LWtmmAUfR8FqnL4FzI?=
 =?us-ascii?Q?2obySB+d1QbGIOSiMU5ni2e8/0I+j7/p2frnD4bMkZ/h0KEVUo4wqGk56Z9T?=
 =?us-ascii?Q?+i99HVLTtKOaQPUID1jNfaLYBG/s5VW/qgZcO8kNT/WgiSLkJ1BNdeX3FkDf?=
 =?us-ascii?Q?GEoYB53H+YHJjmwfzbwTr5SxAWshCGTRWvjqL346P+8WY40ETCUtuOj1q037?=
 =?us-ascii?Q?jPdimxI+ojf4xJN6Y8ibxhxznoBGqyob61Ox7+OCduJlbaNmbtb0T4orJI6J?=
 =?us-ascii?Q?5wmCWl/OGUhDG55tBtpj4qBxin5VAix5IAr01zFEssZgtfVYl2O/1giPC6x1?=
 =?us-ascii?Q?AATdNXI33Yr9r3MHv2FiLur11hC9zt0L7mDzHl/ojAL7W6MzsAokzRNCv1Yr?=
 =?us-ascii?Q?bAh3koW2NjXas/GAef/YRf72kKPeHf4WFhcISf7vtn1Y1qYVU2skJaGuvmBN?=
 =?us-ascii?Q?1F8XEVcGAAnGEPco7FOhcLqIBNctgATlbwrqaiXevmTd/4uibBZEeNiNVAxH?=
 =?us-ascii?Q?rjD6gCihPqIgDarAArsS1sCTZCQeLs/sJIuINcK4o6JrPSONxRmBaLKFKy3z?=
 =?us-ascii?Q?EmST1ScAue4FydH0sfD83f/ka4+o4TtEX7GPbbwoQN/w0xoOos/Tx0LxnsrO?=
 =?us-ascii?Q?6vX81prIKlJ1cZ8xX1lCGm0G24IGr/WZjxejB3LSLJibX0UlhsI+rl+osvXQ?=
 =?us-ascii?Q?Ndv6LPmX8p4kaEe8tKZ8HjVxMBL5WBzD9owWDWH7b2qzkgJ5wgSUjIja88Up?=
 =?us-ascii?Q?ReNVOxbHx6Ll98tjFrDSBqT7Cu6Hhe2dZVL+P9M3DGhJ0+qMhlztrEpLU+yI?=
 =?us-ascii?Q?6o0B3Va93jwUtnn6n+/LtqIQ3TBqyM1IbJBthcHNMCpM7fTOOWaFjpCRuDxm?=
 =?us-ascii?Q?5EZaIDa+T0HJVfeO7QdqN7y0b0abOGLRG4Hopnj5mRfv2pzC5Kz4SFdMgc8l?=
 =?us-ascii?Q?Fe+dobLSS8N98PevNkYJDOqaJ2Bpz7JMc1zrg+w3Ci3nRmdCkF8L7awseSIa?=
 =?us-ascii?Q?aN664zV4uOxu6KCArAR9iiwTpBVRrSz59neL/fY7fsWhII3ukGPF8gvAvFr/?=
 =?us-ascii?Q?nE5l+LRLX59Xz3PNYZ3LWefkfn45jKfyWGK/Fw0mUg2FzOU4D3TRHhr8o2Ln?=
 =?us-ascii?Q?+01co6hAsxQ8hSPyYF0676qa7/+kxz5euRkjoI4tHRJOq/umUDQwG7UI8y2J?=
 =?us-ascii?Q?JxzubNT27tdpa0cE3DF/sDhD/gymTGE4OYnT63A62L4RPnec/r/FrISGKIku?=
 =?us-ascii?Q?kFGPc9eCeETylCA3beW8uw0lzBwXLQeXvpos29sbUD2pabtIpaF80y61jOwF?=
 =?us-ascii?Q?EbPZK+1iZVo8UsIXNsJqx9UzmZZlFbb7KFYYeMtC1ca1enHGhyFX+RLbzJC8?=
 =?us-ascii?Q?Z4vWeSAEQOO1aH1OGsgWkiMtrJ+1EK1bcBXpqaPwFVtYdEK56iozHcW8V+fi?=
 =?us-ascii?Q?r5RJqQRzkZvnGap4hTRLuTXmOW40gWa4jVRzIEMZto2bahAM9hlzMc7kX2nu?=
 =?us-ascii?Q?Z0dr4Sd5kw7bx/+XF0G55lvo3eLmyZ1c7Zxb0gd/fj0Xi/lM?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR03MB7315.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 249f098a-0301-478a-cfbe-08df5fff3c93
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 07:43:14.7300 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vII1UekK9ilmzPRegwLD26ePgTQoQ/rtIWo29iwnob63jGPJ07KJs/5UaVj7byiGMk++5Coo9sujkRct6A+I0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6903
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:57:36 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Thanks for reaching out.

I have sent the three commits to the U-Boot list, rebased onto main,
with Stanley's authorship and Signed-off-by kept:

  [PATCH v1 0/3] npcm8xx: Fix SGMII link issues and add A3 chip ID

"Soft reset SGMII PHY" needed a context update because dw_phy_init()
has changed upstream, but the code change itself is the same. Reviews
and Tested-by tags from your NPCM8xx platforms would be very welcome.

For the GFX workaround, we agree that DT is the better fit. Please go
ahead and send a patch to the U-Boot list, and Cc Stanley and me so
we can review it.

Best regards,
Jim





-----Original Message-----
From: William A. Kennington III <william@wkennington.com>
Sent: Monday, December 21, 2026 4:00 PM
To: CS20 YSChu <YSCHU@nuvoton.com>; CS20 JJLiu0 <JJLIU0@nuvoton.com>
Cc: William A. Kennington III <william@wkennington.com>; Tomer Maimon <tmai=
mon77@gmail.com>; u-boot@lists.denx.de; openbmc@lists.ozlabs.org
Subject: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?

CAUTION - External Email: Do not click links or open attachments unless you=
 acknowledge the sender and content.


Hi Stanley, Jim, and Tomer,

We are moving our NPCM7xx and NPCM8xx platforms to upstream U-Boot main and=
 trying to keep our downstream patch set as small as possible.

Do you have plans to upstream these three commits from Nuvoton-Israel/u-boo=
t (npcm-v2026.07), or would you like help sending them upstream with your o=
riginal authorship and Signed-off-by preserved?

- c2a1af8d9adf ("arch: arm: npcm8xx: Add A3 chip ID")
- 3e3eed89232d ("net: designware: Soft reset SGMII PHY on NPCM845")
- c22d01568b0b ("net: designware: Assert GMAC reset on NPCM845")

Separately, we carry a small NPCM8xx board_init() workaround downstream to =
disable the GFX module (setting MDLR bit 3 and skipping PIXCKSEL_GFX setup =
in arbel_evb.c) on systems that do not use BMC graphics. We would prefer co=
nfiguring this via DT so a single U-Boot build works across boards without =
rebuilding, though a Kconfig option would also work if you prefer that (or =
is there another mechanism you already have in mind)?

Thanks,
William
________________________________
________________________________
 The privileged confidential information contained in this email is intende=
d for use only by the addressees as indicated by the original sender of thi=
s email. If you are not the addressee indicated in this email or are not re=
sponsible for delivery of the email to such a person, please kindly reply t=
o the sender indicating this fact and delete all copies of it from your com=
puter and network server immediately. Your cooperation is highly appreciate=
d. It is advised that any unauthorized use of confidential information of N=
uvoton is strictly prohibited; and any information in this email irrelevant=
 to the official business of Nuvoton shall be deemed as neither given nor e=
ndorsed by Nuvoton.
