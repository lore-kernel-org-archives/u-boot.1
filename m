Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC7E606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 11:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MWRBiQl1;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L58WK37q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF899605FD;
	Tue,  8 Dec 2026 11:21:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eakFg2vHRAKX; Tue,  8 Dec 2026 11:21:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E8730605E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796728880;
	b=Ms4b9V/EgzMnmHPJmxPork76uLXgWZmpQdA23zTqJXTeS5+STEfVQJeQaHWHxZaVQ086
	 bV7hh3i6hBSGX9CO0V0EX3cQ4yRQ3KcqnUR/5xjpiliJjJvMj0+3yYSv11QUS4xzUd0Ty
	 tjbGNt9gfqhKPc0SD82FN7mavxAnvTX14EGQ5tZ0wlYsxpvWEKWSZevwd/nX9yURIdoa7
	 YxJZkJQwC+VbmUBUnyXk64a1AtaY1rTunn9fI1gkseh84YMQIG+IRGyrOHRXn1aUm4ibf
	 oAT1SIEYfDCdu5Eb4A6hywNIDSlsTBOigEDWAm2/Q83wl7SsfKmz4DwCCFiGk/Q8tWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796728880;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W29aOso89+WAfWi4VFs2Mq7obsdj7oTBxv0Z3p555fY=;
	b=DTetFQbTMFe2zwNlBl6BHb9QoeUjB1oSXhaDbp32qP7pB8UAd+S+ki2TVQfxYYCf+rCz
	 BcK8fIpGiTfYuUTohybTKun5/B3g21QVCBvwL5yqF6O2wLoISuaB+bxCmQ1AkuE1qt/6E
	 3N5V5AGlkXK3736dnrTDICJHrsyEOKEy/3QeolNwjPqb1NcUElNgK4TwPbCTLHhy5joTu
	 8+ltEfs/c2vmjQXbZeP9XZghaEFzcwC/JeRyybnukIe4R+iSiFyOhDLKHfhSDUomc4AXA
	 1WQRlyCDS8w12IB8uzCg0sKG6TzfULTZ1nLAVmolq+yxCIRQk5E9ouW4uMUtfeReFIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L58WK37q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796728880;
	bh=W29aOso89+WAfWi4VFs2Mq7obsdj7oTBxv0Z3p555fY=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=MWRBiQl1OFbI8j/20a826sVM6YSLT8Jyl3DAQNuqDkZo0kEaFLWtKIGiKf+kfUcoA
	 Ko/htsCWUfS6mQ7ykJkSUIX5vsJlDLan7hVLXPKIZECHznBHq+0zQY5l3BK5rLXnUS
	 U/MP4S4O2rrbnbM+KiiGBRnamRhYYEMVDWf/4v/rkQUOx1W0lYxSjM/qUwHqZK0AUM
	 tYFfdyUXV+YaBBIZTuAK1J/uG/7zRYGFvlmirPDg1LeYqmIfHIbCN1q+NMOE2xuJP6
	 BGaaotC54S7/JKSaWGIGF0obwzvV8byL5yfkhmthkZw3upPBWhR3qHdDvDIHKwBjFQ
	 UKMzKtwjJuupw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8730605E7;
	Tue,  8 Dec 2026 11:21:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 29CFF2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:21:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 270C1605E7
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:21:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UfJLCKP3mPBJ for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 11:21:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 94C9D605E6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=L58WK37q
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 94C9D605E6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 11:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W29aOso89+WAfWi4VFs2Mq7obsdj7oTBxv0Z3p555fY=;
 b=L58WK37qs75kKIWzYfDF1PvXW3BPWB9LVM97KLL7TMpKrTXrw3130q729WPBS1+sHDKxZO3TY3fuUzQvVs+6VE3tal0sYHcxazSKCdjiKuoOAt95PADuPKKrJBHDVf2TF9BywXNf5Zk8hKVC0Yrd0wIv9CKlxFWfeYhhLa2ctKcYiexBFOXJNa5Ev+ZJnqXJ5rgHvU1xYl5/4XZNQQXzn1e2KUpBm9rYTgzGJX783mpihty/eYXvhFdKgn1qFlU77t1ja+RblDCUCdZeWFOUos2SeD6ftXATHPX9GIyo1F26Ps+jYB2QUipOqI8nK+OltOzVf8LIII3Nz2ndfUBsCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by MI9PR04MB092571.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 11:21:12 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 11:21:12 +0000
Date: Tue, 8 Dec 2026 19:17:46 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Alastair D'Silva <alastair@d-silva.org>,
 Richard Genoud <richard.genoud@bootlin.com>,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Subject: [GIT PULL] Please pull mmc-for-2027-01-rc4
Message-ID: <axfnWkApN6ZF95ng@nxa18884-linux-1.ap.freescale.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SG2PR02CA0171.apcprd02.prod.outlook.com
 (2603:1096:4:181::21) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|MI9PR04MB092571:EE_
X-MS-PublicTrafficType: Email
client-request-id: cd045dc6-6bf3-46fd-b654-eef09626cbfc
request-id: 69d64756-10b0-48dd-ef67-08df551d5d4b
X-MS-Office365-Filtering-Correlation-Id: 69d64756-10b0-48dd-ef67-08df551d5d4b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|261022105027099003|56012099006|261102123227099003|261009223027099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: LeazTRIGsL928G3ORaho71qV+paCLGFFO6ukSw9HqlsGovQuWMESizKGDK43Ct+nR8ipnFV8KoxykUTBpe2PfyG3GEVCJHo5myeV4j0TqtjU1MQgl0jyI7IUySVuAu+aGmc369jg7l6pAgTkISqAHy2PXJr3I/OGTXXXNBdo0IjlgCyYiIMCtMjxCdHTFmxlw7l89ob8Yr7OU3YMJmIEYa5WW41fykQC71G2lZN5Wtl0MQ6I0SUrWITrfiNwcFlh6OZwEANpSyIGFyN73FL3vUO1SemsjnFH2NXqcOg1YQAEFJeDkqrCjHbt6YT4TrQPNoCZtrLmSrxhu7DSAcQfbnym2BrO6fgej06SIwTgBdp+R78uLgMFv7rmvTBswtd3GyN58xsVHQJ2t0/WwO/roQAd0cVWCNxmO7r4wf8WsS7w3rLMLlg2vYiIvC9z9xnWIG87sTl+yCg8LOrXbTO77dth/oStw6qZn5sVk0TMmfdWPxJJeGfHcQIddjJDlu1n4uJp0CTQaXgSUBPSRh9a6+pWXihJ+zj5hOtXN+j/gKc05EwUBHaH9Ud7tJw3D5KB4Q8SeRylGiZVYga0tEt25ZuPyxTmOtjWN0xV5l146/NSCbzdky7GRhUbZyZ+tT3W
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261009223027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XsqmW2ALBg4WNdSzPhkIetokTvzuNI7cJMK70MkpDIna10KV1JDpxXFTG7sY?=
 =?us-ascii?Q?dCabaNh6gDudYmWIRY12ujqU9SWLmLMeJ8D4HwW4ZTr0bfNoz8vucm87bBkB?=
 =?us-ascii?Q?BT1J+BKexPWmP/3xf78+Htmic8sSOraTqgYECKdRlRBJYEblqYaRAXsuLVGO?=
 =?us-ascii?Q?Y2uwJUkaZC2Lmm48fRzswyxc6G8o/Bgv5uuTqB6S9lEJgnKpHaXIcZhNxoSj?=
 =?us-ascii?Q?LtVcmzfIV7V9GHqqrGdAFvS9A+9YE3VLK0Qqdz1C50ckSJmMzal4HqxyeWw7?=
 =?us-ascii?Q?GwsJouJ78riR2VcrrKVisr7Pjj4EhqSmEwYBDXedE4z6bR+8/Y1ErSOGul99?=
 =?us-ascii?Q?X6EuPmXlwNkbsR6p2wSLVu7x6SP4jHw2tUMns1nmRunLtwVRj/ga3h92F8Kl?=
 =?us-ascii?Q?C+2TOci1hqdzBxBcF4KJIk9yK6d2WC3ExnA/bFNLTqvfAT0fhgBVIy+DkH8z?=
 =?us-ascii?Q?kR+7ZAN5HYP4FEF5RilnKOr0saHH9oPdIbv8ec4702rxEf44+bNvpQpgouFp?=
 =?us-ascii?Q?X7ACCW9S/U70kXdzgD58gFMjB/Is7ytYlCGX9q5iziao5hEaY1HgaY3G/QYF?=
 =?us-ascii?Q?E0WjFHtxVb0NLjld1IDxC706IGYKjApTilCL70nNgOmTvZAs42eoXswMFJ4Z?=
 =?us-ascii?Q?lB+ocldFqE4JB/K0s7tMakbs9YIyMVaBgs2mwpuuSMPIE8wC7C6FuWXuk5OW?=
 =?us-ascii?Q?SwHwztEc6tsPtjYIwmDG6tqdRoZYQ9I8CKimfnEEXlg5aiWFUYpagVeRDfYL?=
 =?us-ascii?Q?pNn6bVAZv5zu6dpmy6No7hoysZ6atClM0nhHWNkUHGi2o3CnOAuc+5jyozN+?=
 =?us-ascii?Q?fD5PBkOoYrAcQHK/jZ3tjXqWWG09KiS09jvFsmXUoorr9sJ/XomDxfN9Qke1?=
 =?us-ascii?Q?P8bmDHHYQmE9OrTMjrJBmQcNOGn9YaDO/KVSdExuMg0Xfu8DNs2haifhkVfV?=
 =?us-ascii?Q?hNOugs7dArPRE6kQoZXNJoUR/kjTtKv2bY8Zc8mbjzMauYmR4W7THWkkpsPc?=
 =?us-ascii?Q?fZ+dJkEwvSfJuT7xK0cI2RMCcdR3tQSruStggD9scbuJR5KWREbU4Uktnu3M?=
 =?us-ascii?Q?iIfGDvZpqHEkmiKbWqcKTfhTnH1J4h9XFdIZg5l2kd3mD/KTFwEknmGibTiF?=
 =?us-ascii?Q?e1IBFeZQW/TN2CqaCddmyP9jxWeJ3AjJqzK6YQfBskxR8J6sO4KjndiTqFTY?=
 =?us-ascii?Q?bS85Y2TRz716NAa21VqgRcLX0yl6pVdAj1JYHfCv1QsW2nLewroMbx6n3w6Y?=
 =?us-ascii?Q?PfsS0C8bT4Dnj68DuNx38PgmgCkEl9Sqg/AMYXuyFURM25MYwPCFzVy8UASj?=
 =?us-ascii?Q?9gKhJ2NCAadKlzjjyQIO77eB+XD8fRbmmFHMboQhaKz+2C72RgaMLawcB5GB?=
 =?us-ascii?Q?ijHGaklpFYhkFKXJTMUvg7KB9z+qrDyaJNEbvEB5uVb3PuB/hiDmTCb892BQ?=
 =?us-ascii?Q?KjgwJzSMP2dfzc876exo5Dao2bZYUj/Vp9uRZJ5a3dXnqmhk9V6R9Iz65iOw?=
 =?us-ascii?Q?vuRdrhrxe1FyUl4TgCc9zbTwMFgAdJbbtOJtxNwPHbaQQlikudZIcma3laWW?=
 =?us-ascii?Q?HBdnfYX7drmfEtMFbeCWdjWuwFkNEZSP0JZSpDfneWTVanqTLkWblMAjCNI3?=
 =?us-ascii?Q?BjqNPTJuUehmjQkvrsXJSgv5zYt7CMYJOax/W8AoF/Kgv5SX/ig9lPYqhFWd?=
 =?us-ascii?Q?DuZAuQosdfriMxM17x/OL3UMKxlupKs7j2UPlMPgo5M5hkEafxUeyLnw7+On?=
 =?us-ascii?Q?lwnZLYfjuFOd4nSmUww/S0L1Nx0JchbSRaondIYtoXVBJx4O40JC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69d64756-10b0-48dd-ef67-08df551d5d4b
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:21:12.1364 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sdzCBkL73jS/PA9I297mXMdfEunJD36k2FHEwDL9zcfk0kkHNIjn5X9woeDOGC3mG5vxOP6+vg12clK/oP5mfmaFXwP+UsQAIvMqSz1VajYmuEk0z2Ei04HXn7Zvo2H8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB092571
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please pull mmc-for-2027-01-rc4

-------------------------------------------
Fix axp AXP318W ELDO voltage mask
Fix axp AXP318W sysreset shutdown register 
Add missing sentinel for snps_sdhci
Support Synopsys DWCMSHC for snps_sdhci
-------------------------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc/-/pipelines/2289

Thanks,
Peng

The following changes since commit 3257d2b37be49c8570b31c0f56adfef15671f76b:

  MAINTAINERS: Add an entry for Firmware Handoff and bloblist (2026-12-04 07:56:53 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-mmc.git tags/mmc-for-2027-01-rc4

for you to fetch changes up to 16ae61fbb80e9756e9aa2b2a03748fed31d074ed:

  power: pmic: axp: Fix AXP318W sysreset shutdown register (2026-12-07 17:27:32 +0800)

----------------------------------------------------------------
Alastair D'Silva (2):
      power: regulator: axp: Fix AXP318W ELDO voltage mask
      power: pmic: axp: Fix AXP318W sysreset shutdown register

Richard Genoud (Synaptics) (2):
      mmc: snps_sdhci: Add missing sentinel
      mmc: snps_sdhci: support Synopsys DWCMSHC

 drivers/mmc/snps_sdhci.c                |  4 +++-
 drivers/power/pmic/axp.c                |  4 +++-
 drivers/power/regulator/axp_regulator.c | 12 ++++++------
 include/axp_pmic.h                      |  2 ++
 4 files changed, 14 insertions(+), 8 deletions(-)
