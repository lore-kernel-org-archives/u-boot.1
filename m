Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE79606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZgRWCytN;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KCIcwD/1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 41A2240644;
	Tue, 22 Dec 2026 05:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkgD7QtbcJPc; Tue, 22 Dec 2026 05:58:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3434940655
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797919122;
	b=FyVjdYB4p1qIjDmZ7VF34g832+gVtWIIi36hgZNjT6nnkWM253tW+oqKn2qTP+m8DxbR
	 0ONVnnjtNaBfRWPqX1detCNzD4y7fFGg0vurJglt3drnAYFQNhwxiiZpmcdNMSdUVjJxF
	 IFh3guSskrMu18TpMDpF3ljm/Mk23Xk6MAWwdmVjandNnH0IxHLVJ/OnbyoMp6i6l+spH
	 TJaxdb1jSq3ob1FhGbjRfp5nnjJfztNpohwuXmtGzx5YjaIamsJ2nAwWE1jd+BYWNlnU3
	 Ud+r4x3EYKT+14u7HgNfmhL1ZzNoqcuFB64ehr0TXohAebypsCCexSJ85ANCH63aCqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797919122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
	b=h/nqW0mNBwEo8qoM4Q77aKsb/QHwFw4o9BnqMvY4aB//ZI8WD6bwlzpdAVFVVBmLGK6V
	 +EnFsdJ9YCY6rcfr+Kso+u8SGHUsMyYpYiI55jsGfHVyNDXLWhh+FwnRet7CmrBp72jaA
	 WfxGXtWUzkCfAAIy9II6Msx0zXNxJadNIbbArNFS6DcI+TSDeqoXG0N0i63uxj6dhfNVy
	 Z4mXC1toTVGVBCiPWTE80sFhZLqU+937e/jwxNcIY0LjuOkfblBJ8gtXTW7SfbZAI3Nx3
	 wC21ZlAMuazGJS+7DM4hJO1tANJvj92b673hwLriObaMARyY/v5ExurdwUYJEZryqTg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797919122;
	bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZgRWCytNkSss109zmX7DJJ4XnLzgUxDhw6i3xs7hCm1FRwHikBQtnRr1fYYUwWQcb
	 QTZmyFTz6PiAv5oTtJ8HbKLBPLLcC1pJAmyyqhq5tji+na0UvuehKuUefnvarTaXWU
	 /MLGyy3O6u/AIJjEZpGwSRlTj6YedoeSYTtowSJ/KhtmlFw5A8cvzz1Q4Miu+nlvtO
	 x98JgCAbTGUNOX5Fh4Piuqy2oUuwqZxRTr9NA7rh5ZpwKgnP08J2l/OUUlPgx6DoA5
	 1gyCJbm2stX/bfswp+eR4uucXli6ximFoU1gNICK9rpqW1ihgqVvN4vmU6nIDc1NGA
	 zKmDv2RISGmpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3434940655;
	Tue, 22 Dec 2026 05:58:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A568CEC9
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:32:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8B27640114
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:32:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ldJiR99wC_ne for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 02:32:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CB9964007B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=ryan_chen@aspeedtech.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=aspeedtech.com
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com
 header.a=rsa-sha256 header.s=selector1 header.b=KCIcwD/1
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CB9964007B
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:32:33 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 79E5C83EF9; Tue, 22 Dec 2026 03:32:28 +0100 (CET)
Received: from SEYPR02CU001.outbound.protection.outlook.com
 (mail-koreacentralazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c40f::6])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 4AF428056B
 for <u-boot@lists.denx.de>; Tue, 22 Dec 2026 03:32:19 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=aspeedtech.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=ryan_chen@aspeedtech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
 b=KCIcwD/12wG3RmD3EpCO4L8p/NA714NlBjsQmUEwlPPge2SdarGFKC6adAoen+vlsgvng7eoH8OzpyG/ajipnT9qAadK6ntdrkO9UMA4Uu5JxKEZDREPX2JNASGZt5DZ1zn5UvkG4QsBdgZiy8ZCi5wjWpyfKg7Tspxb3lhRt1zkHpqTBVg4HeAfX++BH+faGGhYhQuoJLJ6jFmaR/BNsvIyJxcJL9b4UwcGJloX8qxkkDKvFbmPjUG762yv0bV6vja2jX0QdiLHQXGT3sUQ8jj07l1Yi6Tm+FscwjCRUf/H0St+iIOHhkctJbIhfH9VVWQS0KdNU8GqJKXzDOc4Eg==
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 (2603:1096:301:ca::11) by OSNPR06MB8662.apcprd06.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 02:32:14 +0000
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac]) by PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:32:14 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: "William A. Kennington III" <william@wkennington.com>, ChiaWei Wang
 <chiawei_wang@aspeedtech.com>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
 <andrew@codeconstruct.com.au>, Z-Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, Joe Wang
 <joe_wang@aspeedtech.com>, "u-boot@lists.denx.de" <u-boot@lists.denx.de>,
 "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
Subject: RE: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
Thread-Topic: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
Thread-Index: AQHdkSFRkoCbQfIpV0aRQDgtIB2lKLdoVrgQ
Date: Tue, 22 Dec 2026 02:32:14 +0000
Message-ID: <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
References: <20261221080011.3505787-1-william@wkennington.com>
In-Reply-To: <20261221080011.3505787-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: PUZPR06MB787491:EE_|OSNPR06MB8662:EE_
x-ms-publictraffictype: Email
client-request-id: b3890c6b-2e74-4328-a053-0cd0488a0ee7
request-id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
x-ms-office365-filtering-correlation-id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: Myh8dhj1Fl+n/eom5zKkRoSQLyseMOJ1VM0aBF0SQU2bCxHesPPCl7qVzBf+kHDbEiGHyimpo+ZsE1v2Tfc6KM0ramCAl50CXJYQE0wStzonTixh2aQElwNz/DSirYXdO7R3fDHRuPSmkph8s16MKVUH6FB3lIL4rdO/Y/TJUiMNz2otPFeBYOiDr6EyiplSsQLZGfnBrFNH0CqXxGBf5lv4Flqsly7hQU7R9TLxSFSYndyprhfoXjYKD2uZfbNQBv+h19+iKrnikw0TJ+lCnU7gzZV99OHpeex44fl0WQ/J++xp9DqTg/0Ie8TTHr5Liy2LSSAgeb4mBpZ5pEPJ3/R/CQIeDIgxOwBdNFpBAehImQZt92cd1lvEligcuLSdMAj8EY5Nhlww3KLyPi5VqATBOrQSNIv7ikcGFbM1yVwszNq0tRjaB+2WZk23gLP0ChckMAIiPvzuLAddsSU3oz1qgFhP4AIW2p7HBl8YNTkfuS9PE5jThsfROZraa7c+l59txmsNffXaDkY2SK1Bzdisvus/2Bcgytcb8P+UUzXxxmp6ohSBrROdTJuYFW+KbCY20jC/+bPdZ/3cqoaRj3ojfnX7DaLZKtJrWeaiJDGilN3PB2uW7fa+AOJtoTEXP2q98HPUeOuxPfTsrIuFbNLWOQG2Qeo5ee9VEO0IqlGtt2ZOESqSZ8XsARVSBXhjLm4ZVXxQ2hsQKtsLMsDltDtSqkIsUV7/1o1qSnaGEeo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?AnWvKoQJoH+6de/2exVevtvEBAHNkfgGSr+pWp+mAYRrod5LUKLDEVjDVc4d?=
 =?us-ascii?Q?BNsTaytgd6vnVL24PJIxP6DXyNImpGTiGa4iFS6QpiQ9phAKhMW1ArTYmml/?=
 =?us-ascii?Q?9Lkh6LO/GrJBZPSwi4hEE1MKVGWBzr7x6C08tX3nBiTU+z/daym0HA1Gjm+C?=
 =?us-ascii?Q?fQ+fiZQUoY7UFG2YmT9V/Ydx/L8Iwve0EajZk44f4Xtt0nD6HgEvVjuuwoMd?=
 =?us-ascii?Q?iB+QHzlVoD4EUPuWxYbrCHVLRq97rgVGkFl2FT18i8kU343ZJTcWSpJegexF?=
 =?us-ascii?Q?ijXitknWuTQNo7CqmaejA1BAPEnElUzIFRvDLjtFOA+cZXkUBxoemHty1KGT?=
 =?us-ascii?Q?F+tqnwM/SmcOnkuPZTkMQCeae67AERc5ARxyq9ggaUnYw6MJ0HIZ9cM3zfMV?=
 =?us-ascii?Q?nXobcJ1yk9yH7QIkdHkolJAsVDWnzxkVaMOnmUlgTSBhwq2bs1RR3WqygEAl?=
 =?us-ascii?Q?UnfdizFCvJNZeZTkcliTLuC3Yxt9zq5GvRySXi5QrIBUNMKH/iyPAKaHAp/q?=
 =?us-ascii?Q?Eeh0P7f7GcflIJiqSiw19LIkLEsCQQUot2T9Y2iGinKr0EVHGEuu+jzToMhj?=
 =?us-ascii?Q?429nJG70lOTA38a14u+7Z9eAj6vrtlLobywlb4pe3oTjbll5O2azmm+OgHHw?=
 =?us-ascii?Q?W+T1O/Bf+8dJ6C4kd9Kcwz0JPZ2qpJnEgv0UkcM1THxN9ZU2RFiGi43oBgSH?=
 =?us-ascii?Q?ThDEBw0o9JeXkFbJZxIFBVafAWeFs3fQP6lwbjPrhRmGYsLXPyZ7qhgcUK5C?=
 =?us-ascii?Q?hTPkscj028bBjJLBNj8SP+PLtm56SjDHhWAnx3dIh2SHHT7EkzuVCS8YbGeE?=
 =?us-ascii?Q?i9jrNm1eltvayzK2IIAVpvL0jeECeLc9uvOJ5p1dHbQaiS1aUJX+JMOxtBcL?=
 =?us-ascii?Q?dPCnzjHqpBNM/oESWnO/wHTrCEzYlCEYeMW+N0J8PvZ5M0tZfpyujYBErUrS?=
 =?us-ascii?Q?M8dJn997WPI+x1ZBBcWQRxd7YeUewN4AjTasv7LhS9qRVhxdsS6hDCgiqzaV?=
 =?us-ascii?Q?2IgohcUglBhKrJ9zkOt1Z0McwvPOTqTjjI1cal2f86gCd8bH7/TwZ8cyM87D?=
 =?us-ascii?Q?6Yec4DGto1kLlwwTtSYMM6O913I+EvnjRtsjnvP2/OSSdHQRiTIbcIZ1fna7?=
 =?us-ascii?Q?cgH8UaF/dFvtHMDnv9CioWnhaFowZ6V+c7XwnfFoQ9+yWj06vpw4Uk8BG4hQ?=
 =?us-ascii?Q?8xoByzrASc/i9ukjU523j4rwJmBlCtwQhCozQYiM0WphYII+bu8Ey2Yqk/31?=
 =?us-ascii?Q?3VtTh6hrEjudKgxQfR5TT/09pdnIeEhJsCHohCEA61YvZZWLbAwJWdsHGyNq?=
 =?us-ascii?Q?d+W0TbROlHO/U7OhTcQU4y4uYRetDJ3PtRClqTgZmnSoOrpbSutIoRe2Bn/H?=
 =?us-ascii?Q?90IHnTkaJiPR9caQtwOTaQdl0ziGhQ/N+yAzxAvMw7SyDKKhuQ61mLtZaEa7?=
 =?us-ascii?Q?ns8ccLunx6/tJG2V5uKNLr4odjgZu3Q3V2dsHS+Jjpj8OvcH00DPeJEzVvog?=
 =?us-ascii?Q?aY7bD5nvz+v/MaVzYlzie/wIsPCKNNHtFL4zYttHjHDex9kONcTg1/OsJaey?=
 =?us-ascii?Q?+cn5Dv97T9iT0z4qyDPFblwAa2Ehv6nWD1FBIwmpTW0qHhlDJnFo8mbPaf4g?=
 =?us-ascii?Q?CX5dagI5zAYFm3hs02Zvt0i8P3AluNBVM9lniKsKCNR+Z3kuTbUpZH6hrqP4?=
 =?us-ascii?Q?94Ja7LLRc0vmBsvgYMU836nckRJlPU+ujHmEzt8k4yGI2y2IBN+p8mnzHceS?=
 =?us-ascii?Q?bmxM/1F3nQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PUZPR06MB787491.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:32:14.7368 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C+I38uqGeUJXj8vHWzNzPbxfpq3UC8p/9N2h0zvupff82tjuvUDDYexzIokJoe9/QpOUc1P/6wGzU+YkzGEOlvcg9Gqw0P0+XpxfkJlRxl4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8662
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Tue, 22 Dec 2026 05:58:32 +0000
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

> Subject: Plans to upstream remaining AST2600 fixes from
> AspeedTech-BMC/u-boot?
>=20
> Hi Chia-Wei, Ryan, Joel, and Andrew,
>=20
> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
> drivers are already upstream, but a few early init and SDRAM deltas are s=
till
> only in the SDK tree:
>=20
> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>    - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>      HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>      eMMC check before FMC50[1]).
>    - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>      9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M
> reset
>      on AC power-on, A3 UART1 routing, debug path disable, vault key
>      write protection, and USB port B device mode/PHY clock).
>=20
> 2. drivers/ram/aspeed/sdram_ast2600.c:
>    - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>      (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>      req_high_pri_ctrl, and regs->config).
>    - DT-based ECC configuration from e971d16ae7 and fc48a99735.
>=20
> Are there plans to upstream any of these to mainline U-Boot? If not, woul=
d you
> be open to us helping upstream the fixes (either new patches for the
> SCU_HWSTRAP1 bug or forwarding existing SDK commits with original
> authorship and Signed-off-by preserved)?

Hi William,

Thanks for identifying the remaining gaps between the ASPEED SDK and mainli=
ne U-Boot.

We welcome your help in upstreaming these AST2600 fixes.
Please feel free to submit the RFC patches, preserving the original authors=
hip and Signed-off-by where applicable.

We can help review and clarify hardware-specific changes.

Thanks for your contributions.

Best regards,
Ryan
>=20
> Thanks,
> William
