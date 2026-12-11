Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EF9606A32C
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wnd6rLeA;
	dkim=pass (2048-bit key, unprotected) header.d=ufl.edu header.i=@ufl.edu header.a=rsa-sha256 header.s=selector1 header.b=cFOshErN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62E7A81F25;
	Sat, 12 Dec 2026 07:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gdn0gFrVCU9z; Sat, 12 Dec 2026 07:02:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3586381F08
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058959;
	b=NIJh/dYq9DA03NAhLnCBGWH6S/76AhElxq18KLSVLMlAdbPlCiGjPP+LX5ZuvQSBAxXH
	 YhV+2LplZdAY1sPvDhSXwROrKT7Ezkt9HcTxOBvYhMgjSSBM989t90Y9YaXwfCFvNqGcq
	 vc5LFCIRFQDRx9YlXIJqgv7MUnMaBD/KogP8xlzg7RMeujfI/v5rVAT4YW0+aVmgpp9cA
	 Ms9HuaQyR4PyiHP7V2Iu3Hro9Eyxyh/h+vt862noxybzd9RY+R9GTE4L2AJWNqMTDGKCM
	 5I+HLKHGmvaO0nDtoBxoITjzw9rpZR31BbE6fOS3nvXEvabYU+o354FOrLnAY/WuAHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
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
	bh=alRgLau8pXLsC6Y52RJpfadJszcFkE5cYjOcFCYwUNw=;
	b=CxuwH/l5kpXWV3xoifAAT+oW6XRUNFNLobFp3SvMciHVc8oWdGVOVP4T0Dzz/t9EY/4p
	 HAs8a5++YZ8X/KlEZuN1rL2V3AMjob8oKR8Iok9e960/OQLsVUC77zYu+OOUCFrIzz5it
	 vJsCVn276TB9IdoDuPGD51GZSRoaNYBcXbB96Z2l60mZVdBLZ/ou7IqPPa6wgS0tsFsly
	 0FQ5ovfAemceiX1OnuO9SFjU/pVgB0XJTCGvJN4swMq7ZTInqEXDuw8fF6AMKf8jKgIuF
	 zNq1oUPuZ5ou1C3WPeHen1OiDrycHyr1Y2+RNkyfel2NMg61NX5HmosO9/JbntDJZnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058959;
	bh=alRgLau8pXLsC6Y52RJpfadJszcFkE5cYjOcFCYwUNw=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Wnd6rLeAHO1woz6jKeZolzcewXvbfcKLOjcS0d6I/3JPAKLxg25Vbd+X/UxZissoV
	 WTuYsT6DqoAHR+TyFXKh+zOOjp1F44eS9uFpDPvrscr63e+/snwNObZwnDFsExZvlx
	 FF+tVwbllLh8nBhVorFdKSyUToeJVZugvsdZ7Vwj1f9h05KuoeBJvVWCevILgqgE0f
	 SYY3YULZ135V0ILpCVxfmEXg5wJeJIzJDZQGtOys+v6jFX5WWrzx7s+klhukEg0Fcv
	 gYrfzL7MIRXzZHu5ZeXJCcAPLbIS0z5SDf8LUtmcYyl1V/zY+v+hLxfWYQt4NMGGN3
	 XuQeYJhrT990w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3586381F08;
	Sat, 12 Dec 2026 07:02:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B39D364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:51:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0879D40C18
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKUfsuXMyLFe for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 20:51:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6099F40C17
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=niklasekebergh@ufl.edu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ufl.edu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=ufl.edu header.i=@ufl.edu header.a=rsa-sha256
 header.s=selector1 header.b=cFOshErN
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6099F40C17
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 20:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ufl.edu; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=alRgLau8pXLsC6Y52RJpfadJszcFkE5cYjOcFCYwUNw=;
 b=cFOshErNQc+EKib59L11K+hGRCdLunwDM+vQYp4akN0p25eHaoF2/ouh5ipQmP2nBKAH+BGLJ+Qc6yzf+lJrEOapng1J72UUhnR6bL7fGiiJF5ehAcdnwsnd8sMJ2sYuyH3PpBnMETOi5jgMSFxTGkkQsq5q7wXOFJi3GWLLAz3AL3s+qkTDLX8CFFBfzAsVdmCu1vKgZWP/wCAIhVDKZzzMoVGV5aSC9VMqevyrU1/oKolCB8855rp5JNkmuRowggOI7SVt6sj41pAA14fp3EGmP7fO02LcxFC35aQH0gAm/BVhmoc0Vp71UNDuXuDfAsJpCyJH3RRMl+nBREf3gQ==
Received: from SA1PR22MB4927.namprd22.prod.outlook.com (2603:10b6:806:3a5::18)
 by LV1PR22MB6015.namprd22.prod.outlook.com (2603:10b6:408:2b2::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:51:03 +0000
Received: from SA1PR22MB4927.namprd22.prod.outlook.com
 ([fe80::b015:486c:5f78:1544]) by SA1PR22MB4927.namprd22.prod.outlook.com
 ([fe80::b015:486c:5f78:1544%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:51:03 +0000
From: "Ekebergh, Niklas C." <niklasekebergh@ufl.edu>
To: "xypron.glpk@gmx.de" <xypron.glpk@gmx.de>, "ilias.apalodimas@linaro.org"
 <ilias.apalodimas@linaro.org>, "trini@konsulko.com" <trini@konsulko.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: [SECURITY] Secure boot bypass with out-of-bounds write in
 efi_load_pe() on 32-bit
Thread-Topic: [SECURITY] Secure boot bypass with out-of-bounds write in
 efi_load_pe() on 32-bit
Thread-Index: AQHdias8h8lbxKAVXE2uK/zk6AWzJg==
Date: Fri, 11 Dec 2026 20:51:02 +0000
Message-ID: <SA1PR22MB492721DD859ADE42C65B2178DC532@SA1PR22MB4927.namprd22.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ufl.edu;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR22MB4927:EE_|LV1PR22MB6015:EE_
x-ms-office365-filtering-correlation-id: af65c6c8-ebf6-4952-de56-08df57c877da
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|31052699007|23010399003|376014|1800799024|366016|39142699007|786006|10067099003|55112099003|261022113327099003|38070700021|56012099006|261021123027099003|261021133027099003|261021130227099003|261022075727099003|261026135527099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261026130827099003|261102123227099003|261022115727099003|261021121427099003|261026121527099003|261021135927099003|18002099003|11063799006|6133799003|8096899003;
x-microsoft-antispam-message-info: W9C1py4uDfLOFGFYsVsPoQ9PPvbtoWvyNuVSVw1rWNPNKTF/xFP0vOT/PhQHnjEOTp0fGLRxGNEpOkgqHIKWgXXXWXxxDmvMTJJ3z+z91bufy4nPgQxQlQ04b2kRzt5Czw/Hwr9svMjQHHth6jkLQditi1LN8FYA/u6l/AYgQVf8saL6bXFEaKy11he4V7Fs/QV9/fmqbAKOQF43vN6s0CfJBMpZCy3BF74eXJ+xxqEgotAwPHZG4rZm1mJCG6dYjv9G5cp0YzSl0sggCakvfQ3aMvKdRH3TzHIWpAmiqC/n8TQErMPo0gLEEPE4PdMT4KGjKjh4gLJIgMfig3rHHjv8+71WCLg+4fNOS0HtVz2ciNSKee0zNlgRL+b192pc6cHSv5A3PGUoFxRSm5WhVlpNCWLNJE+P1ta0341+R9exFXGrzBqbtG23pi88atsOPrqwqrOUqso3UwYj2fbWj1B2h0QQeptoKzFXjCrQp6GDK/Q4bM4/zNTgNzDcCrj/d249ddHnxJoyhTxwtJzAI6gz8SEhDD//XB2pJOkmZ7vH3QPzn1yKjhzf1cQwdvOafbS0MuOkz/EY5ZS+Fllp+3PtMlAIOy69wGWx553QYkLmShv4HabcYrBVC3BHAYCEsBWLbuCGB8O2Uo1+zQLVTAUkzFS2B6HOOv6ruKp7xQaGRgT6zbTQEQDMeMYpPJx2631PkjWgS/pzgtIGX/RSxg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR22MB4927.namprd22.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(31052699007)(23010399003)(376014)(1800799024)(366016)(39142699007)(786006)(10067099003)(55112099003)(261022113327099003)(38070700021)(56012099006)(261021123027099003)(261021133027099003)(261021130227099003)(261022075727099003)(261026135527099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026130827099003)(261102123227099003)(261022115727099003)(261021121427099003)(261026121527099003)(261021135927099003)(18002099003)(11063799006)(6133799003)(8096899003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?IAJr0W5AayBBY9mBigiFErbs2dNYnZZwn/yzRf3WJdpJEh5J7O5zy1+KV0?=
 =?iso-8859-1?Q?pZnv0B6zNJeQFoads05LP3DUulXP5hfrnhG7UtEQshNv28ngGYD3wMC17E?=
 =?iso-8859-1?Q?96fJuYd6Bij8onX6ISWbac/spzY214LuxWaz7TKBDg3sZsM91DSg42hu0Z?=
 =?iso-8859-1?Q?CPKIgn1ZxWBksFjkPJI5iuG/woIA0GPD6u9goQKvN1fCkEydiJfo7e8T+q?=
 =?iso-8859-1?Q?x8dpSqGhjkiJe12g+KQyYaTAQH7jQDxQl5nOgHe7vDz1zbm4ESYgCPYa9r?=
 =?iso-8859-1?Q?jTYO4V4PRGsfMEKRh1I/wE+weRLo2T5VjUEIhsacyvw/gln+vqV8S+vNi5?=
 =?iso-8859-1?Q?+Dk8DteYo5xvYIm20tUR9oAjNkhE+vbt4519BTwRI3WaBfuGwHPARyxsBC?=
 =?iso-8859-1?Q?9TNt0feHNQAqHtg2qE68XMrAdB6KL1++yNYdcFK5dciG9BfppdlrpDOZuT?=
 =?iso-8859-1?Q?Jy9xxyADn+wNniTFdwqwcioduBS+we2Uo3NDysp14wxwMY+MYejaRbUtmg?=
 =?iso-8859-1?Q?BX203US24f7RbZZNLa+rrjfOkxRYXBrC2kR1muq/OpRzxNZpEYv3w+dJzo?=
 =?iso-8859-1?Q?0xKlW1AlWnrirMVkpVUJ7lMCk6Gf0QeumUMql0G2BXgyZ0W9Vgs0vg++It?=
 =?iso-8859-1?Q?JPz0CJD4UxesvMAjDORogEVVeuaUOl1gU4luMI5oyRnvhyWObKmjPCRhl/?=
 =?iso-8859-1?Q?Ium60DKiFHaxpWWf/PoYvtag2nGyX1iJEk0hla2tOY44cAzLIENnc1GNGj?=
 =?iso-8859-1?Q?E8bnGKu1Gw4V86XsfFXdnymGAA/rEUFszFRU79P6bRmq62JFzw037d3ybo?=
 =?iso-8859-1?Q?/Bfe95wxb2l3NilBNMcFAfIlsjo49kEcl0aAe8PCjP93EVDYD+R7q1sT4Q?=
 =?iso-8859-1?Q?qbyJKIfSyGvhqVGHqGUxbNQZQtrjvOt74v9ESP+Oulm37SAeVZEejXh3Br?=
 =?iso-8859-1?Q?xZAucrsVB4yl29hcfB9D0g5CZ1hgo1x/GI9HyYG0YIo4z9dqJi7afo6N35?=
 =?iso-8859-1?Q?OTf2OjLDetv5DWZH590KWXg8hKhrJUv7cu0oTZqqyIbxp0gy+H4mBPrGty?=
 =?iso-8859-1?Q?3oU9OgNwnx3QvpvpDSEPWwlL+XpK9LK2Uxe/zYaHyQBcUy17Tv2b75YDjj?=
 =?iso-8859-1?Q?fmRS3jnFUCfZDUDPFUdqGfkxAtZEGftZSNiH/EAflP1IJs+Qk5op7jKLog?=
 =?iso-8859-1?Q?AJ27qQeXNzdKf1YILElo7Wsvq4OvJe+wNdTBLPCxZiZUO39AYxgNF82XWm?=
 =?iso-8859-1?Q?Zo+O9EPaxLOwXnESaLLJLyUB6kXLTDbWZYgSXQDcHGVrY+W8V4sMorHmee?=
 =?iso-8859-1?Q?et9OdpqNI0P0qwvH/uu5clwFb3RAjOmlJoipjgFBW6i/BQZEdaYCh5AnKc?=
 =?iso-8859-1?Q?JwQOa3hnkPuMVvQJD4NWbyPeGHKrVv4+LaUirDnepJqGBqC+MCD9iJ4Hug?=
 =?iso-8859-1?Q?pKiV6/3TVNR+86CQwgZuMT+NsCifkDEWVCAWgMnBtGJcyLZsHB8By7ZSbX?=
 =?iso-8859-1?Q?+TPAwOSjbg7JW8YGECJiXz4bl7P9w8zOJFV4ikZW2Fhk9p9ugHE5nlTp6R?=
 =?iso-8859-1?Q?O8My+5nzYa2ypASR87cyfO9HRpY61TZrvdOAo48JsO3WE9yHRGjw8aT9ma?=
 =?iso-8859-1?Q?ZCb0rqTWSav4JFNEV8T5Cymtx6Y5/qrjF05jSa4k1ckWDYl5yothpSTvhc?=
 =?iso-8859-1?Q?s2U5NLqMRX/TvA9TTyjVSjaAPXrvtVJduyspdxW9JAUBJGWx/w67EtrQQw?=
 =?iso-8859-1?Q?M+H5xNoLGRqLfr1XiPxteiEYNVparYi3RIPWfD0DcVF1+o?=
Content-Type: multipart/alternative;
 boundary="_000_SA1PR22MB492721DD859ADE42C65B2178DC532SA1PR22MB4927namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: ufl.edu
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4927.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af65c6c8-ebf6-4952-de56-08df57c877da
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 20:51:02.5242 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d4da0f8-4a31-4d76-ace6-0a62331e1b84
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: I4Hu4uuUZSqg6/CHwTCcUbRFcVvnn+OKGMbES72GFzXAHm/3cpS24LZA44vnF/Y7dqS/W0n44KVSEs9F2ae4kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR22MB6015
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_SA1PR22MB492721DD859ADE42C65B2178DC532SA1PR22MB4927namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Greetings maintainers,

I have discovered a memory corruption vulnerability in the EFI loader (lib/=
efi_loader/efi_image_loader.c) that allows arbitrary code execution with a =
malicious EFI file on systems using UEFI Secure Boot. efi_load_pe() perform=
s an out-of-bounds write when loading a crafted PE/COFF image specifically =
on 32-bit builds. The write happens before the secure boot authentication r=
esult is enforced, so an unsigned image can corrupt memory and gain code ex=
ecution even when CONFIG_EFI_SECURE_BOOT rejects it. I've also requested a =
CVE ID from the MITRE CNA-LR and will share it once assigned. The details a=
re as follows:

virt_size is accumulated as virt_size =3D max_t(unsigned long, virt_size, s=
ec->VirtualAddress + section_size(sec)) using a 32-bit unsigned long. A lar=
ge section VirtualAddress makes this sum wrap, so the relocation buffer (ef=
i_reloc) is allocated far too small.

The section-load loop then does memcpy(efi_reloc + sec->VirtualAddress, efi=
 + sec->PointerToRawData, copy_size); writing attacker-controlled section d=
ata past the end of the undersized buffer.

efi_image_authenticate() only sets handle->auth_status and continues. auth_=
status is not checked until the function's return, so the OOB memcpy execut=
es regardless of the signature result. I have created a proof-of-concept EF=
I file that writes the handle->auth_status enum to 1 with the memcpy throug=
h ARM32 QEMU emulation. I confirmed the write with a GDB watchpoint, and th=
en confirmed that the efi_load_pe function returns 0 (passed). However, in =
order to get that specific wrap my VirtualSize was huge and clobbers subseq=
uence memory, so a data abort occurs after the function returns. I can send=
 the PoC over if you guys would like. So essentially, anyone that can uploa=
d an EFI through network boot, USB, or external media can bypass secure boo=
t and implant their own EFI, or just take over the boot process since there=
 is little mitigations.

This is on v2027.01-rc3-63-g3257d2b37be, the most recent version.

For the patch, it's essentially that before the section-load memcpy, ensure=
 VirtualAddress + section size does not overflow and stays within the alloc=
ated image size, and compute virt_size with overflow-safe arithmetic.

Happy to help answer any follow up questions or test a fix. Please credit: =
Niklas Ekebergh (finder).

Best,
Niklas Ekebergh

--_000_SA1PR22MB492721DD859ADE42C65B2178DC532SA1PR22MB4927namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Greetings maintainers,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
I have discovered a memory corruption vulnerability in the EFI loader (lib/=
efi_loader/efi_image_loader.c) that allows arbitrary code execution with a =
malicious EFI file on systems using UEFI Secure Boot. efi_load_pe() perform=
s an out-of-bounds write when loading
 a crafted PE/COFF image specifically on 32-bit builds. The write happens b=
efore the secure boot authentication result is enforced, so an unsigned ima=
ge can corrupt memory and gain code execution even when CONFIG_EFI_SECURE_B=
OOT rejects it.&nbsp;I've also requested
 a CVE ID from the MITRE CNA-LR and will share it once assigned. The detail=
s are as follows:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
virt_size is accumulated as <b>virt_size =3D max_t(unsigned long, virt_size=
, sec-&gt;VirtualAddress + section_size(sec))</b> using a 32-bit unsigned l=
ong. A large section VirtualAddress makes this sum wrap, so the relocation =
buffer (efi_reloc) is allocated far too
 small.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
The section-load loop then does <b>memcpy(efi_reloc + sec-&gt;VirtualAddres=
s, efi + sec-&gt;PointerToRawData, copy_size);
</b>writing attacker-controlled section data past the end of the undersized=
 buffer.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
efi_image_authenticate() only sets handle-&gt;auth_status and continues. au=
th_status is not checked until the function's return, so the OOB memcpy exe=
cutes regardless of the signature result. I have created a proof-of-concept=
 EFI file that writes the handle-&gt;auth_status
 enum to 1 with the memcpy through ARM32 QEMU emulation. I confirmed the wr=
ite with a GDB watchpoint, and then confirmed that the efi_load_pe function=
 returns 0 (passed). However, in order to get that specific wrap my Virtual=
Size was huge and clobbers subsequence
 memory, so a data abort occurs after the function returns. I can send the =
PoC over if you guys would like. So essentially, anyone that can upload an =
EFI through network boot, USB, or external media can bypass secure boot and=
 implant their own EFI, or just
 take over the boot process since there is little mitigations.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
This is on v2027.01-rc3-63-g3257d2b37be, the most recent version.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
For the patch, it's essentially that before the section-load memcpy, ensure=
 VirtualAddress + section size does not overflow and stays within the alloc=
ated image size, and compute virt_size with overflow-safe arithmetic.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Happy to help answer any follow up questions or test a fix. Please credit: =
Niklas Ekebergh (finder).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Best,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Niklas Ekebergh</div>
</body>
</html>

--_000_SA1PR22MB492721DD859ADE42C65B2178DC532SA1PR22MB4927namp_--
