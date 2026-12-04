Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA4A606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z7N24ana;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rcWXCLR4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A98EA848CC;
	Fri,  4 Dec 2026 10:41:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFeEyL-NCCUq; Fri,  4 Dec 2026 10:41:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3F34084CD4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796380860;
	b=nxnA6nC7ZzzCLSh6jOqXDU7CD25hSJo2+GyTvCznWihayN3mUx4Q9DUUErR3nY4+1/uX
	 LH0SMLjtS4PuhHusNbRfk43ms7hFBkDibTGdGkh4eLB3I7oq2YkD1Y7o62+Z8+n0Ht/C9
	 evy7tvHmGpkjUgXRf8A0I+3bQzXRjzV6SHpR5uNM3eZecCw5SfueZLFT4dYoA1zcCwM6P
	 IBFj1LvqOWrc6Fh5hE1TZeusNB7e2+doau52BbYHY8gsSPby2z8P6ESzZLQXzCWWePX/W
	 29iE1qIM9NKksYVkTNLAQwZLf5+EpZEq+L5u3+vnUtIYoUqk77Vwyaf2nUCLmVCqA7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796380860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=uYWTMC1BoLO/2OXuUulZcmUFVf3MEo6VMENoaEYGCB0=;
	b=BF7QQg72njd6OI5HBugbwDbMeu+c1qSs6inJBTexKgrtmUg2hRSNkoKU5OCmYc40KKgH
	 2Au40L1UvYGdNmxaR7JTkkz0VbDp3/sjSF6ZyeOXFD+pZD9Xnuy7d1L2KgmwLQyCa7g6D
	 Wvv7tm0Tc3XMUUKSqyeT59DUtDWOg5rxvY1uENKxYF5bUMpzIdH1E6wOI4EG+QH3DmryV
	 k1qZ3sklVw6XjdzEHmk37vNB4NdbEw5HhhcO1YzZSvgSp0P4R5YsakWMBn7fR3wxMXA77
	 23rfl5ekH9h1vNW68XJBRgKG44ShbFJ9O947kA6izvvpAVN2xgmhQ8LELqUc9DowAgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796380860;
	bh=uYWTMC1BoLO/2OXuUulZcmUFVf3MEo6VMENoaEYGCB0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Z7N24anan4NzEYR/lxFaxEcXpamRvYMtrR6QCRa3qU66YeejX85PVvMDhz3jrnv+f
	 EjNhbQk/5/y97gvnSkLmYRqGry7t7xRwVBhAlnDapGDj0qG4helpmuvfmbUnVXsjYo
	 WS7Wawbj/Y+gSiuAWnfHWnMdG35+h5YoltH1ben36fF67AJPhNPO53PS1SNp6VTbfD
	 5udExcrc9WDLEjbHSmja5GMkVl/HCsizQ+GOIPEPjUmI15WR+yQ37bJhprNaC/JNXB
	 bti2391zJN/JX/ucKTSPwrF66g4sULg5IkBWhzI1nEji98MDkllch2jrj0Z4s3pLMi
	 diK6Os4crlzWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F34084CD4;
	Fri,  4 Dec 2026 10:41:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 043EB2A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:40:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EA68A6086C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:40:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EcEvdBo6RpBO for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:40:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1930060E42
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=rcWXCLR4
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1930060E42
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uYWTMC1BoLO/2OXuUulZcmUFVf3MEo6VMENoaEYGCB0=;
 b=rcWXCLR4fgmNeSq1MwBPtK75JsxCjusLYlmZ/kBGSbMXwPXaMOFBrkWyvD0wrVvCnbjsUH9gnE6bMst/SS87T8JIcr21iCiOJ0ZvTZdF9VNUCUOD1SqSnGqLxMovcettTRu9SpGmB4mbRcGS8zFltBzMTfyRITlGk0tfjCR5pKC2+O3kIBg+BSTB5FlMXMpHTlCsz9XfBAEXePUXdClGXi1MFSqozN3KhKL7gOQxSMCXTWJGLghEgxwYoXEzl0g7t+qaHbt8tfSkGg/PxJ5RnTpV/hkF7rhxoEhE+00+h1kQmDbhIENRf4QCWGSh3Tu0pEOoiEKYuOOhYPhpV/eJSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by AM0PR04MB7121.eurprd04.prod.outlook.com (2603:10a6:208:19a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:40:51 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 10:40:51 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com,
 carlos.song@nxp.com
Subject: [PATCH 1/3] spi: fsl_lpspi: Add NXP LPSPI controller support
Date: Fri,  4 Dec 2026 18:45:51 +0800
Message-Id: <20261204104553.791059-1-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR04CA0008.apcprd04.prod.outlook.com
 (2603:1096:4:197::20) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|AM0PR04MB7121:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dcc00ec-e009-47fa-2345-08df51f310e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|376014|18002099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022105027099003|10067099003|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: MSsjbvEC/RjVZnH4Iufj+BXLsYU95QMMCmYF1IuwNM53x25PwUu161/iCBkEVPknELPLz+wIk6+w4+7vI2HAvoEzfJdzZ2ACnDaEpuNk54MqxYxuL75cul5ZwLawZh7uEqsBRAIU3SyG64Ft9hzmKB6E+XlaI0cBYolS07sqrVyTE4lBJ7SPIH7iRYj2u1OzPiQTsebR8r7IH+8OiyBgOYIhcfZ7FprcbJWPmmVUFGA2JUOnzOLBTFfZGTRSP2WrDskjPaFQHF5nuqi9N/w4G0n8EYcZrGhtX3Okvatjf6M/feeO48OSsUD4HxXx5qc9DAkK7XOXCgnZpoup8CP2Ezg4GLAhUJwMX1iJAdPV6D2a5EmvuA3AWPv/BooBS500JEjFKicHmuKmy5GKxJz/pJTavGTHrftg4UeoyaXNzkSSohgjzhJ3+SsKtEmgrueOVNgdLL+Zu0bMu0/I24XUhbTdamwrcyNAlXlkYlUFle0AFgGGZCYMQJQscf/ga4FdwwLEl5hVGcCBW8HOn/G6J5lsSBr2TzCP9+yIrhvXjbDi7cZ2xVofzt3Yo28iPUEITRFY1WtOd/6HCisHBiUM8/+YkO/y6/FJhsUfqGx+QoVTLD/jzPJPLsoW3++jYEooghSsNH/7oQsXqmjhOq+sBeSQBFUHNrw5hTwAY3EYnr4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Qkv3lHtrW3F6rWvLpyz14m66rVyzsOaWNxFXYLrN8fbs86zYPCGkEpeF3Qal?=
 =?us-ascii?Q?P9WNAZN916PTJI+WoXtQpKNdp7C/rL26lfkVvNYnDx+aWf1vY+5tLzEvhpat?=
 =?us-ascii?Q?676OXLeIWlSpLj5Bzntzu41PrmYWEZGpe+41sMJuyhVpNimnZ3LrKIxzLjKG?=
 =?us-ascii?Q?HlHOHslQyVl7JelEgz1XbHEt+Vx8i1WV0wtKOipWJSu3LVYAupR9oAbYADi9?=
 =?us-ascii?Q?o+pJnPIt5/mpyj02rJO8WOjMSukHL7EssP0TfBM07bQ7n96F9q8WqjVmCGaU?=
 =?us-ascii?Q?n1EYfWPly/v613XXKF8UWah5z+Fc5OtBZ+cWSv84ooqpThNkamIQV40IYxln?=
 =?us-ascii?Q?V0jfG6E/f/DtqOKiG8k5joSFvB1OxtBepxrGdBL4XK43UafxOqZgYOpHooNf?=
 =?us-ascii?Q?2G38MiiJLMtOdA34n5l/N9JOr4QPSUoqja2kKRLQ1o3u+4HexeUX5Np1AL0I?=
 =?us-ascii?Q?BOZ+WLZRkXsy5RXvWh8SSLFoPOrS2LjolsI7e232XvcYFP5YyEmTaBXvGVA3?=
 =?us-ascii?Q?7tqbgojsJTJLSI/lrSXcRoRR2oKYYv1FB7R8Hd1Ku4GfA1b8/FBBsY8Xv1Ty?=
 =?us-ascii?Q?wmrWfpF7Sd6e/OqerBtd4CmhHEoCK4uIHumjk04yq3DSLIo3cDcL/GPbQx5J?=
 =?us-ascii?Q?9HBJox8Elc6+ydX21+KAvf6CmGic/WxrrWh3q96SeGcqv+UG2l/qXKuGqUH/?=
 =?us-ascii?Q?/ak+W5/6UtsMveQ3WlUCJXHZnR6Sj2I9j5153LRirOuA0MbbhyHGrzwaa976?=
 =?us-ascii?Q?ox8I08g3OsZxB02E8uDx8dwwPWp35Z1l/x2MoRV6mGWh+gIKYg13hysKmRzs?=
 =?us-ascii?Q?bKlkYKMdlKSRoPFK3KKBG7/uXGaBLg1FaoHS8WL2qka8s+fk3FSQcjAgC1fF?=
 =?us-ascii?Q?gw521M0MEaRov3W/1QoYcy8TKCkX9Iw6qog5fOiTbDnrUV8x/5pt+/C2tMs5?=
 =?us-ascii?Q?edbNqr4uLyvK7iY3LYmay07xtsQhE/ghRNsXfLKXtCXIQmuxLLCVvDxyBAKB?=
 =?us-ascii?Q?82z2JlgK8BYEngyqNzNsV7A/if2IrbSnWhAeF+UQ/Y6OOluDPOaDlOC1i5ec?=
 =?us-ascii?Q?tKS99k20pUClxq0rH7mTassuklgtLL7TXWJRPg48Jeq74DzGCtf8KNFtues2?=
 =?us-ascii?Q?JG0wOpW7ix5+llrlE5PORbbTNHrIS0CAtLo+JleI0Yq6wzf6rM+WXc4wS6Om?=
 =?us-ascii?Q?IFBRzSGrJMLcah26jKgiim1R8VEwTNh0uKWQZEGhk1JRFDSkiHmOYEgotKKv?=
 =?us-ascii?Q?zwx/TPci1+opSGK2eAJf8K8Q7PYqcDnaFXCEv2Jha9H+q95cJykZEQyHwp/r?=
 =?us-ascii?Q?lA0MeUbDd4p114WSuZCq2lNtFQn7IcC6Oq6oLx/IWdkVkxNUe5ganQFwW/kG?=
 =?us-ascii?Q?8Th8O6Y3YR6eFNToYE+LJJM5szYZxXmCmEhmpus24pYtdScQG8i9taFF36iO?=
 =?us-ascii?Q?GAtCxbJM/zsT5t/UA/ZgRUOHXYGIcAprQzGQR5A+1UBElG4bvQBIu5Id2PRj?=
 =?us-ascii?Q?p3wC9xARJIa6iYtCjTMyOIhbWax93hZTsO7pXEGtIDnDJOkBdXL17jQM2GtN?=
 =?us-ascii?Q?YpqOv9JPg+rmg84k4yCuDdAdycTmU68T3UTFBJcFfyZin0X3pub5dy5RaMdk?=
 =?us-ascii?Q?5wTCCxzFB8/4WXUgFgJr53r0ks2qK9RSNxPmb3zwJvJcsF5h/imHeNXl+3+s?=
 =?us-ascii?Q?dfxZPoNWiUX5WH1PcZDcqrLM+X5DrOqRNA/yrqmZCc9OkTQUmsh04fNe7Vc6?=
 =?us-ascii?Q?hD42A/4kZ7rZo05M/PlWYue5jmsmXJE=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dcc00ec-e009-47fa-2345-08df51f310e6
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:40:51.6439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gZwbIFwhKFc7AlEAP0M6X6sOgl0Vlc7RIhH5Po3zL0vnw3ughKR8Uzx60wXomwL1/gyCKrfB0qWzjEY+UQNbjlESopNvsuS+/EDtFHP6y/A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7121
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Clark Wang <xiaoning.wang@nxp.com>

Add driver-model support for NXP LPSPI controllers.

Use GPIO chip selects and per/ipg clocks. Support polling transfers
with 8-, 16- and 32-bit words. Native chip selects and DMA are not
supported.

Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/Kconfig     |   9 +
 drivers/spi/Makefile    |   1 +
 drivers/spi/fsl_lpspi.c | 510 ++++++++++++++++++++++++++++++++++++++++
 drivers/spi/fsl_lpspi.h |  58 +++++
 4 files changed, 578 insertions(+)
 create mode 100644 drivers/spi/fsl_lpspi.c
 create mode 100644 drivers/spi/fsl_lpspi.h

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 007ad5e7733..7bd0e7e3541 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -244,6 +244,15 @@ config FSL_DSPI
 	  this Freescale DSPI IP core. LS102xA and Colibri VF50/VF61 platforms
 	  use this driver.
 
+config FSL_LPSPI
+	bool "NXP LPSPI controller driver"
+	depends on CLK && DM_GPIO
+	help
+	  Enable the Low Power SPI controller found on NXP i.MX7ULP and
+	  i.MX8 SoCs. The driver supports polling transfers with 8-, 16-
+	  and 32-bit words. GPIO chip selects and the per and ipg clocks
+	  are required. Native chip selects and DMA are not supported.
+
 config FSL_QSPI
 	bool "Freescale QSPI driver"
 	select SPI_MEM
diff --git a/drivers/spi/Makefile b/drivers/spi/Makefile
index 13d9c5dce80..d31567db205 100644
--- a/drivers/spi/Makefile
+++ b/drivers/spi/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_$(PHASE_)DESIGNWARE_SPI) += designware_spi.o
 obj-$(CONFIG_EXYNOS_SPI) += exynos_spi.o
 obj-$(CONFIG_FSL_DSPI) += fsl_dspi.o
 obj-$(CONFIG_FSL_ESPI) += fsl_espi.o
+obj-$(CONFIG_FSL_LPSPI) += fsl_lpspi.o
 obj-$(CONFIG_SYNQUACER_SPI) += spi-synquacer.o
 obj-$(CONFIG_GXP_SPI) += gxp_spi.o
 obj-$(CONFIG_ICH_SPI) +=  ich.o
diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
new file mode 100644
index 00000000000..7dff64cafad
--- /dev/null
+++ b/drivers/spi/fsl_lpspi.c
@@ -0,0 +1,510 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * NXP LPSPI controller driver
+ *
+ * Copyright 2020, 2026 NXP
+ * Author: Clark Wang <xiaoning.wang@nxp.com>
+ */
+
+#include <clk.h>
+#include <dm.h>
+#include <spi.h>
+#include <asm/gpio.h>
+#include <asm/io.h>
+#include <asm/unaligned.h>
+#include <dm/device_compat.h>
+#include <linux/bitfield.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/math64.h>
+#include "fsl_lpspi.h"
+
+check_member(fsl_lpspi_regs, cr, 0x10);
+check_member(fsl_lpspi_regs, ccr, 0x40);
+check_member(fsl_lpspi_regs, fcr, 0x58);
+check_member(fsl_lpspi_regs, tcr, 0x60);
+check_member(fsl_lpspi_regs, rdr, 0x74);
+
+#define LPSPI_MAX_CS		4
+#define LPSPI_TIMEOUT_US	1000000
+
+struct fsl_lpspi_priv {
+	struct fsl_lpspi_regs __iomem *regs;
+	struct clk *per_clk;
+	struct clk *ipg_clk;
+	struct gpio_desc cs_gpios[LPSPI_MAX_CS];
+	unsigned int num_cs;
+	unsigned int fifolen;
+	unsigned int prescale;
+	unsigned int wordlen;
+	unsigned int mode;
+	unsigned long timeout_us;
+	int active_cs;
+	bool needs_reset;
+	u32 ccr;
+};
+
+static void fsl_lpspi_reset(struct fsl_lpspi_priv *priv)
+{
+	writel(LPSPI_CR_RTF | LPSPI_CR_RRF, &priv->regs->cr);
+	writel(LPSPI_SR_CLEAR, &priv->regs->sr);
+}
+
+static int fsl_lpspi_set_speed(struct udevice *bus, unsigned int speed)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned long rate;
+	unsigned int prescale;
+	u64 divisor, div, timeout;
+	u32 ccr;
+
+	if (!speed)
+		return -EINVAL;
+
+	rate = clk_get_rate(priv->per_clk);
+	if (IS_ERR_VALUE(rate))
+		return (long)rate;
+	if (!rate)
+		return -EINVAL;
+
+	/* SCK = input clock / (2^prescale * (SCKDIV + 2)). */
+	for (prescale = 0; prescale < 8; prescale++) {
+		divisor = (u64)speed << prescale;
+		div = div64_u64(rate, divisor);
+		if (div * divisor < rate)
+			div++;
+		div = max(div, 2ULL);
+		if (div <= 257)
+			break;
+	}
+	if (prescale == 8)
+		return -EINVAL;
+
+	div -= 2;
+	ccr = FIELD_PREP(LPSPI_CCR_SCKDIV, div) |
+	      FIELD_PREP(LPSPI_CCR_DBT, div) |
+	      FIELD_PREP(LPSPI_CCR_PCSSCK, div / 2);
+	if (priv->active_cs >= 0 &&
+	    (priv->prescale != prescale || priv->ccr != ccr))
+		return -EBUSY;
+
+	priv->prescale = prescale;
+	priv->ccr = ccr;
+	/* Allow twice the wire time of a 32-bit word, even at low clocks. */
+	timeout = div64_u64(64000000ULL * ((div + 2) << prescale), rate) + 1000;
+	priv->timeout_us = max_t(u64, LPSPI_TIMEOUT_US, timeout);
+
+	return 0;
+}
+
+static int fsl_lpspi_set_mode(struct udevice *bus, unsigned int mode)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+
+	if (mode & ~(SPI_CPOL | SPI_CPHA | SPI_CS_HIGH | SPI_NO_RX | SPI_NO_TX))
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 && priv->mode != mode)
+		return -EBUSY;
+
+	priv->mode = mode;
+
+	return 0;
+}
+
+static int fsl_lpspi_set_wordlen(struct udevice *dev, unsigned int wordlen)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct spi_slave *slave = dev_get_parent_priv(dev);
+
+	if (wordlen != 8 && wordlen != 16 && wordlen != 32)
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 && priv->wordlen != wordlen)
+		return -EBUSY;
+
+	priv->wordlen = wordlen;
+	slave->wordlen = wordlen;
+
+	return 0;
+}
+
+static void fsl_lpspi_config(struct fsl_lpspi_priv *priv, unsigned int cs)
+{
+	u32 tcr;
+
+	fsl_lpspi_reset(priv);
+	/* Allow the controller to stall while the FIFOs are serviced. */
+	writel(LPSPI_CFGR1_MASTER, &priv->regs->cfgr1);
+	writel(priv->ccr, &priv->regs->ccr);
+	writel(0, &priv->regs->fcr);
+
+	tcr = FIELD_PREP(LPSPI_TCR_FRAMESZ, priv->wordlen - 1) |
+	      FIELD_PREP(LPSPI_TCR_PRESCALE, priv->prescale) |
+	      FIELD_PREP(LPSPI_TCR_PCS, cs);
+	if (priv->mode & SPI_CPHA)
+		tcr |= LPSPI_TCR_CPHA;
+	if (priv->mode & SPI_CPOL)
+		tcr |= LPSPI_TCR_CPOL;
+	writel(tcr, &priv->regs->tcr);
+}
+
+static int fsl_lpspi_claim_bus(struct udevice *dev)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	struct spi_slave *slave = dev_get_parent_priv(dev);
+	unsigned long flags = GPIOD_IS_OUT;
+	unsigned int cs = plat->cs[0];
+	int ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+
+	if (priv->active_cs >= 0 || priv->needs_reset)
+		return -EBUSY;
+
+	ret = fsl_lpspi_set_wordlen(dev, slave->wordlen ?: SPI_DEFAULT_WORDLEN);
+	if (ret)
+		return ret;
+
+	if (!(priv->mode & SPI_CS_HIGH))
+		flags |= GPIOD_ACTIVE_LOW;
+	ret = dm_gpio_clrset_flags(&priv->cs_gpios[cs],
+				   GPIOD_MASK_DIR | GPIOD_ACTIVE_LOW, flags);
+	if (ret)
+		return ret;
+
+	/* The SPI uclass has already supplied the requested speed and mode. */
+	fsl_lpspi_config(priv, cs);
+
+	return 0;
+}
+
+static int fsl_lpspi_release_bus(struct udevice *dev)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	unsigned int cs = plat->cs[0];
+	int ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+	if (priv->active_cs >= 0 && priv->active_cs != (int)cs)
+		return -EBUSY;
+
+	ret = dm_gpio_set_value(&priv->cs_gpios[cs], 0);
+	if (ret) {
+		priv->active_cs = cs;
+		priv->needs_reset = true;
+		return ret;
+	}
+	priv->active_cs = -1;
+	priv->needs_reset = false;
+	fsl_lpspi_reset(priv);
+
+	return 0;
+}
+
+static void fsl_lpspi_write_word(struct fsl_lpspi_priv *priv, const void *buf)
+{
+	u32 val = 0;
+
+	if (buf) {
+		switch (priv->wordlen) {
+		case 8:
+			val = *(const u8 *)buf;
+			break;
+		case 16:
+			val = get_unaligned((const u16 *)buf);
+			break;
+		case 32:
+			val = get_unaligned((const u32 *)buf);
+			break;
+		}
+	}
+	writel(val, &priv->regs->tdr);
+}
+
+static void fsl_lpspi_read_word(struct fsl_lpspi_priv *priv, void *buf)
+{
+	u32 val = readl(&priv->regs->rdr);
+
+	if (!buf)
+		return;
+
+	switch (priv->wordlen) {
+	case 8:
+		*(u8 *)buf = val;
+		break;
+	case 16:
+		put_unaligned((u16)val, (u16 *)buf);
+		break;
+	case 32:
+		put_unaligned(val, (u32 *)buf);
+		break;
+	}
+}
+
+int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+			 const u8 **tx, u8 **rx);
+
+/* Transfer at most one FIFO of data, draining RX even for TX-only transfers. */
+int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+			 const u8 **tx, u8 **rx)
+{
+	unsigned int bytes = priv->wordlen / 8;
+	unsigned int i;
+	u32 status;
+	int ret;
+
+	for (i = 0; i < words; i++) {
+		fsl_lpspi_write_word(priv, *tx);
+		if (*tx)
+			*tx += bytes;
+	}
+
+	writel(readl(&priv->regs->tcr), &priv->regs->tcr);
+
+	for (i = 0; i < words; i++) {
+		ret = readl_poll_timeout(&priv->regs->fsr, status,
+					 status & LPSPI_FSR_RXCOUNT,
+					 priv->timeout_us);
+		if (ret)
+			return ret;
+
+		fsl_lpspi_read_word(priv, *rx);
+		if (*rx)
+			*rx += bytes;
+	}
+
+	status = readl(&priv->regs->sr);
+	if (status & (LPSPI_SR_TEF | LPSPI_SR_REF))
+		return -EIO;
+
+	return 0;
+}
+
+static int fsl_lpspi_xfer(struct udevice *dev, unsigned int bitlen,
+			  const void *dout, void *din, unsigned long flags)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(dev->parent);
+	struct dm_spi_slave_plat *plat = dev_get_parent_plat(dev);
+	unsigned int cs = plat->cs[0];
+	unsigned int words, count;
+	const u8 *tx = dout;
+	u8 *rx = din;
+	u32 status;
+	int ret = 0;
+	int cs_ret;
+
+	if (cs >= LPSPI_MAX_CS || !dm_gpio_is_valid(&priv->cs_gpios[cs]))
+		return -EINVAL;
+	if (priv->active_cs >= 0 && priv->active_cs != (int)cs)
+		return -EBUSY;
+	/* Retry deselection before allowing transfers after a cleanup failure. */
+	if (priv->needs_reset) {
+		ret = -EIO;
+		goto out;
+	}
+	if (!priv->wordlen || bitlen % priv->wordlen) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	/* Do not disable or reconfigure the controller while CS is active. */
+	if (priv->active_cs < 0 && (bitlen || (flags & SPI_XFER_BEGIN))) {
+		fsl_lpspi_config(priv, cs);
+		writel(LPSPI_CR_MEN, &priv->regs->cr);
+	}
+
+	if (flags & SPI_XFER_BEGIN) {
+		priv->active_cs = cs;
+		ret = dm_gpio_set_value(&priv->cs_gpios[cs], 1);
+		if (ret)
+			goto out;
+	}
+	/* A zero-length transfer only changes chip-select state. */
+	if (!bitlen)
+		goto out;
+
+	words = bitlen / priv->wordlen;
+	while (words) {
+		count = min(words, priv->fifolen);
+		ret = fsl_lpspi_xfer_block(priv, count, &tx, &rx);
+		if (ret)
+			break;
+		words -= count;
+	}
+
+	/* Wait for the final trailing clock edge before deselecting the slave. */
+	if (!ret)
+		ret = readl_poll_timeout(&priv->regs->sr, status,
+					 !(status & LPSPI_SR_MBF), priv->timeout_us);
+	if (!ret && (status & (LPSPI_SR_TEF | LPSPI_SR_REF)))
+		ret = -EIO;
+
+out:
+	/* GPIO CS and the enabled controller survive continuation calls. */
+	if ((flags & SPI_XFER_END) || ret) {
+		cs_ret = dm_gpio_set_value(&priv->cs_gpios[cs], 0);
+		if (cs_ret) {
+			priv->active_cs = cs;
+			priv->needs_reset = true;
+		} else {
+			priv->active_cs = -1;
+			priv->needs_reset = false;
+			fsl_lpspi_reset(priv);
+		}
+		if (!ret)
+			ret = cs_ret;
+	}
+	if (ret)
+		dev_err(dev, "Transfer failed: %d\n", ret);
+
+	return ret;
+}
+
+static int fsl_lpspi_init_cs(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned long flags;
+	unsigned int i;
+	ofnode node;
+	u32 cs;
+	int ret;
+
+	/* Do not drive CS until the slave's polarity has been determined. */
+	ret = gpio_request_list_by_name(bus, "cs-gpios", priv->cs_gpios,
+					ARRAY_SIZE(priv->cs_gpios), GPIOD_IS_IN);
+	if (ret < 0)
+		return ret;
+	if (!ret)
+		return -EINVAL;
+	priv->num_cs = ret;
+
+	for (i = 0; i < priv->num_cs; i++) {
+		if (!dm_gpio_is_valid(&priv->cs_gpios[i]))
+			continue;
+
+		flags = GPIOD_IS_OUT | GPIOD_ACTIVE_LOW;
+		dev_for_each_subnode(node, bus) {
+			if (!ofnode_read_u32(node, "reg", &cs) && cs == i &&
+			    ofnode_read_bool(node, "spi-cs-high"))
+				flags &= ~GPIOD_ACTIVE_LOW;
+		}
+		ret = dm_gpio_clrset_flags(&priv->cs_gpios[i],
+					   GPIOD_MASK_DIR | GPIOD_ACTIVE_LOW, flags);
+		if (ret) {
+			gpio_free_list(bus, priv->cs_gpios, priv->num_cs);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int fsl_lpspi_probe(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned int tx_depth, rx_depth;
+	u32 param;
+	int ret;
+
+	priv->active_cs = -1;
+	priv->regs = dev_read_addr_ptr(bus);
+	if (!priv->regs)
+		return -EINVAL;
+
+	priv->per_clk = devm_clk_get(bus, "per");
+	if (IS_ERR(priv->per_clk))
+		return PTR_ERR(priv->per_clk);
+	priv->ipg_clk = devm_clk_get(bus, "ipg");
+	if (IS_ERR(priv->ipg_clk))
+		return PTR_ERR(priv->ipg_clk);
+
+	ret = clk_enable(priv->per_clk);
+	if (ret)
+		return ret;
+	ret = clk_enable(priv->ipg_clk);
+	if (ret)
+		goto disable_per_clk;
+
+	writel(LPSPI_CR_RST, &priv->regs->cr);
+	writel(0, &priv->regs->cr);
+	writel(0, &priv->regs->ier);
+	writel(0, &priv->regs->der);
+	fsl_lpspi_reset(priv);
+
+	param = readl(&priv->regs->param);
+	tx_depth = FIELD_GET(LPSPI_PARAM_TXFIFO, param);
+	rx_depth = FIELD_GET(LPSPI_PARAM_RXFIFO, param);
+	/* FIFO counts are eight bits wide. */
+	if (tx_depth > 7 || rx_depth > 7) {
+		ret = -EINVAL;
+		goto disable_ipg_clk;
+	}
+	priv->fifolen = 1U << min(tx_depth, rx_depth);
+	priv->wordlen = SPI_DEFAULT_WORDLEN;
+
+	ret = fsl_lpspi_init_cs(bus);
+	if (ret)
+		goto disable_ipg_clk;
+
+	return 0;
+
+disable_ipg_clk:
+	clk_disable(priv->ipg_clk);
+disable_per_clk:
+	clk_disable(priv->per_clk);
+
+	return ret;
+}
+
+static int fsl_lpspi_remove(struct udevice *bus)
+{
+	struct fsl_lpspi_priv *priv = dev_get_priv(bus);
+	unsigned int i;
+	int ret = 0;
+	int err;
+
+	for (i = 0; i < priv->num_cs; i++) {
+		err = dm_gpio_set_value(&priv->cs_gpios[i], 0);
+		if (!ret)
+			ret = err;
+	}
+	if (ret) {
+		priv->needs_reset = true;
+		return ret;
+	}
+	fsl_lpspi_reset(priv);
+	gpio_free_list(bus, priv->cs_gpios, priv->num_cs);
+	clk_disable(priv->ipg_clk);
+	clk_disable(priv->per_clk);
+
+	return ret;
+}
+
+static const struct dm_spi_ops fsl_lpspi_ops = {
+	.claim_bus = fsl_lpspi_claim_bus,
+	.release_bus = fsl_lpspi_release_bus,
+	.xfer = fsl_lpspi_xfer,
+	.set_speed = fsl_lpspi_set_speed,
+	.set_mode = fsl_lpspi_set_mode,
+	.set_wordlen = fsl_lpspi_set_wordlen,
+};
+
+static const struct udevice_id fsl_lpspi_ids[] = {
+	{ .compatible = "fsl,imx7ulp-spi" },
+	{ }
+};
+
+U_BOOT_DRIVER(fsl_lpspi) = {
+	.name = "fsl_lpspi",
+	.id = UCLASS_SPI,
+	.of_match = fsl_lpspi_ids,
+	.ops = &fsl_lpspi_ops,
+	.priv_auto = sizeof(struct fsl_lpspi_priv),
+	.probe = fsl_lpspi_probe,
+	.remove = fsl_lpspi_remove,
+};
diff --git a/drivers/spi/fsl_lpspi.h b/drivers/spi/fsl_lpspi.h
new file mode 100644
index 00000000000..7f0e1b30626
--- /dev/null
+++ b/drivers/spi/fsl_lpspi.h
@@ -0,0 +1,58 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * NXP LPSPI register definitions
+ *
+ * Copyright 2020 NXP
+ */
+
+#ifndef _FSL_LPSPI_H_
+#define _FSL_LPSPI_H_
+
+#include <linux/bitops.h>
+#include <linux/types.h>
+
+struct fsl_lpspi_regs {
+	u32 verid;
+	u32 param;
+	u32 reserved0[2];
+	u32 cr;
+	u32 sr;
+	u32 ier;
+	u32 der;
+	u32 cfgr0;
+	u32 cfgr1;
+	u32 reserved1[6];
+	u32 ccr;
+	u32 reserved2[5];
+	u32 fcr;
+	u32 fsr;
+	u32 tcr;
+	u32 tdr;
+	u32 reserved3[2];
+	u32 rsr;
+	u32 rdr;
+};
+
+#define LPSPI_PARAM_TXFIFO	GENMASK(7, 0)
+#define LPSPI_PARAM_RXFIFO	GENMASK(15, 8)
+#define LPSPI_CR_MEN		BIT(0)
+#define LPSPI_CR_RST		BIT(1)
+#define LPSPI_CR_RTF		BIT(8)
+#define LPSPI_CR_RRF		BIT(9)
+#define LPSPI_SR_TEF		BIT(11)
+#define LPSPI_SR_REF		BIT(12)
+#define LPSPI_SR_MBF		BIT(24)
+#define LPSPI_SR_CLEAR		GENMASK(13, 8)
+#define LPSPI_CFGR1_MASTER	BIT(0)
+#define LPSPI_CCR_SCKDIV		GENMASK(7, 0)
+#define LPSPI_CCR_DBT		GENMASK(15, 8)
+#define LPSPI_CCR_PCSSCK		GENMASK(23, 16)
+#define LPSPI_FSR_TXCOUNT	GENMASK(7, 0)
+#define LPSPI_FSR_RXCOUNT	GENMASK(23, 16)
+#define LPSPI_TCR_FRAMESZ	GENMASK(11, 0)
+#define LPSPI_TCR_PCS		GENMASK(25, 24)
+#define LPSPI_TCR_PRESCALE	GENMASK(29, 27)
+#define LPSPI_TCR_CPHA		BIT(30)
+#define LPSPI_TCR_CPOL		BIT(31)
+
+#endif /* _FSL_LPSPI_H_ */
-- 
2.50.1

