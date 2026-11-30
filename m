Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E4F606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 02:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hIYQC/bf;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rebzhc55
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F3C9605F9;
	Mon, 30 Nov 2026 02:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zL4HmdTvU8yb; Mon, 30 Nov 2026 02:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF4D8605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796006679;
	b=eyeOQc/pJvdaOUrW1HPvFgW+mkNb3KAMNkKKQjbzbgpDZ5fxTBL7fQ/VO83h4XAiVZc0
	 Re+TMLM7cmdoiGPytgHoixOtzP0F+Ed+u/r7d+i6V1YdlAysJUc/I2D3jZm/nFR5v6VXf
	 XOyGGrKqews7iIb/zh0nkfp2oCeHj5CqFlvIpHuzVOBMfzKrCma34K2L5CllRk+ihhr0S
	 C9oLrmqBm05EmVyaGpJWaOVdxYnOuS3sxb5776FuYt9xR7i1ekZArd0fFhOSfGlJCdx2p
	 1CQ9S/J5ueI4gBaiR8NoTySE+lquBG++14IqdG99/wWmxm+nbg4k0io1ztws1BsYc4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796006679;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=bb5Ui1IjOCLtu4EU+VEaTD+Sh41vuOZieArPqGwsJ4I=;
	b=KBCZS3AJGGsDc/Jn9sv5hFHovCxW7vn3zFW5A/z7SWB0DjNDq73+XLJ2/mi51IAueCSD
	 oUrfewXq6ptPuAjOJ6+2a9O314nE0BUVl/uGY59jDzqnZdfdIEs83xVSe0tBR4eyvSm9j
	 Rtu2qHaWpwxfgQg+EubyVh6F6OWlH93SFt5aCKzySEADHnx1DQPwTXOy34zd8yZ/BE8hb
	 XG1yhpzTtoi8jS4d6FG5T+xChJt+xG0IDGP3oTekTUJ4vfBiDWq4OARH6elUSA6MK0Ivr
	 FNOWWWbw7dxbzyLD3jjsbvsGe1l0jq8TzBA3LqYk6tXw1md0sQj4PXVKR+1ejywXFbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rebzhc55;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796006679;
	bh=bb5Ui1IjOCLtu4EU+VEaTD+Sh41vuOZieArPqGwsJ4I=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hIYQC/bfpKDmrppVG3KJ6sB4iRWDNPtSk6JzwJVeW2Uti13ApFoPGfpR8UQg/2Qhx
	 YoQo6CVJ3dxC7HOZEG1zrIwo5UZzXqxt5xTstU5Q1z5+5YAEkiJVsLSctMapm4dgc5
	 1sxYOC8BiIdNepupXslVfUWaH2J+AjO3Y4O99ziMh9G9QF8QUcuc58C/MOkMucjhnS
	 LeKa5h24fu2He+S3BOCloaoTOdS64OHxxLTzY5KuoJwBoytsTX3qWM7DIttmmHpx9p
	 adakiaAeIRpbSMB94tLDQ/dDThFsqv7Wsar6dkEB7gT3iXJm265wOUX8N/LKjPphIL
	 mioOPRDU//gig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF4D8605FA;
	Mon, 30 Nov 2026 02:44:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84A0A49D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 769FA605FD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GwiUFl544dOm for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 02:44:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2735C605F9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rebzhc55
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2735C605F9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bb5Ui1IjOCLtu4EU+VEaTD+Sh41vuOZieArPqGwsJ4I=;
 b=rebzhc55NipTftkeEAkY7HxYrAj52AaCt2ykSuMgJGs4y/2X610ltwwpqirFqPYFbwDAAw/YWFZqJoYlV/rtNaTVq2eFYM6fXMt0qC9wZeKzzf4vvXmEkr7PeySJFAIqS5or01ZqnTBAwk/8OWPgvDR2afeVNK7K0JU9hAbz/455Bs35pOz4T9N3OLMQgqJ/sFImHLcWBUTtLMx0ok5XN4WIg+z6WMVqbBdzgWFTlenceJ2kk/A0K/gy+SIcHyDMwOcPQBmYVes2mWNj7pwUDmDleRtPnQEh/YpiErdte+R5aWAN049W34vTNm2MzHY5NyHxy91O+A2XWQ/NE1licg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GV4PR04MB11732.eurprd04.prod.outlook.com (2603:10a6:150:2d7::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:44:29 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:44:29 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com,
 francesco.dolcini@toradex.com, emanuele.ghidoli@toradex.com
Subject: [PATCH 1/2] imx9: scmi: Fix cache issue in calling ele_get_info
Date: Mon, 30 Nov 2026 10:49:34 +0800
Message-Id: <20261130024935.1548157-1-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0005.apcprd03.prod.outlook.com
 (2603:1096:4:297::10) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GV4PR04MB11732:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b5270f7-68ae-4aef-5083-08df4e8bdaa1
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|3023799007|10067099003|11063799006|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261022115727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: wMuzuP5ptlURDRmFkg+CTZ1bYViiPQD15vNZXz1Hk+hPLnJyessCNcCCK4XDx/B0POOun6RKRbbVhyLjGI9YHURFtUue2vE6uZ258q7Kntm98oD1cdc0skIckEHM1abyHDFpNTY6GEpRGR9xpgrgwfYt3GpfQyoMt1SC6OloxbBD9EFnLhcXjm/33Yw/7hhLeo3FqZkoXiN+bK/9BY84/IzjIEEs/T7WdLQhSQMX3CKhzrbAQ3pha2F+CF0e9xu2rnSFvHP4RnkKeLrjWg0O4wLG9VebM8FJ6XlhnrpajLdZSc+XPFStFcvcYrp2ZUEhRLY7VNzTyh6hAkU43fwMkAfM3mK6VmswcFPxDnUeH41321y79Kdlrs2rrWfNwz1anGNoEtHRYbAork8eEd897PqL3QI3p/W3xYhxQKclnJEvCvN42/5EaWjvGONWFWQMewo4H6RzCmK+gxlZxRI65fOFIa2ezDEXAyEshe/AirqRzhn7Y9wsUx3vvUA2sNA80taV5gSW0tYxufhsuEdGaT74e1OyWTV+UZu4jPHJ1CdYisHXhuZqyCYDkwNBvIkKGLVPkvczWDILRPSKaaM4XFe4glcCiA8IxP+PO+TCbmG6CO/FiqOAQgdFv7QX5/5a8Yg0nEqlqvx2rtgifI6bf7KJ1f2xO5xw/f1Lt8+XyPk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?h3uuBGk47scvjR+lCsL1x5SBtR1hSV3SMb/Tyz6FEghPUX3v16PJ8rxQ6Mz+?=
 =?us-ascii?Q?bc0aJiD25ffB9wLvBxtY4Bp+6vQrdLKdAMXzjHA/UYGYTzNMBA6W8chzSFLH?=
 =?us-ascii?Q?oD+DIlLfoJuECGLkl2INUeNz5EbeBOZ1UroSMEBK7enR+Gc7HHEiT7HG9qyE?=
 =?us-ascii?Q?vq86IGxfCI797dsHjzYeO/0LF8QpC5MA+pOlGhmNB2KoNOVz/3aWX0OROewm?=
 =?us-ascii?Q?to2S/GuEqCbMojqEnN5GDGSO6FHz45kvzg2RjVhFlAoB6oS2x8Gp6in2LEMc?=
 =?us-ascii?Q?wrhrukV0FVrqPCM+mPLBbChqhDvm3NTrD40x3k9qakRj8jmTSiuRPAmiEIXP?=
 =?us-ascii?Q?UGksa5l/UcD8jTqHiAkiy3bhfO4AmsNRMXWTfdT69o47nebmK28zB3E7WCfU?=
 =?us-ascii?Q?MThz/qkYYFYAp1DSZnIggXQulJwR/sB/ywLVu0fm+LASMV2LeVxzKk6zlD0q?=
 =?us-ascii?Q?bJ/zPxe2m2/MG3GgArOy4sFLihGDSIxrYPLPOBIqU7T7oTCQkYvNtoPKbSLn?=
 =?us-ascii?Q?7yXuOYaihWQ74KtaXqndS48RCCNKJJ2hz77vn6Sq/4oRktfD/bHW263x8v5p?=
 =?us-ascii?Q?HFzEcLVa0sYETVm+KJHqO+c4kwshZgqqKfTaYPgTB1Lq1K8qp313ZxzXoDb5?=
 =?us-ascii?Q?9e0C2Om2692aAH52wj5wtIQut7B5jPHhAk1D0WhmSYQZLD+KaRuCTnMU7x4V?=
 =?us-ascii?Q?MIUo0is2tmve2pNC7kqwpZEdZ4RSJO1j85ENpaWityu38LQAQzS6cCH54xSA?=
 =?us-ascii?Q?mQaqz1wWhbSY/1z+gOm7YaIPp4pGN7l6cR9qWKFmN+M9ghkpSVziUxwoohIn?=
 =?us-ascii?Q?KjjFffEFVSXKJpHfl+V7dRP+lU/UYyujVwrif67foNmfpXYAygnP+I98CDN1?=
 =?us-ascii?Q?Y86tRUqL20c1YuTlpRk94HoA8ta59ppCgJOMwpI6sna9WsH3wn5qOdGed33l?=
 =?us-ascii?Q?LKbPVYzRzUjmIfrFhHwCMXiKIdlnSQXqq80SkzbZlyR4Uc+QcrBnb/Bdr8Ow?=
 =?us-ascii?Q?Y4sCK2ks6LtyqASx7WnYz+lGbjdej0MrFNVxUw5oBQhA7dlXx6BMnd+wK/2Y?=
 =?us-ascii?Q?js8NSYJ/9qczIyWjf9jliUtuKKEnp3X3DlQSIxj3DBXN06Qrcph1sSbilpHq?=
 =?us-ascii?Q?PDXRPL381wN9hy2EMEqgpRnOzc9NjAMKtTUQ5CO0+NHgCMKoOv9jbs1nxBRA?=
 =?us-ascii?Q?VC5VMKF7iVEQWBmkC8B4GePCyAiHFynyWi0TyUx+tX4gMojzhZYWNjJdGSJr?=
 =?us-ascii?Q?7VmvJkqNZ8SN56QKF9ll3xyNbip6JOWzVWAQoKqwcipzyjwaSeNOrfmwywBH?=
 =?us-ascii?Q?gkHNPlbs/fxIT4cY+PrRT5hGXHrijy3Yg5ZBjGWAKm/IqKaiUn7i9M+HZZWV?=
 =?us-ascii?Q?X0lhFVtfk8IvTmy+RD0m32TchMbU11gBYSyRajThuZeg4R37dDFAIDtYscs7?=
 =?us-ascii?Q?uf/O1sVSSaWZcmwBOyCNEb4becwiD0A194O/tEWUt+2YdQp1gFMwn07ZkmlN?=
 =?us-ascii?Q?YZshdJT7Fwglv2vO2AWjXUj9kSBScnkUjNd4DRKKJvkYK+MMW8dfMsDWPMpu?=
 =?us-ascii?Q?gx5DczjNyAvaQsz/vSeWxv/BNun9nes9R59893IyfkGVvqcZD+9DOO0YJPf5?=
 =?us-ascii?Q?KFO+813zj+YU0UaPAkWbTiEkBMb6RDsx26CQrYLDnL7CWFNAztqPXltLLwsI?=
 =?us-ascii?Q?DedfwEAB57JyEbUY+mp11GXdVCTINGkaRl2nmdDASr4Xz47paEQnLtIJrtuj?=
 =?us-ascii?Q?WSKBpcCZeLgmKGEOZsmLxR/5LWEVNPE=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b5270f7-68ae-4aef-5083-08df4e8bdaa1
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:44:29.0750 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8oIxDLN8xCRQqkpyHL8SxHgCIXCHscTjFWHuOLRrmICaqd4tMAv6W+jHX7On42XZF/zi45lItmJpIubNG2YirHKay5CqGylxAVac/BBbVVs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11732
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

With MMU enabled, speculative accesses can cache the ELE get-info
buffer before ELE updates it. Without invalidating the buffer after
ele_get_info(), set_cpu_info() may read stale data and set an
incorrect soc_rev.

On i.MX952, this can cause the SoC detection to fail and select the
non-v2x container parsing path, resulting in image loading failures
during SD/eMMC reboot stress tests.

Use a cache-aligned buffer and invalidate it after a successful
ele_get_info() call, before consuming the returned data.

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 arch/arm/mach-imx/imx9/scmi/soc.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/arch/arm/mach-imx/imx9/scmi/soc.c b/arch/arm/mach-imx/imx9/scmi/soc.c
index 2f1a4c70fc7..bc60b071e02 100644
--- a/arch/arm/mach-imx/imx9/scmi/soc.c
+++ b/arch/arm/mach-imx/imx9/scmi/soc.c
@@ -21,6 +21,7 @@
 #include <imx_thermal.h>
 #include <linux/bitfield.h>
 #include <linux/iopoll.h>
+#include <memalign.h>
 #include <scmi_agent.h>
 #include <scmi_nxp_protocols.h>
 #include "common.h"
@@ -1261,7 +1262,8 @@ int imx9_probe_mu(void)
 	struct udevice *dev;
 	int ret;
 	u32 res;
-	struct ele_get_info_data info;
+	ALLOC_CACHE_ALIGN_BUFFER(struct ele_get_info_data, info, 1);
+	ulong end = (ulong)info + sizeof(*info);
 
 	ret = uclass_get_device_by_driver(UCLASS_SCMI_AGENT, DM_DRIVER_GET(scmi_mbox), &dev);
 	if (ret)
@@ -1278,12 +1280,15 @@ int imx9_probe_mu(void)
 	if (gd->flags & GD_FLG_RELOC)
 		return 0;
 
-	flush_dcache_range((ulong)&info, (ulong)&info + sizeof(struct ele_get_info_data));
-	ret = ele_get_info(&info, &res);
+	flush_dcache_range((ulong)info, end);
+	ret = ele_get_info(info, &res);
 	if (ret)
 		return ret;
 
-	set_cpu_info(&info);
+	/* invalidate it to avoid any speculative access */
+	invalidate_dcache_range((ulong)info, end);
+
+	set_cpu_info(info);
 
 	arch_init_post_dm_f();
 
-- 
2.50.1

