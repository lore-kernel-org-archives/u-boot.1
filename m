Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CFC606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 10:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b02oyQH6;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jnURv8LB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32B6540E33;
	Fri,  4 Dec 2026 10:41:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LnIIqpgmqlBs; Fri,  4 Dec 2026 10:41:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B5AB40E34
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796380869;
	b=YofRAcyd9kiJNdnZg9ZnPm2YAmHDoAmZMwQnbNsF1gcpDwThofrOpS4+UL52Czai8M/7
	 bJ8rtOp9rmE3NZafyB4Lj4EDKCXHL5y1y510vPvS2/5/xJpCPoIDu9Z2nhCsc33MGiFJV
	 OPxLzHEx7OfWcXxgtYCzqZqT1fTSpLDTwY/OimQZ63YY+13EEaW2ARRwM4I0/0g+WI5tq
	 29Up4JAIKMA2Ap+Xk1mk/epOtXQmVHXnkLnix6u/gUmvriq/YaFFau38z09Nldf5ZaGKZ
	 VmCVwWOWYrZQKd7XJsRTLWTUxXmp0JDIQ6lyGx/ZQdA6Itg+Gim1twCtVDClbMtYyxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796380869;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=iQebCq7sbCk9wUDuRlGTP6HROshj5Q+y8vW/gmDAxlo=;
	b=b9yYo9h5VQTdBKTp1o5LPivWQsJUf6cLunc+L32YBIVkZoV5VrYQqDAaZ6OOrsubyUAz
	 NhI9B78vYarBb+8d6KBQc184sIAp/Z3CXe8TvyelgXbb/RNNYA1CnEpjfEmnKC+pd+iB/
	 urvuwemIofTFPNzq/S5by6VLF66l4r8va8cfbJSPdbLb1WCcu16g7fWViZDEC7tA2DF6U
	 R52gXaRauor8ZC++XUq8IBOi1Dz+ExcZhnqxYctH3XIM+qNyJHSINPWM4aCGoBTTXMb6i
	 O8IrzjWMhkKJ3e9cLcgSiOya/wxlairw2UQw/HDOCNQOc9G5H8DYGPGd2saz4Qjupjg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796380869;
	bh=iQebCq7sbCk9wUDuRlGTP6HROshj5Q+y8vW/gmDAxlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b02oyQH6MZ09WBCL+3JjumU3+8XjqnR4dSJ7yhve/0SieehXMINcqn2Z6GB6nQubM
	 twisLuYjBZPBCh/spnDSDHB1ivUb/U7LF3M2wXmq3i0p/PfgJOUOh4TOxCNANLrUBH
	 iqsU5qjZhyO83tQThsvRWrQXOCmeyA3OwsMa3qPsiKMPhpbO4p8SxJx2VxCIH0/qJ3
	 NNvq4jfAUApmtvYxqKljuviPRw6UqvSufVgRFj43V39tUYSZv0S3Xh/gn0v6LfdSs8
	 kWZFcb1tc08FietKWFUWK9OaBqWcZ9C2XC346r+ZAsrymgeNV21iiQZ6XYuIvtehVe
	 CVgGqlM//n4Ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8B5AB40E34;
	Fri,  4 Dec 2026 10:41:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 651DE2A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 571056086C
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RgJNAT-nSFa7 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 10:41:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8855E60E42
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=jnURv8LB
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8855E60E42
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 10:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iQebCq7sbCk9wUDuRlGTP6HROshj5Q+y8vW/gmDAxlo=;
 b=jnURv8LBdDrogMV90S3b0XV7yNKVVPU3n6sMWqmSVn7LsmZ02M3Qp1IjRBORx+KIoSZ2Hlp9ErnA+oJuze9E1XHq115wFR4NrofVkxihVlqjvGqP2u6yXq0ulxQPW5I3Y9dBstPH7/t3e9OxEj7xfG1tkEU0UeLV9s3u0yQoKbQSZbot8h7h5fQqSPxKyrmqh651ombx/NO+1P26Ab0+miwCVAP/bz7979+nQRdBKqZ2MDd87VPWJbY+DKlHRz8wxdOXBTixbnS2VH+Z+bmzEHgkco9U9/SgLRoDADSWZx5KZr80W+wWI8zgH6vpqllYw9tgv2f2yVcvuD5iiHC/UQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by AM0PR04MB7121.eurprd04.prod.outlook.com (2603:10a6:208:19a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:41:03 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 10:41:03 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org
Cc: peng.fan@nxp.com, uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com,
 carlos.song@nxp.com
Subject: [PATCH 3/3] spi: fsl_lpspi: make spi_xfer_single() a static function
Date: Fri,  4 Dec 2026 18:45:53 +0800
Message-Id: <20261204104553.791059-3-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204104553.791059-1-ye.li@oss.nxp.com>
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0020.apcprd01.prod.exchangelabs.com
 (2603:1096:4:192::6) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|AM0PR04MB7121:EE_
X-MS-Office365-Filtering-Correlation-Id: 45c4c47b-a8ce-4650-0a62-08df51f317e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|376014|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022105027099003|10067099003|261102123227099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: 5/LvKBLLj7oIgjNjVCZyxyurvZupC9yfxvzRCiI30e1JDdMw490TZ45qAU4Zx6T4fs3/VQKA5QjfZVa4eby7/7eJ2o3sTRwORwKRBwfr/QiifOGRl97AaaOsacedKhIOO231bmhruAx/TYU4JznTPAG48XwYPvvOcB8KAEsklIh6+vyJqqTtz2XDIu9XJszGmcSH10ymn5lXtIALTwGzHnxlZDTxcfVtbOe6E9KV1nW0ASKILj1QNnhPlyzO7S7Zep7Y97ibRngYnodWSkdS+g7fYvazMXa8yLslsBZAl46jLMSAoBLnWEIThN1cfW1cakZFrgEXIUXvItv8LeDgFnFwGQzncSii6e1GYV4zI/Jg2CsHTWIbi325QQJWNE7pIh1XRNZeAYSPLUhOl22PDapJAzmaarLi+MsWM6k1fDGIOhvbrUsre5JGJvOoXr9m55tZpu9twTLvSREHbdt3sLMkSaMTUbRcbzoc6drZl/Y+ECWN44ZtLc0pvUftlUAQn0pk9mRqVvGGY4QLbbXAgFEDgOjiw4n39bUMfLuPZZFvCsYgDr8Y0ffDEvINQ6h5iUkEjFLO5fU4xUoOfOo/uWzdDVq6oJdyxCJfkS9X4qBROQaVpgsImcGAcY5VlSp75Y+C1hDDAgW6cNNtHUykdVsXYT6iLRZ6rqfd/LStf18=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gZAI5apzp52B/mtFBQwZ4RtdlFpoocdOtixVRnlxECGA3Nezc///74I95rGh?=
 =?us-ascii?Q?J4GH/KpyjCmNTv4Oqcj7Y8I7AhWEaNgoLfYrHK3Fy4E3bPRahmnYGT57yo+W?=
 =?us-ascii?Q?YggFwmuA+9SdI9B8zM6Kmuywhc2xfsqfquO5TfEnCzvyuSa8WKaW5WnhPKWh?=
 =?us-ascii?Q?lCJpOzCmXVRu0Oz1nHFNVOf0dGfCzGiiSRIk1YRsYMUGv7d/O7HGXo77MKcE?=
 =?us-ascii?Q?dvPKjh1jvqLAHxAY/QtzB+tUKYX93bhCVW3VS433Xe56Jzia4JjascSmKTfI?=
 =?us-ascii?Q?eQxEvvInzT1lO/hGpNZqHs0ptM4n7lk7n13Bd1cRiJcUbomm0y6YeRB0+Imq?=
 =?us-ascii?Q?cu9p0vWdAcDjBhgtAvZtqJ4YpbYBM6nr5cpCZm1NTH1i5LsG+FqqrkjcpSZS?=
 =?us-ascii?Q?1YVwUQaSuz+IEqB1NAVLqO9IsPN1PIfAmRPROhjmXn/rDOGvlPsCosrAps6p?=
 =?us-ascii?Q?sYkr8M3l8NsiIAriZYyjJak9XOGpKMmbsY74e4bx2rOYFRAYvFNtEAMzySj3?=
 =?us-ascii?Q?blbmpQXy+4X3uwY5kPYU9POeyReOtJPtjrr3NEyYZCTsEc5oXhyIFxmXD4/N?=
 =?us-ascii?Q?88wcda9tsDrQUWwwi13wD286aVaaze+hyV1iXpR9XLT8Y/wzlnHRKGhHmRJd?=
 =?us-ascii?Q?7nk9BzS+5hYZBckUXRpBuo5yHGjiBVfXVw2DFbsxipMmzTxsH5/amQI9s+1I?=
 =?us-ascii?Q?V7zDNkKS+33G+acwNFC58M6xURPkorVAbpMISEaSs29kG9/6M6b8f4668mpg?=
 =?us-ascii?Q?dqMs+SJqQr0o8OjYmlbocrLeuGijZN5f0ZZIixPyu7eFG/txPecxqOc9+DOr?=
 =?us-ascii?Q?G/atdmI77sgWLIITlo5ruzbwN2tLi4bIVTCinhBWHvQwzP02OyFNh2BOcJPI?=
 =?us-ascii?Q?4C4Ly5rVqlFHzLu50Qz8+Fo/iRiL5F/iQ9y5Eua7iyaXl99ZwB5fEo4pStlx?=
 =?us-ascii?Q?Y6fx9kaIaZjA67Ygo+0rCXiqG/ynFJvy8Zqk4IGuQoQm6LTpDJHo/R/0Wk1b?=
 =?us-ascii?Q?ffRCisqmbJWnRZTP+ZjFcGchisEMb260bOxV7iu4wjCdOHP+bhkfFV3h9Mlg?=
 =?us-ascii?Q?RP3Rr8rxYHWVhCf2tqay4l0qd2TtNITFK2UxAHdewKbBPW/53g3fL65IVtOM?=
 =?us-ascii?Q?V/DQe7CezdmY1K+e0YIONDtz4Ouh0d0BzfiMolAzKWqV1AQOnQv685WhXvaI?=
 =?us-ascii?Q?m+5IVKDSpe8m78j1kvsKrTp6oyAXXEaj+0BNZ1RRBsQOPjf2fumPGuxZ8q69?=
 =?us-ascii?Q?PHzZkvbyzmyHm2YIsNnAJXehM901fwO/kYcDMKVXTJsx9lVd1WLl/bUeL4gX?=
 =?us-ascii?Q?kOKisZBYFBgyjyHVGJJ3WlolCx9QM+ZjaRMoPT88ntd6IgWzukYzl0tZPc6e?=
 =?us-ascii?Q?qTP1nOpjeQH1MLMZIJOXyns7sZhgs8VrHLF4eRxsjuHVkfbtou4Vp9GmkMCI?=
 =?us-ascii?Q?ywR0HWVSmD5Yb55LqM40D0qlCvIhuYMupQddbDxhybIITYjkZpDeywMd7xhU?=
 =?us-ascii?Q?F09+Fvw7kV/Cld72cXmRlCWY8EgPfv2s3Ck4rGKZC5cJIIvTd48M2yWjUvF6?=
 =?us-ascii?Q?oETuhNZrMhwLd0WLNkG966WkrrH57o7J54AVd4gKAjfPcqAyv2Y8TMtFVXxD?=
 =?us-ascii?Q?4FERuiBCWU3H9x8YQuIauMJ1YL20DjfSHGz+3H7Cwk/kFG0BCJ6D65YJwOCn?=
 =?us-ascii?Q?4HObGCi/EFTAzM+ZOICHbKS/53tldcKBCUJtXQhGvsUmTTvoPF1fs1lVSbrs?=
 =?us-ascii?Q?Xzub/RGevuXyAeWuYnvx3Emh+opvYsg=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45c4c47b-a8ce-4650-0a62-08df51f317e0
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:41:03.0763 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fD484Mxt+YnQMnG89xMQF/IXBGk3MQ3WqXHB2R8i0sX9rnb27K7ft7cc0nk9BmB+HeuJkKg5GAPm/UPtOj55no1/WL0UgCZdKn6HClSwWSo=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tycho Kirchner <tkirchner@emlix.com>

spi_xfer_single() is a private method of the fsl_lpspi driver so it
should be static. While at it, add the fsl_lpspi-prefix to
spi_xfer_single() and spi_cfg_lpspi() for consistency with the rest of
the methods.

Signed-off-by: Tycho Kirchner <tkirchner@emlix.com>
Signed-off-by: Carlos Song <carlos.song@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/fsl_lpspi.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
index 6834eb9355c..220fc6854ca 100644
--- a/drivers/spi/fsl_lpspi.c
+++ b/drivers/spi/fsl_lpspi.c
@@ -246,12 +246,9 @@ static void fsl_lpspi_read_word(struct fsl_lpspi_priv *priv, void *buf)
 	}
 }
 
-int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
-			 const u8 **tx, u8 **rx);
-
 /* Transfer at most one FIFO of data, draining RX even for TX-only transfers. */
-int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
-			 const u8 **tx, u8 **rx)
+static int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
+				const u8 **tx, u8 **rx)
 {
 	unsigned int bytes = priv->wordlen / 8;
 	unsigned int i;
-- 
2.50.1

