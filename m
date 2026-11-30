Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15FC606A330
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 06:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q/nzuEEN;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wgKKL3pW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2D3E4053A;
	Mon, 30 Nov 2026 06:13:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Z_CNffsEe-F; Mon, 30 Nov 2026 06:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E771B40566
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019213;
	b=l6TKz8/eCxbCREeOgVCPDtzjluzidtBj0EnG9qybtgVMusKcMmy0q/iuVB80aI7D1qeL
	 Hnhi8M4KL+6mA1bD3orSytVxTrAxkhcOpXcSTPurmRCu0xlgAc3rASUxYefebUyJhCDhn
	 In+d4ewKZKd53I0iYq4XSbkqBg8+eqhFu/eIv0oR3hJg9OXDgPB0+f24sVuYPCrACsgpk
	 m8+s+VLrfXMv+IG7bMkkxSHEJv8MIokTZwM1W4P9PXHlvGa6qCK93ovHoZi5p2OhRSEwO
	 5ITgzHAdNfERWGSGJYn79wH2BpjoiAbUz5KUtFTa5FUhf7luL7RPyvqiDcYvzHhSSwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019213;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=L9ZfREV6lY2hciNRbgBObWfy/5fFL2pkPPxYQRDN/5E=;
	b=MmthgM7s9el57xfyv1aq+wn09usHWrxcum6dzV9BUz1mhxz+w6tBbRBrghiwFHzYSS74
	 5zhYMMk/sjFvNoXrcI7OKkECTfbX0rqh1WuAVgr7WvnpTzXau13egkWFmaBaSt+/Rf+L+
	 OtYKnaBixY8yvQpJtp1SIJ+Rdmt5oK4CD+kbPS1ib1Y5ra4r7KqgvYyuQAcCjCUbrzhic
	 /wS8OAzefY64/sVk9nbnWjNUZ1ip2kidIsAciUogMsc5yEipcF9MUmegTyyTKggqitgkU
	 kcSPS2VtH+pBNl23EzfBDdNRvoBoxfGj2WGKR2U66LWQFr/ztq2CgF8NJf8b8DQ4SqQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796019213;
	bh=L9ZfREV6lY2hciNRbgBObWfy/5fFL2pkPPxYQRDN/5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q/nzuEEN+UjfAapiUsWYTznvsaF08AlDnnsS1r9XXMXKdK86JJBCTk5tZEOZFFxZ3
	 VKysOj9IucwvVkqZBr8NY4A5f7utMljkcngjVhQ+zNxSdu8YMonZLOH5idss+b0b5w
	 St9QIXTtDn5zqotRaJER2zX8sP1UGn77GNWZp+hQImXa18jILzsC1N3dDXGOErZHse
	 bJl4ToqXXS1/VqVzfjypkGDpvY4ubdzMAwbXMlfQCB/5GBx/c+z9moBzvl0SkcY26I
	 +6OMZtwqCDHHK9EhkhJzqJY56KIEKR7TsPYRnXFJH3xwO299DdHtC7vjxydblV4aUX
	 KN/qTr5LNGN6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E771B40566;
	Mon, 30 Nov 2026 06:13:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 27A9F2BD
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0134740099
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qmMaJKr2YER8 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 06:13:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BC0DF40098
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wgKKL3pW
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BC0DF40098
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L9ZfREV6lY2hciNRbgBObWfy/5fFL2pkPPxYQRDN/5E=;
 b=wgKKL3pWy+8OAn3P1xDoxszCDLCUxngVO5wzRy+zPGpjkqTM8+DSxi6gTRdsb2TprgzLm5RGjNS6gGVUswN8soX3g+g+GUQtFnMQocvFGFD5nPAf4ussloUdxE5JyNsl91KY4N8CPZe2itiDCv9px4SeaL1eMMfCd3pna9Nm7UzTNlz0wHBT9/r9AkVHMGueo+8Le7iH1f63N0FbFm9lrhm0CwaPOb6steDst3lhkfyaSlUcf6hGwQYzm/BmRixQ1FAQ57eoF108CG3QyvDe5uM2zdXM7Lh57QbXbgwA/o8UzrdHN3qonpcgPccmcaIHoTNvodUhgAPxCuYtLEAcdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU6PR04MB11086.eurprd04.prod.outlook.com (2603:10a6:10:5c0::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:13:24 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:13:24 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: ye.li@oss.nxp.com
Cc: Peng Fan <peng.fan@oss.nxp.com>, festevam@gmail.com,
 u-boot@lists.u-boot-project.org, peng.fan@nxp.com, uboot-imx@nxp.com,
 alice.guo@nxp.com, ye.li@nxp.com, francesco.dolcini@toradex.com,
 emanuele.ghidoli@toradex.com
Subject: Re: [PATCH 1/2] imx9: scmi: Fix cache issue in calling ele_get_info
Date: Mon, 30 Nov 2026 14:10:14 +0800
Message-ID: <20261130061015.110345-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261130024935.1548157-1-ye.li@oss.nxp.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0009.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::14) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU6PR04MB11086:EE_
X-MS-Office365-Filtering-Correlation-Id: ffccdcb1-ac32-4814-6a97-08df4ea90a97
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: ++ZM/Vb/dBwgQjNUUmQ3587mw8gFcHGT6SGgp6sNEKPvPsjlC68iDjUe2HBKMQHvzgyHUwE82rA5VRl/bmdwThf48ozzDbvySX+9al8FaVw8NWE+3j6J0i0II9F4jorF3aRjtYFizaeSA9Svoc+2kXE5gJrFGKAlRrLnGP6zjprMr+xoSF+pnMmWvsqRGyaRFNZAFBITaOgwHP0N1SeGCwMz4oyvWzO4GE5y/3fe1jypM1/6zAUd00NDpTEmYOwPeC/IUkqDmzV1DZuAAg0zznmD9B/p1vsWJHXk82jGoWYmIU9yfIMLdsrrRwO0w5Gfc7v1cm65KP2jeSWRgMklTtIKd/GRq0x1a/L/NkddPtbi4w5q48TEQh+AP0m9ZOSY5vFHpdr7jtWoGzcDEVZ6RUlP3vMXyYYD3A7xfZh+vxwgU9bFsyNamFzglNN3N12/ZhvPgaJcvcTnVM7iutT1uXjC+FgtnF/S2MIE+E7PD+vwYcF+monW2m+UfPJijKJTXNLbxliOPoNMOJ051eFtxDuet3NS2IZ+j/8Xb4h+TXBIswGzaoy2AgFYv48cPBpnZyjSFdPkJJM3+bqa1lKnYed0isyL4qR4Fot3KBXHtE2ndULUggt/tm3gQOh8zLGBRNsOqKWIvj5MfDxJyFbEf4F7FEO29Pe8D15m9AMc0d4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LEIJcguLmajubgmIWABItxgl1D8XS5jy4WSxnvVYErv551ZpKiI6YEQT/+Pb?=
 =?us-ascii?Q?/yxil/W9rv0MI1+AJt0HaUs8MtBPOS7OuqixGfBiPK1FlcBiQBdA2SsEErDk?=
 =?us-ascii?Q?Fh7LEYqGspPevp99XCHXBNaIszhsoXfQlcxmeapDrMeUZOlVRG2Zj3hyq/Tw?=
 =?us-ascii?Q?ugLn28h5sHO/whvX8GvM9iQ5PqfOmigkwJJad08BPX6ONsokebXQSwy4utHm?=
 =?us-ascii?Q?R9EuUd09+K4e3HSpuLbL4PRy02Wv44olb5lbxs+Hm+VKUdWGE7IO/l1O8dAP?=
 =?us-ascii?Q?xhxlmI/kY+fQSjlyofEsT+zN7+ySSUlkhczu6nReJp7s2I2iFS916huu9Bs3?=
 =?us-ascii?Q?7sH9lE8XjWgyb751gcO681RzqX62jJzaaysmIPFgn8PZpx4CTHdSX5mqlNmG?=
 =?us-ascii?Q?pVqe2dKqLXD45eMuwKRnHdUDrOH2vFP2+bAEjOLs9UUeRJmlwDvTyopjWtjm?=
 =?us-ascii?Q?k65BQOyiJDa8nu7Fjm0zFmYoE6QvV0ZDC0RuSkXsttTjnHXdUlrKEa9nMUVP?=
 =?us-ascii?Q?r4TsESS39QGciUkAMRHHMrXwfUDjmWrFo5PQLQG4ZoMeeOH1e3pn4GuEuhlS?=
 =?us-ascii?Q?UyZfI3hUGHkylY055pYMcJntk4Vv9fNrP//HJBFr5MSLTOoKPHRcMs+0+Xy8?=
 =?us-ascii?Q?QEUaoiXRf/iOJsIUMY2hHyBSUR7fhr5FewR0DKavXFBT36xdtl+UE4M1mQf9?=
 =?us-ascii?Q?FpW9wXsNvXQZDCDngF8APnmrqXTdT8xzawPf4CZN7317B/n5mpYRBjDMaTyN?=
 =?us-ascii?Q?SeJiXMpREmg3h3nVfYJK6zzpEJ40Rz9QbCPAoYj8O9EONrPWi3spqgbdr9OZ?=
 =?us-ascii?Q?1TkCFIAGMQpXDJSCdAHTFyl5pdgIA3yU3ISa0IdYuXyodkqBEVC+PzSHtm1M?=
 =?us-ascii?Q?/6Cnmyy4ClqtENgxe4GYzebx9xkvH2DiskslEdKg1zIwyfQGTMtM/FHVpC1X?=
 =?us-ascii?Q?TjRLhL3e9b/3lIyaTjDDH+wYgp80u/D7wugri5u+eo3jP379vq5TZFhxhEkH?=
 =?us-ascii?Q?byVRbdYoR1KAPzp+mptHVl5wymIiv4Ceep2740cnC8DeNp+j2Yw4NWvjzZWX?=
 =?us-ascii?Q?v1NVzDelHfpDbXfAOEIzAWyTbckSw/TM5ln3WaB/d+R0os/uwXdrkYCfPt7+?=
 =?us-ascii?Q?+rqd3Vtf7KpgIWvhPD1MlvA2+SOf7+C4RoiY/cRt8YeIV0dwVg80Xb/F+ywK?=
 =?us-ascii?Q?wqcPOKHfwnqiKti13khJmEE0QyHvIEpxfqKDJ2aMkJT/8MHEZbM40FKySNn8?=
 =?us-ascii?Q?vR1WouNTFvHf9etwLXsjZXw7suSF9nb2eR2RkbhBa8DHpkgsw0I1J2fIPNcE?=
 =?us-ascii?Q?JiHvRwWlLJKfDZxq/11Up3ss4zcsYKuybqeZcnU0NXgztdZKQ5EyDecledb9?=
 =?us-ascii?Q?gmIVMpyyLbJL3ACh7YXwGEK/lcvasuYxeNSkfQX1/H1uU7zcOn9JzeAMeiUj?=
 =?us-ascii?Q?iLLE1CXk4TlyPyFH5ZUul6u3WFgye6z4Smv+Q6JoTzD1BOC6gJcaf6zAp90L?=
 =?us-ascii?Q?LSOovrwAkKXJPOBH+EY2vrX784PT1LBASgevK6VHbWqVosd1DUNu6IHsBe1n?=
 =?us-ascii?Q?GrRR0SAmhxY3iN7KYbADGFDOQTOHihmEcZU/EZdtZApqy7wwbbsZKUW944z0?=
 =?us-ascii?Q?XLOAro6Gx8l5gkMGNoAXmyFs+Lb7qTjWUPmuIpnQBv3OpI4XP15o+rVCUniK?=
 =?us-ascii?Q?69QwtfEGQ+iKgFKDofQafKePbT2lU89us7ApuspFRsvdzPEdJVr34YWEudtn?=
 =?us-ascii?Q?7g/xa7jybUI0SfoTfDFSjRDEJ/TBLxdrgB3Xfa1hVzn6qL+YdO/e?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffccdcb1-ac32-4814-6a97-08df4ea90a97
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:13:24.5768 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XFN3VFk5Atdzo3hUFGfmfkwV6Y0oX6p1e6LKLa8CrOnpPmwhDDr8vXhD95ClBCh6W2xciMvC5VN7CCfueK/UjeGPrXfrsK6dCzKqQOg/LSqEOCKtNVst1Tv8DGbXhP3u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR04MB11086
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 10:49:34 +0800 ye.li@oss.nxp.com wrote:

> From: Ye Li <ye.li@nxp.com>
> 
> With MMU enabled, speculative accesses can cache the ELE get-info
> buffer before ELE updates it. Without invalidating the buffer after
> ele_get_info(), set_cpu_info() may read stale data and set an
> incorrect soc_rev.
> 
> On i.MX952, this can cause the SoC detection to fail and select the
> non-v2x container parsing path, resulting in image loading failures
> during SD/eMMC reboot stress tests.
> 
> Use a cache-aligned buffer and invalidate it after a successful
> ele_get_info() call, before consuming the returned data.
> 
> Signed-off-by: Ye Li <ye.li@nxp.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
