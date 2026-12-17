Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B99606A324
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 05:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wHgXQWTD;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=ckqvUbAP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA03B60884;
	Thu, 17 Dec 2026 05:53:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sr6hbPlj2e_G; Thu, 17 Dec 2026 05:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C46FC608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797486828;
	b=MlOop8HLTYaCirUq0eS8wnqeIpYuGyp3SMAbfgdKnIN1nZzLXU+dioryI78oYDw3+ids
	 /hfPGqW7Xkb7JZHVfr8xSe2eDcXyKHHd3eoCc2GFmeDgE51k+a/WKmytZW0P1384QwT1H
	 +k96FVM2M6HGgisQXvSm8Y0w7q1O3xjLuMA2pi3S5Du2e3hHDLdqninZunhZ8l4GH0GP7
	 1r3xnZfBLe9Fq4dfVFMaISZpcm7kmg5DkQZTuk7sgBiXm1h8YbavVF7PqZDxzC7KQ1khj
	 cD6EB7vmYVKNSxtVkw2/6e/cq7MxvNNkhEvaUz+W+OCA6jeQubYzX6WQA6ufa9kVjyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797486828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=Bou9je1wvt5dwUf4I0HnqlFeb/T0GFts8zoKOqBoCGY=;
	b=MvfH0NDSA29De+uL2jvrRFRhnfeuQLIj59VVv0Iyyy9E/nJ44dcGTx30cP53JXG7Jc/l
	 hDstqCrPDAeanh/kPYI84YuHMOFRD0tVEmD/d00W95DgyDqXA06B344a130kbDWR1BN8R
	 J+oexERujZWK2MhGxHd2aPBbeh88UX+kW/S5pFx/NIAD4cdcS0OPqa811+8Nkao1NY2Az
	 viW0TcLSbe1iUyiU1n868dmSNm18q0eLSJBYeS0ehjjukScY29hc0DoynbHTPaYks/+KR
	 FV3PTNzl58g+Ny+PiGrHS2V0dIX/T185BZs8+UrMv0xIrAZtQwdH7wJU3kMDrlkyFXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797486828;
	bh=Bou9je1wvt5dwUf4I0HnqlFeb/T0GFts8zoKOqBoCGY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wHgXQWTDcmA0IgpUCplj5JaUt7keIJpYQ7zrWk9X85A27qSQPfpAlBvDladEq2cb9
	 z0dGzVYNbHn6496MJsffUMLp7oQN2Pf+T44NTpsHKWo2/f/H3q5/mZQiDF9iFCGRi7
	 6BuiEwrHRmuPEoo/pWfJ0gH07Cj3bWTvJoJysN1Os3WRy77dBGhZ4qE9dcTz1GzY9j
	 r8+uf1bNDjq88NALDueyXGfQV0f8yZlL0eQZMmTac+wcBeNEBT2EL7RdmM5yrER04Q
	 7Vu4xNCXXNZDYRzECuW8q4n7OBVjVPMo0sCuS0NC768cZJ6At0OG7s27x18Pm9QRKC
	 HzcumKrlhvtgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C46FC608A8;
	Thu, 17 Dec 2026 05:53:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D49D105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:53:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2EAD440D29
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:53:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0JL0n2Am34cB for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 05:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3150540D21
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c101::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c101::7;
 helo=bl0pr03cu003.outbound.protection.outlook.com;
 envelope-from=boon.khai.ng@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=ckqvUbAP
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazlp170120007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c101::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3150540D21
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 05:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bou9je1wvt5dwUf4I0HnqlFeb/T0GFts8zoKOqBoCGY=;
 b=ckqvUbAPOmDxcDvn77Q+9Ver1KyXDvyDihlymXNtiP5p/YV5P9bNv4J/R0JW01DMGq118swnSFbpCtTTHNuwHefKfFqQWIlhdPQEwjTsYRYBK2bc3yGTafCT679LxVEcxj4DQiMev9dxX0TzJ5e86qG4zkwfppQfdS069MDnDa0exnWlaHQ3qeWj9PD2eQx1uEETOKZkoT9DH1V8r3/RfIPlJ10xFD9A8aGMv93NTmLLjmpDKC/mV7fMpFyzMd8xLL8J2UqjEVWEsj/rdwt9QxuyJYkZcEdPEqMfalEr7fyiN8V2EIZ59QsUW/C2GCkfikzLpepxCDRp/Q8ZKwTgBw==
Received: from SA3PR03MB7187.namprd03.prod.outlook.com (2603:10b6:806:2f6::11)
 by DM6PR03MB4971.namprd03.prod.outlook.com (2603:10b6:5:1f2::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 05:53:39 +0000
Received: from SA3PR03MB7187.namprd03.prod.outlook.com
 ([fe80::7000:d55:b39c:2e53]) by SA3PR03MB7187.namprd03.prod.outlook.com
 ([fe80::7000:d55:b39c:2e53%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 05:53:39 +0000
From: Boon Khai Ng <boon.khai.ng@altera.com>
To: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>, U-Boot Mailing
 List <u-boot@lists.u-boot-project.org>
CC: Tom Rini <trini@konsulko.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Neha Malcom Francis <n-francis@ti.com>, Romain
 Gantois <romain.gantois@bootlin.com>, kongchen <3305708832@qq.com>, Johan
 Jonker <jbx6244@gmail.com>, Anshul Dalal <anshuld@ti.com>
Subject: Re: [PATCH] net: phy: add MaxLinear MXL86110/MXL86111 driver
Thread-Topic: [PATCH] net: phy: add MaxLinear MXL86110/MXL86111 driver
Thread-Index: AQHdeuuuAR9jHf+sPkKfY+xPjrzwordBRXchgB+ZaAY=
Date: Thu, 17 Dec 2026 05:53:39 +0000
Message-ID: <SA3PR03MB7187707D5B61B8CF33C12E13B45D2@SA3PR03MB7187.namprd03.prod.outlook.com>
References: <20261123014037.29613-1-alif.zakuan.yuslaimi@altera.com>
 <SA3PR03MB7187C16E12146CF61E20E4DEB4412@SA3PR03MB7187.namprd03.prod.outlook.com>
In-Reply-To: <SA3PR03MB7187C16E12146CF61E20E4DEB4412@SA3PR03MB7187.namprd03.prod.outlook.com>
Accept-Language: en-MY, en-US
Content-Language: en-MY
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Enabled=True;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SiteId=fbd72e03-d4a5-4110-adce-614d51f2077a;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SetDate=2026-12-17T05:53:38.960Z;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Name=Confidential;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_ContentBits=1;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR03MB7187:EE_|DM6PR03MB4971:EE_
x-ms-office365-filtering-correlation-id: b167d09e-4b6d-48f0-233e-08df5c021986
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|261009223027099003|55112099003|38070700021|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: Zjx+0gFkJ+s4CdKJkuaGsSMNbxCQw7/oe7O74p73fVnHFzJHit/v7evRQOko7+O0KQ24TwyTkv4M8vFaqZ/QCSf7nblEjArJwvitGdpqy7Ejg3EsEMVME7TMoaDrTQQL8nd43dNh6BIYuw7ayS/zVpG686EAUI2rp8HAYil17DwpyLHwvcYFXQ9ANLEE7hyzgJKdeiPJdZ2+1Lf3rUSwnThEGK78nusNRGv2QSVPaQ7KpMAIENZ9PJ34wlasWagZ0VHvfxEwEyb5NhoT+B8+fCFP9PBd9Yt6TnAuqcj7fDoWDjoSqwvIdPUtx6l8BBqp62wUixv8T/TrVP53FjyXMjybmkIQw6b/tpUe534s8KEPcYz3rpFCmtkBYHeNRwOr8P/Oi0FgZ7i/HikSvIM1uoEzp6YuVUY96Rim282nqGToYtJyq2lzlBSbIDA/SW1CbhtI/31jMPFiGDO8EqsFCrkdrXT90VUwUHTvz7uKzNhNpm1XzBZLE151NdTXR4gEVKQWAQIDiVIQ9omN2yipTxfzA35nwBx7YKGhbv04Wm4zqmKd03rEtpRlTrUb1AmlQikxWkuENLWcQ8fNnvWik3WO0DE0MoMZ8WKrM1MBjr3suzkPjLXjhSrcwXTF1PtDtKC9B0I5Yn9JSYSEc2N/ZUVZ6Kp6ZNFnh2Osl/vvdQFzqGiIkIb2Tr5H4G0eiM03+VNgAkw0lvywZxLjPPEFJ/cSDSSUmI4AynJGoCM6ktw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR03MB7187.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(55112099003)(38070700021)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?VoFZY6UPGcfvvz4gZ6lpeEYr3B3+yTImo/u1K7d8h1T8eOHc6WtCfabMtq?=
 =?iso-8859-1?Q?bkPEPmKdeYMFtNZIh9qcg/N8yliC0nlZJ0+XBsNv8DDOoUQCZTTVBUT246?=
 =?iso-8859-1?Q?LGksCBDbWzO0mJqcBWBUR6o7+cMmQGZ7W6oc46yCITobSzNrCuMhDo+OyJ?=
 =?iso-8859-1?Q?tXHt7tbX7N3tsMT3Sysp0b6h6SX8L3JJE6iZPePU+7SvADkUCTqimurVZS?=
 =?iso-8859-1?Q?MzroJZKRJzyvMr7+8UgvZzWiUY84e71eJtMlMUeny/O9e5R94X8GtkEcL3?=
 =?iso-8859-1?Q?qRI95peksPUSCJNdrv9pU+oBsjHZrxDYBG0uXJqL3+4GDZtMOomPQJr6E4?=
 =?iso-8859-1?Q?nLMFBLFjEpgVgMXt0EKvvic3avGxYhd+xuf2LZbpyEItDsH+HYPfVao53A?=
 =?iso-8859-1?Q?/Jf91K9kevndWkHKnYbiuGCEnrazcTlLd1hL+KS2T8TYYxwRn3bqddn49c?=
 =?iso-8859-1?Q?tBGSXuXMCWFzFnKiBqRg341BG6r0MgIuLeF2JvAPuOrKMDxZmQ/R5IpB8h?=
 =?iso-8859-1?Q?492Pi+qpKNrb4vhzX9m8Yh5fdvRr3YtOVmtPjo318xvNTKMPnUhOQaroii?=
 =?iso-8859-1?Q?Wvjq1Rps8XuhnSsNtmaxerULz42FN593pITvDu6/chaqEKFk9HjsbWNJNr?=
 =?iso-8859-1?Q?5umGUF218zWKMTvJhsDlSYLarTFlsrU/CqpucCXK4CG6NcRGnbGZ7ebcac?=
 =?iso-8859-1?Q?cGBBxZgaiHPghlzpOzBYMZCO9COhPbTYoqLLDXJQWj/3QWuX7b5z+Idiuc?=
 =?iso-8859-1?Q?N8FBzsmfDlBc95/uTktfS3EQx7+Tkg0Os0MoSv0agEPIvOjv2Ig2GgfyTo?=
 =?iso-8859-1?Q?eBtRF0CojA8qrqC8VTAw96x5d4wigX/lI9mX3wU6qdR9H0ue8jFn/w5in/?=
 =?iso-8859-1?Q?JYBsyXNNRelWOHs+qVTTWLLIvzGhkIsx/EPgSJ8GxHcwyYWFmQI7LufP3p?=
 =?iso-8859-1?Q?j8NHEAx5z1ztpw1oIxG9NQHYXfsZ4BAdMiC7tYgDFU4tl57cpiKFxcYPnu?=
 =?iso-8859-1?Q?ERdPZ4zOQManJ2iQKMGY9RlNDsJ4ueNvZXbqsjjomvT0UwPx2cYfg64UNQ?=
 =?iso-8859-1?Q?pLzQ77a/U91C6GQC79p/iI0OcmMSRTmL2+7infGdMPBKsBM15VgyyV/W9g?=
 =?iso-8859-1?Q?Q/gapDKBLJ+RuV0WRF+XMBElRTlt7ArpfqlL8NRBgUnVBAqYoGfBxKdz0Z?=
 =?iso-8859-1?Q?QnqZSZu+6PSjJ79svXSY977We/ec88hCS8XsCE3eo3JCXg8K0Zow+n5SLj?=
 =?iso-8859-1?Q?RWAKeQzoiAG/R1Y//x21CyLAOf/Bdq3U/nTP00w68gJS3NKJ+kRN/efFD5?=
 =?iso-8859-1?Q?um6i8Og/TgdlTv4YMkS6dIwgNsH2HtAL1eoSPXkcmrP+i+nsBN2B9cePer?=
 =?iso-8859-1?Q?y/0KX8sotj4+H3VqMUoPY2oecGyPaPOLl0OCTZxY6psziCJFBsXgJ1/DiL?=
 =?iso-8859-1?Q?3+DEHoA3haCXENawTYAQm378W4yWuIOyOb2QmAi0gW25t4bmWlOBJmSZEs?=
 =?iso-8859-1?Q?KzMZqCtm69J/zzNjh+r3bdF3gJqKvQ3AHzYS+NFMW+Ti1OqMoUSbKCPXa2?=
 =?iso-8859-1?Q?ntj/T4ViNysYuOr6VwwQJVdG3x1Z5weyBSLubjULUEudAM9W38rvxKwc6v?=
 =?iso-8859-1?Q?jWTUgTEz75ZtsOSJVrLXHGd8Z2cAEqPO/B1kXNVN978vNL+2ICNXCgGkHy?=
 =?iso-8859-1?Q?Q+VYbpW/k8WPufs+EK1nz/hSDExLsBrSRffNn/6P9AQCusF7T5xJ5lsL9D?=
 =?iso-8859-1?Q?JhQ9UTCxkUtVsUsteMamVQWr/l9WtCQEPJUx9rW35IhpHqAT/hHPqU44T1?=
 =?iso-8859-1?Q?4NySWWvh4g=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR03MB7187.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b167d09e-4b6d-48f0-233e-08df5c021986
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 05:53:39.7654 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H8FZS3yEVIWoT3bJNSlxngbqrHgC6spFExV32qH5tRBS1ZvFQlGWvAzxr4/BKZn/Py2Q5loKMhS5y5aC2DhDWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB4971
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Tested-by: Boon Khai Ng <boon.khai.ng@altera.com>=0A=
=0A=
Apologies, I accidentally sent my previous email =0A=
without providing the test setup details.=0A=
=0A=
The driver was tested on an Altera Agilex 3=0A=
https://www.altera.com/products/fpga/agilex-3=0A=
=0A=
board with a daughtercard featuring the =0A=
MaxLinear MXL86111 PHY.=0A=
=0A=
Regards,=0A=
Boon Khai.=
