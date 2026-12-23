Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E681D606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 06:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gnDIpCMe;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TriNKeRs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C87B40A8B;
	Wed, 23 Dec 2026 06:47:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pvrw0e0lN0_U; Wed, 23 Dec 2026 06:47:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4BF84409E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798008470;
	b=FtgNzQDHKmw1xngCTA1u8qzEHylYDBMwap0+nHH0hVpT1wv+ab8zl4mt5v+WwUBpRNr7
	 MFgKNIq0+ejhFJe3J0YlhImB2AjPeN06cETt6+5vYQHsEyXjZtdWNhcUlgSExfXdLpR80
	 MUNNsC6IV0CkWc7loqXp9qwy5edX38KXtujYm9ZN2jThoorL5rxrpncQvOmII7gvWMBl0
	 6B6dWgjag03jkYj7I8eiP8ETDbdlq1KvhUNJ8vfvJum/oaeFilK4enONGSNIRlz6zJIRq
	 4JVaebYURoC1eRorrkqTS5nqIABy0/HZoGTsv6OF+CYhEJ6y9gINfcCOEKdFIEJMFAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798008470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=YU5ksVPxxub9G8+7vfhjEl4o3Mh3EMaXESEn8Zhs7v0=;
	b=hsIx1Gc2rMslRd1D9MeVpuc3O9pxyMRdORmVlrUsoLEfJ5pu9NZnSTeUf8vEgGZNdQ/n
	 9yf3W2SvCpt4DUe6tGI2kr7cEZt9lVjK8u3AE9piwdvu00gLHR2BurZqtLQSqcqDUdmnV
	 MwIzQRTKdqaVxDQnrD1HsY0wRb7iqLnEUsGWYCbRfz55bZGpBewrSDkNFdNn8uxSyCcb6
	 hrz5XjJBEHWdqSu1O7BQbEYImTY68KvVLkE5InywWTB1xKJh86XODJWw/JiO1D782Q9F8
	 0NSAk439J05eERc3nMbdVrf2W9U1tg/GwGVAz5ze8IqhqE2Ko2bsWEWwWXFLnIXi4Ag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798008470;
	bh=YU5ksVPxxub9G8+7vfhjEl4o3Mh3EMaXESEn8Zhs7v0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gnDIpCMeOjGIyHuW3iNiisM0YcA07B4xjMQ8FQzKUCQfnlWylLMKa9m1DCQmdNnJ1
	 zqUKhvyIebOCC7/mpwfqj7Ev2jpNlpDFaV42eDYYmXsD8dIxfyIZ+AaOMKX45W1W9l
	 UQ48mHFEqVn6JIq37TEyzFu7BTiAaprL5aoTdaHg115Yhyj1wy/OzwLq3cGMkvDftC
	 a0bDnGByAXlk52KbcTuRfS6Wz0sG1zY258QXokI+zCKsCTZk/VMYqORb2mJhMCG7c9
	 ETycCEMQbCyIGftHbXLySCRHhBsrBV21rXSSHrl8fDcBpNZt1/CxQ19v1YOXN+ZnLc
	 mqfcGJpHuY3IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BF84409E2;
	Wed, 23 Dec 2026 06:47:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D89B32F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:47:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B83E66073D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:47:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fYMCYI2yofRs for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 06:47:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9DE5960608
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=TriNKeRs
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9DE5960608
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YU5ksVPxxub9G8+7vfhjEl4o3Mh3EMaXESEn8Zhs7v0=;
 b=TriNKeRsnhqvhzjlyDXc2z7TWbjpqPUcPbwUV3jzGDv77KQBnnCCwRIhfQK5CSG9mI7K+BRetsWwW7Sk8wL0cx+d1ATczdKtD7AYFGdYqKQMAAgftOrQt0nrzhDqc6RxcZgWhEIc/o8kmwhtv7RfxsYYUoUt9oxW3s7EwnwCSSat/S2l7YZDLHEoW6UTOUXuYZtrWdqTB8HsqQDAx0YdBZJDOrz4DcbUten5g1BVcbGs4YgyYgGiSF+xUaWv3xK8sVkTrvQGn/fP55JXd5mi1A+slPC3fDRXtyszOJuDnEB9+ZXlj2jbdSDFKBOlsXce4rYvRPpAcb/KgAkn8kh3Rw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI2PR04MB10812.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 06:47:42 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:47:42 +0000
Date: Wed, 23 Dec 2026 14:43:41 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, peng.fan@nxp.com,
 jh80.chung@samsung.com
Subject: Re: [PATCH 2/2] cmd: mmc: Add wp-gp-type and wp-tmp
Message-ID: <ayttnVcK3ZGQmvo1@nxa18884-linux-1.ap.freescale.net>
References: <20261216085519.3740794-1-joshua.yeong@starfivetech.com>
 <20261216085519.3740794-3-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216085519.3740794-3-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: SI2P153CA0021.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::20) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI2PR04MB10812:EE_
X-MS-PublicTrafficType: Email
client-request-id: 641205bc-3e7b-4d47-b9aa-dce97d26933d
request-id: ecc31fa1-1f46-4c72-22f8-08df60c0a464
X-MS-Office365-Filtering-Correlation-Id: ecc31fa1-1f46-4c72-22f8-08df60c0a464
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|19092799006|376014|11063799006|56012099006|4143699003|22082099003|18002099003|3023799007|10067099003|261022105027099003|261009223027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: omLWKFn+oJmYZvqtWsUw5xERBMkkne4u/K/vKdZlS3ri2tjqKDWjce8JZDiDhmFQjArFh7BCfRaS9wg240qk3EszKlay9RLPydXZVgMoT6UdP12tw0IrXzVXINEQC+8bEpz1kdxByH+dGsxK7JtCLVK816VBGSeGL29Phx13SPVZK337YkyGY2kw13RiLc/4yxuRsNoi4w+FNq6W8UkCuC7xrXMQaHypY2OWJpvNMBaOn1N7onPFFKgFp4lbq6LPWhI8SCwjC6GYIC0Mm0o9VqeeXqtEMCtn4kXm6y5dr4Ajore6+oxFJZnBgZajAt18pQPrKh5dJgZ8d2v/pQgBTOkO+0CPA64WKSBnDlhVQzjKw3SNZozaBplyMNyJH5SPoQCmtMhECcV6/hmMRyyxjAUypTCoewZUnkMWaVlI0loHk9WGGXSudxe2Ib4C6EFjksUAIL1okCcPAQ40rhL7fkdkwhI2d4vR5unHQk2/nPpZfd27hNwMLmmFrxanZG2lfDAFrgd8QCgK8xda2nWe9aeCf0v8oSOixFo3uIoxthkq9M+PbCQYDXjH8+AFIlPUeubtMmq+wz2gTp2xTv39z+Yd3RWI2l67yi9Le1UXJ1EYBcWSigKRBl8HeipxFkQE4E++/G2xEmM5nJDM0uROtONL4mLlQnjiet9Y8W6SmOE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(376014)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(3023799007)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+xl0Qqwuu1p3LE8MhQ8O/ShpS25mA3gUWjJ/ezV7PdKsTq9o785zBt6bg3i+?=
 =?us-ascii?Q?YVl31Dz5otg11icST1Qas2ymxI72NySmBUoGVZUYVrT8REmpXtKB6oUBzXIV?=
 =?us-ascii?Q?7vJGYlyHU/YdvyNrx8t8O1/Wae8mv5DLpToXECOW+dMJnZYppefEGoHxcM1U?=
 =?us-ascii?Q?m+tudl2rLbxcVc9BU3mNEy0YsA71UhN7MfB9oCgFBcZPCmi+S5YTByomGyj8?=
 =?us-ascii?Q?Qj3CsriJYyuE0G6bDWGTC31cHiIQ98sPG+q4MAj2cfF8cIQSoQUK3r5u5FQe?=
 =?us-ascii?Q?T76ZFCYvlgMxXdTVMP/RQ5wMOIqDBpBxEUTHHtKthdgu0fYjXWEkk186QiZt?=
 =?us-ascii?Q?v/jUynLEjZdNDoYut1stycrrO1mwvxt3rdNmQgt7zfCnZBhh3R9OlKhP41Pv?=
 =?us-ascii?Q?0Ta54TKrOWIRiYtMJvkUClDrNtqnwT1oUwmp2A1ZgyRR1WMao2ApPHsSc1fL?=
 =?us-ascii?Q?KVAFCa9WKpn6vA8NXuWWkc4rec8NNBvDHNqxxWlP4a8TFFFrFD5f3VkB5vR6?=
 =?us-ascii?Q?hUp8qTmWQxx45XpLXOS4XpY4ROtzaHR0f/K5wV2YoeXpLEd+c+9WLnrYzQjh?=
 =?us-ascii?Q?2BGKdwESIPg5634askTisC32CuSbWms1CXGVJIaZH6F/b7OBMnivX040Uq1r?=
 =?us-ascii?Q?VUbkHq9KRpvDdCgdL34izS6WQSBD3Ckj88Xa7t+UYB+hHyc658AokwjknumM?=
 =?us-ascii?Q?+xR4JBAIAJElO22JxKG8LeCjnOac9FSo3Q1ryiSlVONFhr7MzomOcyDFibUP?=
 =?us-ascii?Q?XKJ03PK/cs4Bi38QuNtWBJPz2utVh2VYPFWNy9AUrbQ6fhiPlZptgOXdcvLi?=
 =?us-ascii?Q?5wg41jeGIIGEQpmdG+jEuZsq6pJ3LWNz7c+5jhPj0qW2zSLiE5hKJYMX06+4?=
 =?us-ascii?Q?PJ0Dqzs1NMP7jIT8vK8nDu/PZZMnD6dLCKLm+CA08IY/Wur/GxmMjNUsDAOR?=
 =?us-ascii?Q?94wzcaB10B4MSRVYbwUs4r4Ts7EyPeJ43iFfPdWCaENMnJzlNu5GFWbF8f95?=
 =?us-ascii?Q?xk1jTD/IgqpRU3sqGN76eDwa2f3g1pO9r4clkDn5A+JKERciRjCDxgUCELXT?=
 =?us-ascii?Q?lvjxZ7iMfiWQIRGvZxyuyt3iOxT2msBCR7R2ipC1Dmquf/rQ6tAhhrFURhHu?=
 =?us-ascii?Q?73bLuzeY6Ej6hDLdKXA+oXkFj6AXak81TdPvVF+nIAy9K6CPj+nsReJ+v9ih?=
 =?us-ascii?Q?+dGMkeOJKkmZC3HR46+InAAcTyV0YmvYvf/lGt70TrzR8bLdIgD14+YUzXN4?=
 =?us-ascii?Q?1v8zz4YECJGn/LKJ9WJ2XHeAzy0/9sn6URHUtlbmtFzDXrZ/DAf2z/Kml88z?=
 =?us-ascii?Q?wAVm1WXpF6m8oCYUAsc9rd71PXCwDiEaj5eVZBx1HyJioZX03V8Ntpaka49T?=
 =?us-ascii?Q?eJDLdtzdyP2rydE5HMytfpckFm5g1XDGJvvQME7babGhffWzOgmXvWBeTB5w?=
 =?us-ascii?Q?kvGGl7/gWnvNPq9va4nnuZuyFhJlbn81yqw4Tqz0Olr+SHeEZXMe+TMYpUZJ?=
 =?us-ascii?Q?dgADaWoFeb03zSSqbKuK6NLFkqLcdtQ3rpbwIjA+0ErbJSc3NRsgbN5nmWcm?=
 =?us-ascii?Q?eCv8dKwPm2Y166XtR5t9cgwLYycRHq5dZj+P2sCLtnL7BIRo3mr7QDhOmh7b?=
 =?us-ascii?Q?Y76QiV/r5+CAHOl0qdg9efWLxPHQbVXukcn+UNojz2dcv5hRxKAxWlTu51Mn?=
 =?us-ascii?Q?t/ygvJgF2UMi+gLtwrzDc+CZ83BkNxNFBRpzIaveLxp/nuMzPVtarFux8c6p?=
 =?us-ascii?Q?fk0+VpjO/rhIPzd7MRIFU2xmPwjTkQhHNVyByHIjM864/cFiS8lG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ecc31fa1-1f46-4c72-22f8-08df60c0a464
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:47:41.9852 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +zXmkxJLQ0ZwhM5nDyF8Zo7YF81Tz4Hl2WaTSFaSFb6rFdtrdCQtEuqac5KrcDqIh9JTqVXnj3JC3jkrPUjTx39X+Sa7DO/pzwCke5M9c1TgqRYvrHdC1WzeQlXjO+Mc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10812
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
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:55:19PM +0800, Joshua Yeong wrote:
>Add two subcommands for the eMMC temporary write protection of a
>general purpose partition (gp_part 4-7):
>
>  mmc wp-gp-type [dev] [gp_part]          show whether it is set, one
>                                          line per 32 groups
>  mmc wp-tmp [dev] [gp_part] [wp_state]   set (1) or clear (0) it on
>                                          every group of the partition
>
>wp-gp-type succeeds if any group in the last 32 it reads is protected,
>so a script can test it with "if". Both select the partition through
>PARTITION_CONFIG and switch back to the user area when done.
>
>Both subcommands, and their help text, are built only with
>MMC_TMP_WRITE_PROTECTION.
>
>Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
>---
> cmd/mmc.c | 137 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 137 insertions(+)
>
>diff --git a/cmd/mmc.c b/cmd/mmc.c
>index 54c799891e1..268f26caea8 100644
>--- a/cmd/mmc.c
>+++ b/cmd/mmc.c
>@@ -1152,6 +1152,132 @@ static int do_mmc_boot_wp(struct cmd_tbl *cmdtp, int flag,
> 	return CMD_RET_SUCCESS;
> }
> 
>+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
>+static int do_mmc_wp_type(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
>+{
>+	struct mmc *mmc;
>+	int dev, gpp_index;
>+	int ret, i;
>+	u64 wp_bits = 0;
>+	u32 gpp_capacity_blk, hc_wp_grp_size;
>+
>+	if (argc != 3)
>+		return CMD_RET_USAGE;
>+
>+	dev = dectoul(argv[1], NULL);
>+	gpp_index = dectoul(argv[2], NULL);
>+
>+	if (!(gpp_index >= 4 && gpp_index <= 7)) {
>+		printf("Invalid partition index: %u (valid range: 4..7 for GP1..GP4)\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	mmc = init_mmc_device(dev, false);
>+	if (!mmc) {
>+		printf("Failed to init device %d\n", dev);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	/* (USER=0, BOOT1=1, BOOT2=2, RPMB=3, GPP0=4..7) */
>+	if (mmc_set_part_conf(mmc, 0, 0, gpp_index)) {
>+		printf("Failed to select partition %d\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	if (!mmc->hc_wp_grp_size) {
>+		printf("Invalid WP group size\n");
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	if (!mmc->capacity_gp[gpp_index - 4]) {
>+		printf("Invalid partition capacity\n");
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	gpp_capacity_blk = mmc->capacity_gp[gpp_index - 4] >> 9;
>+	hc_wp_grp_size = mmc->hc_wp_grp_size;
>+
>+	if (gpp_capacity_blk < hc_wp_grp_size)
>+		gpp_capacity_blk = hc_wp_grp_size;
>+
>+	for (i = 0; i < (gpp_capacity_blk / hc_wp_grp_size); i += 32) {
>+		memset(&wp_bits, 0, sizeof(wp_bits));
>+
>+		ret = mmc_user_wp_type(mmc, i * hc_wp_grp_size, &wp_bits);
>+		if (ret)
>+			return CMD_RET_FAILURE;
>+
>+		printf("Write protect groups %u - %u: ", i, i + 31);
>+		if (wp_bits) {
>+			printf("Temporary Write Protection\n");
>+			ret = 0;
>+		} else {
>+			printf("No write protection\n");
>+			ret = 1;
>+		}
>+	}
>+
>+	/* Restore USER partition */
>+	if (mmc_set_part_conf(mmc, 0, 0, 0)) {
>+		printf("Failed to select partition %d\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	return ret;
>+}
>+
>+static int do_mmc_tmp_wp(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
>+{
>+	struct mmc *mmc;
>+	u32 gpp_index, onoff;
>+	int dev, ret;
>+	u32 gpp_capacity_blk, hc_wp_grp_size, block_num;
>+
>+	if (argc < 4)
>+		return CMD_RET_USAGE;
>+
>+	dev = dectoul(argv[1], NULL);
>+	gpp_index = dectoul(argv[2], NULL);
>+	onoff = dectoul(argv[3], NULL);
>+
>+	if (!(gpp_index >= 4 && gpp_index <= 7)) {
>+		printf("Invalid partition index: %u (valid range: 4..7 for GP1..GP4)\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	mmc = init_mmc_device(dev, false);
>+	if (!mmc) {
>+		printf("Failed to init device %d\n", dev);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	/* (USER=0, BOOT1=1, BOOT2=2, RPMB=3, GPP0=4..7) */
>+	if (mmc_set_part_conf(mmc, 0, 0, gpp_index)) {
>+		printf("Failed to select partition %d\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	gpp_capacity_blk = mmc->capacity_gp[gpp_index - 4] >> 9;
>+	hc_wp_grp_size   = mmc->hc_wp_grp_size;
>+
>+	for (block_num = 0; block_num < gpp_capacity_blk; block_num += hc_wp_grp_size) {
>+		ret = mmc_user_wp(mmc, block_num, onoff);
>+		if (ret) {
>+			printf("WP op failed at block %u\n", block_num);
>+			return CMD_RET_FAILURE;
>+		}
>+	}
>+
>+	/* Restore USER partition */
>+	if (mmc_set_part_conf(mmc, 0, 0, 0)) {
>+		printf("Failed to select partition %d\n", gpp_index);
>+		return CMD_RET_FAILURE;
>+	}
>+
>+	return CMD_RET_SUCCESS;
>+}
>+#endif /* CONFIG_MMC_TMP_WRITE_PROTECTION */

Have ever tried built with below?
Enabling MMC_TMP_WRITE_PROTECTION with SUPPORT_EMMC_BOOT=y and MMC_HW_PARTITIONING=n

Regards
Peng
